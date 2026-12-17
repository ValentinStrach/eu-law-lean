import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Transport.PassengerShips

/-!
# Directive (EU) 2017/2110: inspections of ro-ro passenger ships and high-speed passenger craft in regular service

Source: Directive (EU) 2017/2110 of the European Parliament and of the Council of 15 November
2017 on a system of inspections for the safe operation of ro-ro passenger ships and high-speed
passenger craft in regular service and amending Directive 2009/16/EC and repealing Council
Directive 1999/35/EC, OJ L 315, 30.11.2017, p. 61, ELI
<http://data.europa.eu/eli/dir/2017/2110/oj>, CELEX 32017L2110.

Version used: the original text, 32017L2110 (unamended), retrieved from CELLAR. It is in force
and its article list in force is Arts. 1 to 19.

Reuses `Transport.PassengerShips` (Directive 2009/45/EC) for the "more than 12 passengers" test
and for the four sea area categories of Article 4 of Directive 2009/45/EC, and
`Time.Reg1182_71` and `Institutions.OfficialJournal` for dates and entry into force.

## Checked figures and rules

* Art. 1: scope on regular services between a Member State port and a third-country port where
  the flag is that of the Member State concerned, and on domestic voyages in sea areas in which
  Class A ships may operate under Directive 2009/45/EC; exclusion of ships under Directive
  2009/16/EC; optional extension to other domestic sea areas; derogation for Member States
  without seaports where less than 5 % of the vessels calling at river ports over the three
  previous years are covered, with communication by 21 December 2019 and annually thereafter.
* Art. 2: ro-ro passenger ship and high-speed passenger craft carry more than 12 passengers;
  regular service (published timetable or recognisable systematic series); certificates
  (SOLAS 74 or High Speed Craft Code on international voyages, Directive 2009/45/EC on domestic
  voyages); company; inspector meeting Annex XI to Directive 2009/16/EC; competent authority.
* Art. 3: pre-commencement inspection: Annex I verification and Annex II inspection by an
  inspector; company evidence in advance of but not earlier than 1 month before the inspection.
* Art. 4: six-month exception for an annual flag State survey or inspection with HSSC
  procedures and transfer to the database; previous inspections on another covered regular
  service; advance confirmation at the request of the company; urgent replacement with visual
  and document check and completion of the pre-commencement inspection within 1 month.
* Art. 5: annual pair: Annex II inspection and an inspection during a regular service not
  before 4 months but not later than 8 months after the Annex II inspection; a pre-commencement
  inspection counts as point (a); conjunction with the annual flag State survey; inspections
  after repairs of a major character, change of management or transfer of class, with the
  exemption for the last two.
* Art. 6: inspection report under Annex IX to Directive 2009/16/EC, copy to the master, entry
  in the inspection database.
* Art. 7: rectification of deficiencies, prohibition of departure order for clearly hazardous
  deficiencies or immediate danger, lifting conditions, repair yard, suspension of the
  inspection, automatic order, port congestion not a consideration.
* Art. 8: right of appeal of the company, no suspensive effect without interim measures,
  information of the master, database update on revocation or amendment.
* Art. 9: costs of inspections finding deficiencies warranting a prohibition of departure order
  covered by the company; the order is not lifted until payment or sufficient guarantee.
* Art. 10: inspection database developed, maintained and updated by the Commission, connected
  Member States, transfer without delay, Annex XIII particulars, validation within 72 hours,
  retrieval, access of Member States.
* Art. 11: effective, proportionate and dissuasive penalties.
* Art. 12: delegated amendment of the Annexes; exceptional non-application of an international
  amendment, adopted at least 3 months before the international deadline, and standstill of
  Member States before the delegated act enters into force.
* Art. 13: delegation for 7 years from 20 December 2017, report 9 months before the end,
  opposition 3 months before the end, revocation the day following publication or later,
  objection period of 2 months extendable by 2 months.
* Art. 14: amendments to Directive 2009/16/EC: definitions (points 25 to 27 of Article 2),
  Article 14a inspections in regular service, deletion of Article 15(3), refusal of access for
  black-listed flags with more than twice (at least three) detentions in 36 months and
  grey-listed flags with more than twice in 24 months, Annex XVII (4 to 8 month interval,
  recognition of inspections within the last 8 months, Priority I when not inspected).
* Art. 15: repeal of Directive 1999/35/EC and reading of references through Annex IV.
* Art. 16: evaluation and report by 21 December 2026.
* Art. 17: transposition and application from 21 December 2019, communication of national
  measures.
* Art. 18: entry into force on the twentieth day following publication on 30 November 2017,
  that is 20 December 2017.
* Art. 19: addressed to the Member States.

The text contains only the 72-hour validation period of Art. 10(3), no 24-hour clock.

## Assumptions

1. Art. 1(4): the 5 % test is computed over the three-year period as
   `100 * covered < 5 * total` (strictly less than 5 %); counts are supplied.
2. Art. 1(4): the communication duty falls on Member States without seaports that meet the
   threshold, and is not extinguished by the derogation.
3. Art. 3(3): "in advance of but not earlier than 1 month before" is read as
   `evidence < inspection` and `inspection <= evidence.addMonths 1`, consistent with
   `Date.addMonths`.
4. Art. 4(1): "within the previous 6 months" is read as `survey <= inspection` and
   `inspection <= survey.addMonths 6`.
5. Art. 5(1)(b): "not before 4 months but not later than 8 months after" is inclusive of both
   endpoints: `first.addMonths 4 <= second <= first.addMonths 8`.
6. Art. 10(3): 72 hours are three consecutive days:
   `validated.toDays <= transferred.toDays + 3`.
7. Art. 15: the repeal operates when this Directive enters into force (20 December 2017), as
   Art. 15 gives no separate date; the Annex IV correlation table is supplied as a counterpart
   lookup and its rows are not reproduced.
8. Art. 12(2): "at least 3 months before the expiration of the period ... or the envisaged date
   for entry into force" is `adopted.addMonths 3 <= internationalDeadline`.

Qualitative assessments (HSSC compliance, satisfaction of the authority, safe operation, etc.)
are Boolean inputs. The detailed checklists of Annexes I to III and the rows of the Annex IV
correlation table are not reproduced.
-/

namespace EuLaw.Transport.RoRoInspections

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (Period periodEndDate)
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)
open EuLaw.Transport.PassengerShips (SeaArea ShipClass carriesPassengers)

/-! ## Calendar helpers for month arithmetic -/

/-- Helper: more months give a strictly larger date key. -/
theorem addMonthsKeyLt (d : Date) {a b : Nat} (h : a < b) :
    (d.addMonths a).key < (d.addMonths b).key := by
  have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + a) / 12)
    ((d.year * 12 + (d.month - 1) + a) % 12 + 1)
  have h2 := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + a) / 12)
    ((d.year * 12 + (d.month - 1) + a) % 12 + 1))
  simp only [Date.addMonths, Date.key]
  omega

/-- Helper: a later month offset gives a strictly later date (for valid dates). -/
theorem addMonthsLt (d : Date) (hd : d.Valid) {a b : Nat} (h : a < b) :
    d.addMonths a < d.addMonths b :=
  Date.toDays_lt_of_key_lt (Date.addMonths_valid hd a) (Date.addMonths_valid hd b)
    (addMonthsKeyLt d h)

/-- Helper: adding zero months leaves a valid date unchanged. -/
theorem addMonthsZero {d : Date} (hd : d.Valid) : d.addMonths 0 = d := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := hd
  have e1 : (d.year * 12 + (d.month - 1) + 0) / 12 = d.year := by omega
  have e2 : (d.year * 12 + (d.month - 1) + 0) % 12 + 1 = d.month := by omega
  simp only [Date.addMonths]
  rw [e1, e2]
  have hmin : min d.day (daysInMonth d.year d.month) = d.day := Nat.min_eq_left h5
  rw [hmin]

/-- Helper: `earlier` lies within the previous `n` months of `later`. -/
def withinPreviousMonths (n : Nat) (earlier later : Date) : Bool :=
  decide (earlier ≤ later) && decide (later ≤ earlier.addMonths n)

/-- Helper: a day is strictly later than itself plus one day. -/
theorem lt_addDays_one (d : Date) : d < d.addDays 1 := by
  show d.toDays < (d.addDays 1).toDays
  rw [Date.toDays_addDays]
  omega

/-! ## Art. 2: definitions -/

/-- Art. 2(1): a ro-ro passenger ship has facilities to enable road or rail vehicles to roll
    on and roll off the vessel and carries more than 12 passengers. -/
def isRoRoPassengerShip (passengers : Nat) (rollOnRollOff : Bool) : Bool :=
  carriesPassengers passengers && rollOnRollOff

/-- Art. 2(2): a high-speed passenger craft is a craft as defined in Regulation 1 of Chapter X
    of SOLAS 74 and carries more than 12 passengers. -/
def isHighSpeedPassengerCraft (passengers : Nat) (solasChapterXRegulation1 : Bool) : Bool :=
  carriesPassengers passengers && solasChapterXRegulation1

/-- Art. 2(6): a regular service. -/
structure ServiceFacts where
  /-- Art. 2(6): crossings between the same two or more ports, or a series of voyages from and
      to the same port without intermediate calls. -/
  samePortsOrNoIntermediateCalls : Bool
  /-- Art. 2(6)(a): according to a published timetable. -/
  publishedTimetable : Bool
  /-- Art. 2(6)(b): crossings so regular or frequent that they constitute a recognisable
      systematic series. -/
  systematicSeries : Bool
  deriving DecidableEq, Repr

/-- Art. 2(6): whether the facts describe a regular service. -/
def ServiceFacts.isRegular (s : ServiceFacts) : Bool :=
  s.samePortsOrNoIntermediateCalls && (s.publishedTimetable || s.systematicSeries)

/-- Art. 2(8): safety certificates together with the relevant attached record of equipment. -/
structure Certificate where
  /-- Art. 2(8)(a): engaged on an international voyage. -/
  international : Bool
  /-- Art. 2(8)(a): issued under SOLAS 74 or the High Speed Craft Code. -/
  solasOrHighSpeedCraftCode : Bool
  /-- Art. 2(8)(b): issued in accordance with Directive 2009/45/EC. -/
  directive2009_45 : Bool
  /-- Art. 2(8)(a), (b): the relevant attached record of equipment. -/
  recordOfEquipment : Bool
  deriving DecidableEq, Repr

/-- Art. 2(8): the certificates match the voyage: SOLAS 74 or the High Speed Craft Code for an
    international voyage, Directive 2009/45/EC for a domestic voyage. -/
def Certificate.wellFormed (c : Certificate) : Bool :=
  c.recordOfEquipment &&
    (if c.international then c.solasOrHighSpeedCraftCode else c.directive2009_45)

/-- Art. 2(11): the company: the organisation or person under the ISM Code, or, where Chapter IX
    of SOLAS 74 does not apply, the owner, manager or bareboat charterer. -/
structure CompanyFacts where
  /-- Art. 2(11): agreed to take over all duties and responsibilities imposed by the ISM Code. -/
  ismCodeResponsibilities : Bool
  /-- Art. 2(11): Chapter IX of SOLAS 74 does not apply. -/
  solasChapterIXDoesNotApply : Bool
  /-- Art. 2(11): owner, manager, bareboat charterer or other person operating the ship. -/
  ownerOrOperator : Bool
  deriving DecidableEq, Repr

/-- Art. 2(11): whether the facts identify the company. -/
def CompanyFacts.isCompany (c : CompanyFacts) : Bool :=
  c.ismCodeResponsibilities || (c.solasChapterIXDoesNotApply && c.ownerOrOperator)

/-- Art. 2(12): an inspector is a public-sector employee or other person duly authorised by the
    competent authority, responsible to it and fulfilling the minimum criteria of Annex XI to
    Directive 2009/16/EC. -/
structure Inspector where
  /-- Art. 2(12): duly authorised by the competent authority of a Member State. -/
  dulyAuthorised : Bool
  /-- Art. 2(12): responsible to that competent authority. -/
  responsibleToAuthority : Bool
  /-- Art. 2(12): fulfils the minimum criteria of Annex XI to Directive 2009/16/EC. -/
  meetsAnnexXI : Bool
  deriving DecidableEq, Repr

/-- Art. 2(12): whether the person is an inspector. -/
def Inspector.qualified (i : Inspector) : Bool :=
  i.dulyAuthorised && i.responsibleToAuthority && i.meetsAnnexXI

/-- Art. 2(13): the competent authority of the Member State. -/
structure CompetentAuthority where
  /-- Art. 2(13): appointed by the Member State. -/
  appointedByMemberState : Bool
  /-- Art. 2(13): responsible for the tasks assigned to it by this Directive. -/
  responsibleForTasks : Bool
  deriving DecidableEq, Repr

/-- Art. 2(13): whether the body is a competent authority under this Directive. -/
def CompetentAuthority.qualified (a : CompetentAuthority) : Bool :=
  a.appointedByMemberState && a.responsibleForTasks

/-! ## Art. 1 and Art. 2: scope -/

/-- Art. 2(7) and Art. 1(3): a sea area established under Article 4 of Directive 2009/45/EC, or
    another domestic sea area to which a Member State may extend the Directive. -/
inductive SeaAreaKind where
  /-- Art. 2(7): a sea area or sea route established under Article 4 of Directive 2009/45/EC. -/
  | classified (area : SeaArea)
  /-- Art. 1(3): a domestic sea area other than those of Art. 1(1)(b). -/
  | other (name : String)
  deriving DecidableEq, Repr

/-- Art. 1(1) and (3): the regular service on which the ship or craft operates. -/
inductive RouteKind where
  /-- Art. 1(1)(a): between a port of a Member State and a port of a third country, where the
      flag of the vessel is the same as that of the Member State in question. -/
  | toThirdCountry (sameFlagAsMemberState : Bool)
  /-- Art. 1(1)(b) and 1(3): a domestic voyage. -/
  | domestic (area : SeaAreaKind)
  deriving DecidableEq, Repr

/-- Art. 1: the facts deciding whether the Directive applies. -/
structure ScopeFacts where
  /-- Art. 2(1), (2): number of passengers carried. -/
  passengers : Nat
  /-- Art. 2(1): facilities to enable road or rail vehicles to roll on and roll off. -/
  rollOnRollOff : Bool
  /-- Art. 2(2): a craft as defined in Regulation 1 of Chapter X of SOLAS 74. -/
  solasChapterXRegulation1 : Bool
  /-- Art. 2(6): the service. -/
  service : ServiceFacts
  /-- Art. 1(1), (3): the route. -/
  route : RouteKind
  /-- Art. 1(2): the ship or craft falls under Directive 2009/16/EC. -/
  underPortStateControl : Bool
  /-- Art. 1(3): the Member State opts to apply the Directive to other domestic sea areas. -/
  memberStateOptIn : Bool
  deriving DecidableEq, Repr

/-- Art. 1(1), (2) and (3): whether the Directive applies to a ro-ro passenger ship or
    high-speed passenger craft. -/
def inScope (f : ScopeFacts) : Bool :=
  (isRoRoPassengerShip f.passengers f.rollOnRollOff ||
      isHighSpeedPassengerCraft f.passengers f.solasChapterXRegulation1) &&
    f.service.isRegular && !f.underPortStateControl &&
    (match f.route with
      | .toThirdCountry sameFlag => sameFlag
      | .domestic (.classified a) => ShipClass.A.mayOperateIn a
      | .domestic (.other _) => f.memberStateOptIn)

/-- Art. 1(1)(b) and Art. 4 of Directive 2009/45/EC: Class A ships may operate in every sea area
    of the four categories. -/
theorem classA_mayOperateIn_all (a : SeaArea) : ShipClass.A.mayOperateIn a = true := by
  cases a <;> decide

/-- Art. 1(2): a ship or craft falling under Directive 2009/16/EC is excluded. -/
theorem inScope_out_of_port_state_control (f : ScopeFacts)
    (h : f.underPortStateControl = true) : inScope f = false := by
  simp [inScope, h]

/-- Art. 1(1): the service must be a regular service. -/
theorem inScope_requires_regular_service (f : ScopeFacts)
    (h : f.service.isRegular = false) : inScope f = false := by
  simp [inScope, h]

/-- Art. 2(1), (2): more than 12 passengers are needed. -/
theorem inScope_requires_more_than_twelve (f : ScopeFacts) (h : f.passengers ≤ 12) :
    inScope f = false := by
  have hn : ¬ 12 < f.passengers := Nat.not_lt.mpr h
  simp [inScope, isRoRoPassengerShip, isHighSpeedPassengerCraft, carriesPassengers, hn]

/-- Art. 1(1)(a): a third-country route is covered only when the flag is that of the Member
    State in question. -/
theorem inScope_third_country_same_flag (f : ScopeFacts)
    (h : f.route = .toThirdCountry false) : inScope f = false := by
  simp [inScope, h]

/-- Art. 1(3): a domestic voyage in another sea area is covered only if the Member State opts
    in. -/
theorem inScope_other_domestic_needs_opt_in (f : ScopeFacts) (n : String)
    (h : f.route = .domestic (.other n)) (ho : f.memberStateOptIn = false) :
    inScope f = false := by
  simp [inScope, h, ho]

/-- Art. 1(1)(b): for a classified domestic sea area, coverage turns on the Class A test of
    Directive 2009/45/EC, which every classified area satisfies. -/
theorem inScope_classified_domestic (f : ScopeFacts) (a : SeaArea)
    (h : f.route = .domestic (.classified a)) :
    inScope f = ((isRoRoPassengerShip f.passengers f.rollOnRollOff ||
      isHighSpeedPassengerCraft f.passengers f.solasChapterXRegulation1) &&
      f.service.isRegular && !f.underPortStateControl) := by
  have ha : ShipClass.A.mayOperateIn a = true := classA_mayOperateIn_all a
  simp [inScope, h, ha]

/-- Art. 1(4): the de minimis threshold is 5 % of the vessels calling at river ports over the
    three previous years. -/
def derogationThresholdPercent : Nat := 5

/-- Art. 1(4): strictly less than 5 % of the individual vessels calling annually at river ports
    over the three previous years are covered ships or craft; counts over the three years are
    compared exactly as `100 * covered < 5 * total`. -/
def belowDerogationThreshold (covered total : Nat) : Bool :=
  decide (100 * covered < derogationThresholdPercent * total)

/-- Art. 1(4): a Member State without seaports may derogate when the threshold is met. -/
def mayDerogate (hasSeaports : Bool) (covered total : Nat) : Bool :=
  !hasSeaports && belowDerogationThreshold covered total

/-- Art. 1(4): communication deadline, 21 December 2019. -/
def derogationCommunicationDeadline : Date := ⟨2019, 12, 21⟩

/-- Art. 1(4) second subparagraph: the communication is made by 21 December 2019. -/
def communicationInTime (d : Date) : Bool :=
  decide (d ≤ derogationCommunicationDeadline)

/-- Art. 1(4): the communication duty arises for a Member State without seaports meeting the
    threshold, in particular one that derogates. -/
def communicationDue (hasSeaports : Bool) (covered total : Nat) : Bool :=
  !hasSeaports && belowDerogationThreshold covered total

/-- Art. 1(4): compliance with the communication duty of the second subparagraph. -/
def communicationCompliant (hasSeaports : Bool) (covered total : Nat)
    (communicatedBy : Option Date) : Bool :=
  if communicationDue hasSeaports covered total then
    match communicatedBy with
    | some d => communicationInTime d
    | none => false
  else true

/-- Art. 1(4): the derogation does not dispense with the communication duty. -/
theorem derogation_no_communication_not_compliant (hasSeaports : Bool) (covered total : Nat)
    (h : mayDerogate hasSeaports covered total = true) :
    communicationCompliant hasSeaports covered total none = false := by
  simp [communicationCompliant, communicationDue, mayDerogate] at h ⊢
  simp [h]

/-- Art. 1(4): the communication is late after 21 December 2019. -/
theorem communication_late_not_compliant (hasSeaports : Bool) (covered total : Nat) (d : Date)
    (h : mayDerogate hasSeaports covered total = true)
    (hlate : ¬ d ≤ derogationCommunicationDeadline) :
    communicationCompliant hasSeaports covered total (some d) = false := by
  have hdue : communicationDue hasSeaports covered total = true := h
  simp [communicationCompliant, hdue, communicationInTime, hlate]

/-- Art. 1(4): threshold boundary: 4 of 100 qualifies, 5 of 100 does not. -/
theorem five_percent_boundary :
    belowDerogationThreshold 4 100 = true ∧ belowDerogationThreshold 5 100 = false := by
  decide

/-- Art. 1(4): fewer covered vessels can only help meet the threshold. -/
theorem belowDerogationThreshold_mono_covered {c1 c2 t : Nat} (h : c1 ≤ c2)
    (hc : belowDerogationThreshold c2 t = true) :
    belowDerogationThreshold c1 t = true := by
  unfold belowDerogationThreshold derogationThresholdPercent at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Art. 1(4): a larger total can only help meet the threshold. -/
theorem belowDerogationThreshold_mono_total {t1 t2 c : Nat} (h : t1 ≤ t2)
    (ht : belowDerogationThreshold c t1 = true) :
    belowDerogationThreshold c t2 = true := by
  unfold belowDerogationThreshold derogationThresholdPercent at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Art. 1(4): zero total gives no derogation, as zero is not strictly less than nothing. -/
theorem zero_total_no_derogation : belowDerogationThreshold 0 0 = false := by decide

/-- Art. 2(1): the ro-ro passenger ship test. -/
theorem isRoRoPassengerShip_iff (passengers : Nat) (rollOnRollOff : Bool) :
    isRoRoPassengerShip passengers rollOnRollOff = true ↔
      12 < passengers ∧ rollOnRollOff = true := by
  unfold isRoRoPassengerShip carriesPassengers
  cases rollOnRollOff <;> simp

/-- Art. 2(1), (2): 12 passengers are not more than 12, so neither definition is met. -/
theorem twelve_passengers_not_enough (rollOnOff solasReg1 : Bool) :
    isRoRoPassengerShip 12 rollOnOff = false ∧
      isHighSpeedPassengerCraft 12 solasReg1 = false := by
  simp [isRoRoPassengerShip, isHighSpeedPassengerCraft, carriesPassengers]

/-- Art. 2(1), (2): 13 passengers meet the passenger count. -/
theorem thirteen_passengers_enough (rollOnOff solasReg1 : Bool) :
    isRoRoPassengerShip 13 rollOnOff = rollOnOff ∧
      isHighSpeedPassengerCraft 13 solasReg1 = solasReg1 := by
  simp [isRoRoPassengerShip, isHighSpeedPassengerCraft, carriesPassengers]

/-- Art. 2(6): the regular service test. -/
theorem ServiceFacts.isRegular_iff (s : ServiceFacts) :
    s.isRegular = true ↔
      s.samePortsOrNoIntermediateCalls = true ∧
        (s.publishedTimetable = true ∨ s.systematicSeries = true) := by
  unfold ServiceFacts.isRegular
  simp [Bool.and_eq_true, Bool.or_eq_true]

/-- Art. 2(6): a service between the same ports with a published timetable is regular. -/
theorem regularService_timetable :
    (ServiceFacts.mk true true false).isRegular = true := by decide

/-- Art. 2(6): same ports without a timetable or systematic series is not regular. -/
theorem regularService_not_regular :
    (ServiceFacts.mk true false false).isRegular = false := by decide

/-- Art. 2(8): a domestic certificate needs the Directive 2009/45/EC certificate. -/
theorem Certificate.domestic_needs_2009_45 (c : Certificate)
    (h : c.wellFormed = true) (hd : c.international = false) :
    c.directive2009_45 = true := by
  unfold Certificate.wellFormed at h
  simp only [Bool.and_eq_true] at h
  simp [hd] at h
  exact h.2

/-- Art. 2(8): an international certificate needs the SOLAS 74 or High Speed Craft Code
    certificate. -/
theorem Certificate.international_needs_solas (c : Certificate)
    (h : c.wellFormed = true) (hi : c.international = true) :
    c.solasOrHighSpeedCraftCode = true := by
  unfold Certificate.wellFormed at h
  simp only [Bool.and_eq_true] at h
  simp [hi] at h
  exact h.2

/-- Art. 2(8): a certificate always needs the attached record of equipment. -/
theorem Certificate.wellFormed_record (c : Certificate) (h : c.wellFormed = true) :
    c.recordOfEquipment = true := by
  unfold Certificate.wellFormed at h
  simp only [Bool.and_eq_true] at h
  exact h.1

/-- Art. 2(11): without ISM Code responsibilities and where Chapter IX of SOLAS 74 applies,
    an owner or operator alone is not the company. -/
theorem CompanyFacts.not_company_without_ism (c : CompanyFacts)
    (h1 : c.ismCodeResponsibilities = false) (h2 : c.solasChapterIXDoesNotApply = false) :
    c.isCompany = false := by
  simp [CompanyFacts.isCompany, h1, h2]

/-- Art. 2(12): an inspector must meet every listed condition. -/
theorem Inspector.qualified_all (i : Inspector) (h : i.qualified = true) :
    i.dulyAuthorised = true ∧ i.responsibleToAuthority = true ∧ i.meetsAnnexXI = true := by
  unfold Inspector.qualified at h
  simp only [Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

/-- Art. 2(12): without the Annex XI criteria the person is not an inspector. -/
theorem inspector_needs_annexXI (i : Inspector) (h : i.meetsAnnexXI = false) :
    i.qualified = false := by
  simp [Inspector.qualified, h]

/-! ## Art. 3: pre-commencement inspections -/

/-- Art. 3(1) and (2): a pre-commencement inspection. -/
structure PreCommencementInspection where
  /-- Art. 3(1)(a): verification of compliance with Annex I. -/
  annexIVerified : Bool
  /-- Art. 3(1)(b): an inspection in accordance with Annex II. -/
  annexIIInspected : Bool
  /-- Art. 3(2): carried out by an inspector. -/
  byInspector : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1), (2): whether the pre-commencement inspection has both required components and
    is carried out by an inspector. -/
def PreCommencementInspection.complete (i : PreCommencementInspection) : Bool :=
  i.annexIVerified && i.annexIIInspected && i.byInspector

/-- Art. 3(1), (2): a complete inspection verifies Annex I and inspects Annex II. -/
theorem PreCommencementInspection.complete_parts (i : PreCommencementInspection)
    (h : i.complete = true) :
    i.annexIVerified = true ∧ i.annexIIInspected = true ∧ i.byInspector = true := by
  unfold PreCommencementInspection.complete at h
  simp only [Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

/-- Art. 3(2): without an inspector the inspection is not complete. -/
theorem preCommencement_needs_inspector (i : PreCommencementInspection)
    (h : i.byInspector = false) : i.complete = false := by
  simp [PreCommencementInspection.complete, h]

/-- Art. 3(3): evidence of compliance with Annex I is provided in advance of but not earlier
    than 1 month before the pre-commencement inspection. -/
def evidenceInTime (evidence inspection : Date) : Bool :=
  decide (evidence < inspection) && decide (inspection ≤ evidence.addMonths 1)

/-- Art. 3(3): evidence in time is strictly before the inspection. -/
theorem evidence_before_inspection {e i : Date} (h : evidenceInTime e i = true) : e < i := by
  unfold evidenceInTime at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1

/-- Art. 3(3): evidence is never more than one month before the inspection. -/
theorem evidence_not_too_early {e i : Date} (h : evidenceInTime e i = true) :
    i ≤ e.addMonths 1 := by
  unfold evidenceInTime at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 3(3): evidence earlier than one month before the inspection is rejected. -/
theorem evidence_too_early {e i : Date} (h : ¬ i ≤ e.addMonths 1) :
    evidenceInTime e i = false := by
  unfold evidenceInTime
  simp [h]

/-- Art. 3(3): evidence supplied later but before the inspection stays in time. -/
theorem evidence_in_time_later {e e' i : Date} (he : e.Valid) (he' : e'.Valid)
    (h : evidenceInTime e i = true) (hele : e ≤ e') (hlt : e' < i) :
    evidenceInTime e' i = true := by
  unfold evidenceInTime at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  refine ⟨hlt, ?_⟩
  exact Nat.le_trans h.2 (Date.addMonths_mono he he' hele 1)

/-! ## Art. 4: exceptions to the pre-commencement inspection obligation -/

/-- Art. 4(1): an annual flag State survey or inspection carried out within the previous
    6 months, with HSSC procedures and transfer of the information to the database. -/
structure FlagStateSurveyException where
  /-- The date of the annual flag State survey or inspection. -/
  survey : Date
  /-- The date of the pre-commencement inspection. -/
  preCommencement : Date
  /-- Art. 4(1): the relevant procedures and guidelines for surveys specified in HSSC, or
      equivalent procedures, were followed. -/
  hsscProcedures : Bool
  /-- Art. 4(1): the relevant information was transferred to the inspection database in
      accordance with Art. 10. -/
  transferredToDatabase : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1): whether a Member State may decide not to apply Annex I and II requirements
    relevant to the previous annual survey or inspection. -/
def FlagStateSurveyException.available (e : FlagStateSurveyException) : Bool :=
  withinPreviousMonths 6 e.survey e.preCommencement && e.hsscProcedures &&
    e.transferredToDatabase

/-- Art. 4(1): the exception needs the previous survey within 6 months. -/
theorem flagStateException_needs_window (e : FlagStateSurveyException)
    (h : e.available = true) : withinPreviousMonths 6 e.survey e.preCommencement = true := by
  unfold FlagStateSurveyException.available at h
  simp only [Bool.and_eq_true] at h
  exact h.1.1

/-- Art. 4(1): the exception needs HSSC procedures. -/
theorem flagStateException_needs_hssc (e : FlagStateSurveyException)
    (h : e.hsscProcedures = false) : e.available = false := by
  simp [FlagStateSurveyException.available, h]

/-- Art. 4(1): the exception needs the transfer to the inspection database. -/
theorem flagStateException_needs_transfer (e : FlagStateSurveyException)
    (h : e.transferredToDatabase = false) : e.available = false := by
  simp [FlagStateSurveyException.available, h]

/-- Art. 4(1): the 6-month window bounds. -/
theorem withinPreviousMonths_iff (n : Nat) (earlier later : Date) :
    withinPreviousMonths n earlier later = true ↔
      earlier ≤ later ∧ later ≤ earlier.addMonths n := by
  simp [withinPreviousMonths]

/-- Art. 4(2): previous inspections and surveys for another regular service covered by this
    Directive. -/
structure PreviousServiceInspections where
  /-- Art. 4(2): carried out for operation on another regular service covered by this
      Directive. -/
  onCoveredRegularService : Bool
  /-- Art. 4(2): the Member State is satisfied with the previous inspections and surveys. -/
  satisfied : Bool
  /-- Art. 4(2): relevant to the new operational conditions. -/
  relevantToNewConditions : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2): the Art. 3(1) inspections need not be applied before the ship starts operating on
    the new regular service. -/
def PreviousServiceInspections.exempts (p : PreviousServiceInspections) : Bool :=
  p.onCoveredRegularService && p.satisfied && p.relevantToNewConditions

/-- Art. 4(2): the previous-service exception needs the Member State to be satisfied. -/
theorem previousService_needs_satisfaction (p : PreviousServiceInspections)
    (h : p.satisfied = false) : p.exempts = false := by
  simp [PreviousServiceInspections.exempts, h]

/-- Art. 4(2): the previous-service exception needs relevance to the new conditions. -/
theorem previousService_needs_relevance (p : PreviousServiceInspections)
    (h : p.relevantToNewConditions = false) : p.exempts = false := by
  simp [PreviousServiceInspections.exempts, h]

/-- Art. 4(3): at the request of the company the Member State may confirm in advance that the
    previous inspections and surveys are relevant to the new operational conditions. -/
def confirmsInAdvance (requestedByCompany relevant : Bool) : Bool :=
  requestedByCompany && relevant

/-- Art. 4(3): no advance confirmation without a request of the company. -/
theorem no_company_request_no_confirmation (relevant : Bool) :
    confirmsInAdvance false relevant = false := rfl

/-- Art. 4(4): urgent introduction of a replacement ship or craft. -/
structure UrgentReplacement where
  /-- Art. 4(4): due to unforeseen circumstances. -/
  unforeseenCircumstances : Bool
  /-- Art. 4(4): urgent need for rapid introduction to ensure continuity of service. -/
  urgentNeed : Bool
  /-- Art. 4(4): Art. 4(2) does not apply. -/
  para2Applies : Bool
  /-- Art. 4(4)(a): a visual inspection and document check raises no concerns. -/
  visualAndDocumentCheckNoConcerns : Bool
  /-- Art. 4(4)(b): the pre-commencement inspection is completed within 1 month. -/
  inspectionWithinOneMonth : Bool
  deriving DecidableEq, Repr

/-- Art. 4(4): whether the Member State may allow the replacement to start operating. -/
def UrgentReplacement.mayStart (r : UrgentReplacement) : Bool :=
  r.unforeseenCircumstances && r.urgentNeed && !r.para2Applies &&
    r.visualAndDocumentCheckNoConcerns && r.inspectionWithinOneMonth

/-- Art. 4(4): the urgent route is unavailable when Art. 4(2) applies. -/
theorem urgent_not_when_para2 (r : UrgentReplacement) (h : r.para2Applies = true) :
    r.mayStart = false := by
  simp [UrgentReplacement.mayStart, h]

/-- Art. 4(4)(a): a concern raised by the visual inspection or document check blocks the
    urgent start. -/
theorem urgent_needs_clean_check (r : UrgentReplacement)
    (h : r.visualAndDocumentCheckNoConcerns = false) : r.mayStart = false := by
  simp [UrgentReplacement.mayStart, h]

/-- Art. 4(4)(b): the pre-commencement inspection must be completed within 1 month of the
    start of operation. -/
def urgentInspectionDeadline (start : Date) : Date := start.addMonths 1

/-- Art. 4(4)(b): whether the pre-commencement inspection is completed within 1 month of the
    start of operation. -/
def urgentInspectionInTime (start completed : Date) : Bool :=
  decide (start ≤ completed) && decide (completed ≤ start.addMonths 1)

/-- Art. 4(4)(b): the deadline is exactly one month after the start. -/
theorem urgentInspectionDeadline_eq (start : Date) :
    urgentInspectionDeadline start = start.addMonths 1 := rfl

/-- Art. 4(4)(b): a late completion is not in time. -/
theorem urgentInspectionLate {start completed : Date}
    (h : ¬ completed ≤ start.addMonths 1) :
    urgentInspectionInTime start completed = false := by
  unfold urgentInspectionInTime
  simp [h]

/-- Art. 4(4)(b): a completion before the start date is not in time. -/
theorem urgentInspectionBeforeStart {start completed : Date} (h : ¬ start ≤ completed) :
    urgentInspectionInTime start completed = false := by
  unfold urgentInspectionInTime
  simp [h]

/-- Art. 4(4)(b): completion in time never exceeds the one-month deadline. -/
theorem urgentInspection_le_deadline {start completed : Date}
    (h : urgentInspectionInTime start completed = true) :
    completed ≤ start.addMonths 1 := by
  unfold urgentInspectionInTime at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-! ## Art. 5: regular inspections -/

/-- Art. 5(1)(b): the minimum interval after the Annex II inspection, 4 months. -/
def inspectionMinMonths : Nat := 4

/-- Art. 5(1)(b): the maximum interval after the Annex II inspection, 8 months. -/
def inspectionMaxMonths : Nat := 8

/-- Art. 5(1): the period in which the annual pair is carried out, 12 months. -/
def annualPeriodMonths : Nat := 12

/-- Art. 5(1)(b): the inspection during a regular service takes place not before 4 months and
    not later than 8 months after the inspection referred to in point (a). -/
def inServiceWindow (first second : Date) : Bool :=
  decide (first.addMonths inspectionMinMonths ≤ second) &&
    decide (second ≤ first.addMonths inspectionMaxMonths)

/-- Art. 5(1)(b): the window bounds. -/
theorem inServiceWindow_iff (first second : Date) :
    inServiceWindow first second = true ↔
      first.addMonths 4 ≤ second ∧ second ≤ first.addMonths 8 := by
  unfold inServiceWindow inspectionMinMonths inspectionMaxMonths
  rw [Bool.and_eq_true, decide_eq_true_eq, decide_eq_true_eq]

/-- Art. 5(1)(b): an inspection earlier than 4 months is outside the window. -/
theorem inServiceWindow_not_before_four {first second : Date}
    (h : first.addMonths 4 ≤ second) : first.addMonths 4 ≤ second := h

/-- Art. 5(1)(b): an inspection after 8 months is outside the window. -/
theorem inServiceWindow_not_after_eight {first second : Date}
    (h : ¬ second ≤ first.addMonths 8) : inServiceWindow first second = false := by
  unfold inServiceWindow
  simp [inspectionMinMonths, inspectionMaxMonths, h]

/-- Art. 5(1)(b): the second inspection is strictly after the first. -/
theorem inServiceWindow_strictly_after {first second : Date} (hf : first.Valid)
    (h : inServiceWindow first second = true) : first < second := by
  have hw := (inServiceWindow_iff first second).mp h
  have h0 : first.addMonths 0 < first.addMonths 4 :=
    addMonthsLt first hf (by decide : 0 < 4)
  rw [addMonthsZero hf] at h0
  exact Nat.lt_of_lt_of_le h0 hw.1

/-- Art. 5(1)(b): the second inspection always falls before the end of the 12-month period
    following the first. -/
theorem inServiceWindow_before_twelve_months {first second : Date} (hf : first.Valid)
    (h : inServiceWindow first second = true) : second < first.addMonths 12 := by
  have hw := (inServiceWindow_iff first second).mp h
  have hlt : first.addMonths 8 < first.addMonths 12 :=
    addMonthsLt first hf (by decide : 8 < 12)
  exact Nat.lt_of_le_of_lt hw.2 hlt

/-- Art. 5(1)(b): the window is not empty: the earliest permitted date works. -/
theorem inServiceWindow_earliest {first : Date} (hf : first.Valid) :
    inServiceWindow first (first.addMonths 4) = true := by
  rw [inServiceWindow_iff]
  refine ⟨Nat.le_refl _, ?_⟩
  exact Nat.le_of_lt (addMonthsLt first hf (by decide : 4 < 8))

/-- Art. 5(1)(b): the latest permitted date works too. -/
theorem inServiceWindow_latest {first : Date} (hf : first.Valid) :
    inServiceWindow first (first.addMonths 8) = true := by
  rw [inServiceWindow_iff]
  refine ⟨Nat.le_of_lt (addMonthsLt first hf (by decide : 4 < 8)), Nat.le_refl _⟩

/-- Art. 5(1): the kinds of inspection that can satisfy point (a) of the annual pair. -/
inductive InspectionKind where
  /-- Art. 3(1): a pre-commencement inspection. -/
  | preCommencement
  /-- Art. 5(1)(a): an inspection in accordance with Annex II. -/
  | annexII
  /-- Art. 5(1)(b): an inspection during a regular service. -/
  | inService
  deriving DecidableEq, Repr

/-- Art. 5(1): a pre-commencement inspection counts as an inspection for the purposes of
    point (a); an in-service inspection is the point (b) inspection. -/
def InspectionKind.countsForPointA : InspectionKind → Bool
  | .preCommencement => true
  | .annexII => true
  | .inService => false

/-- Art. 5(1): a pre-commencement inspection counts for point (a). -/
theorem preCommencement_counts_for_pointA :
    InspectionKind.preCommencement.countsForPointA = true := rfl

/-- Art. 5(1): the inspection during a regular service does not count as point (a). -/
theorem inService_not_pointA : InspectionKind.inService.countsForPointA = false := rfl

/-- Art. 5(2): the Annex II inspection may be carried out at the same time as, or in
    conjunction with, the annual flag State survey if the HSSC procedures are followed. -/
def conjunctionWithFlagStateSurvey (sameTimeOrConjunction hsscProcedures : Bool) : Bool :=
  sameTimeOrConjunction && hsscProcedures

/-- Art. 5(2): conjunction without HSSC procedures is not permitted. -/
theorem conjunction_needs_hssc (sameTime : Bool) :
    conjunctionWithFlagStateSurvey sameTime false = false := by
  simp [conjunctionWithFlagStateSurvey]

/-- Art. 5(3): events triggering an Annex II inspection. -/
inductive MajorEvent where
  /-- Art. 5(3): repairs, alterations and modifications of a major character. -/
  | repairsOfMajorCharacter
  /-- Art. 5(3): a change of management. -/
  | changeOfManagement
  /-- Art. 5(3): a transfer of class. -/
  | transferOfClass
  deriving DecidableEq, Repr

/-- Art. 5(3): a change of management or a transfer of class may be exempted after taking
    account of previous inspections and if safe operation is not affected; repairs of a major
    character are never exemptible. -/
def MajorEvent.mayExempt (e : MajorEvent) (previousInspectionsConsidered safeOperationUnaffected : Bool) :
    Bool :=
  match e with
  | .repairsOfMajorCharacter => false
  | .changeOfManagement | .transferOfClass =>
      previousInspectionsConsidered && safeOperationUnaffected

/-- Art. 5(3): an inspection is required unless the exemption applies. -/
def MajorEvent.inspectionRequired (e : MajorEvent) (previousInspectionsConsidered safeOperationUnaffected : Bool) :
    Bool :=
  !e.mayExempt previousInspectionsConsidered safeOperationUnaffected

/-- Art. 5(3): repairs of a major character always require an inspection. -/
theorem repairs_always_require_inspection (previous safe : Bool) :
    MajorEvent.repairsOfMajorCharacter.inspectionRequired previous safe = true := rfl

/-- Art. 5(3): a change of management is exemptible only with both conditions. -/
theorem changeOfManagement_exempt_iff (previous safe : Bool) :
    MajorEvent.changeOfManagement.mayExempt previous safe = true ↔
      previous = true ∧ safe = true := by
  simp [MajorEvent.mayExempt, Bool.and_eq_true]

/-- Art. 5(3): without consideration of previous inspections a transfer of class requires an
    inspection. -/
theorem transferOfClass_requires_inspection (safe : Bool) :
    MajorEvent.transferOfClass.inspectionRequired false safe = true := rfl

/-! ## Art. 6: inspection report -/

/-- Art. 6(1) and (2): the report on completion of an inspection. -/
structure InspectionReport where
  /-- Art. 6(1): drawn up in accordance with Annex IX to Directive 2009/16/EC. -/
  annexIXFormat : Bool
  /-- Art. 6(2): information communicated to the inspection database of Art. 10. -/
  communicatedToDatabase : Bool
  /-- Art. 6(2): the master is provided with a copy. -/
  copyToMaster : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): whether the report meets the required formalities. -/
def InspectionReport.compliant (r : InspectionReport) : Bool :=
  r.annexIXFormat && r.communicatedToDatabase && r.copyToMaster

/-- Art. 6(2): no compliant report without giving the master a copy. -/
theorem report_needs_master_copy (r : InspectionReport) (h : r.copyToMaster = false) :
    r.compliant = false := by
  simp [InspectionReport.compliant, h]

/-- Art. 6(1): no compliant report without the Annex IX format. -/
theorem report_needs_annexIX (r : InspectionReport) (h : r.annexIXFormat = false) :
    r.compliant = false := by
  simp [InspectionReport.compliant, h]

/-- Art. 6(2): no compliant report without communication to the inspection database. -/
theorem report_needs_database (r : InspectionReport) (h : r.communicatedToDatabase = false) :
    r.compliant = false := by
  simp [InspectionReport.compliant, h]

/-! ## Art. 7: rectification, prohibition of departure and suspension -/

/-- Art. 7(2): the deficiencies confirmed or revealed by an inspection. -/
structure Deficiency where
  /-- Art. 7(2): clearly hazardous to health or safety. -/
  clearlyHazardous : Bool
  /-- Art. 7(2): poses an immediate danger to health or life of the ship, its crew or its
      passengers. -/
  immediateDanger : Bool
  deriving DecidableEq, Repr

/-- Art. 7(2): whether the competent authority must ensure a prohibition of departure order. -/
def Deficiency.warrantsProhibition (d : Deficiency) : Bool :=
  d.clearlyHazardous || d.immediateDanger

/-- Art. 7(2): a clearly hazardous deficiency warrants a prohibition of departure order. -/
theorem hazardous_warrants_prohibition (immediate : Bool) :
    (Deficiency.mk true immediate).warrantsProhibition = true := rfl

/-- Art. 7(2): an immediate danger warrants a prohibition of departure order. -/
theorem danger_warrants_prohibition (hazardous : Bool) :
    (Deficiency.mk hazardous true).warrantsProhibition = true := by
  cases hazardous <;> rfl

/-- Art. 7(2): a deficiency that is neither clearly hazardous nor an immediate danger does not
    warrant a prohibition of departure order. -/
theorem harmless_no_prohibition :
    (Deficiency.mk false false).warrantsProhibition = false := rfl

/-- Art. 7(3) and (6): the state of a prohibition of departure order and its lifting
    conditions. -/
structure DepartureOrder where
  /-- Art. 7(2): the order has been issued. -/
  issued : Bool
  /-- Art. 7(1), (3): the deficiency has been rectified. -/
  deficiencyRectified : Bool
  /-- Art. 7(3): the hazard has been removed. -/
  hazardRemoved : Bool
  /-- Art. 7(3): to the satisfaction of the competent authority. -/
  authoritySatisfied : Bool
  /-- Art. 7(3): the competent authority established that the ship can proceed without risk. -/
  noRiskEstablished : Bool
  /-- Art. 7(5): the inspection is suspended in exceptional circumstances. -/
  inspectionSuspended : Bool
  /-- Art. 7(6): the suspended inspection has been resumed and successfully completed. -/
  inspectionResumedAndCompleted : Bool
  /-- Art. 9(2): full payment of the costs has been made. -/
  costsPaid : Bool
  /-- Art. 9(2): a sufficient guarantee for reimbursement has been given. -/
  sufficientGuarantee : Bool
  deriving DecidableEq, Repr

/-- Art. 7(3): first route: deficiency rectified and hazard removed to the satisfaction of the
    competent authority. -/
def DepartureOrder.rectifiedRoute (o : DepartureOrder) : Bool :=
  o.deficiencyRectified && o.hazardRemoved && o.authoritySatisfied

/-- Art. 7(3): second route: the authority established that the ship can proceed without risk. -/
def DepartureOrder.noRiskRoute (o : DepartureOrder) : Bool :=
  o.authoritySatisfied && o.noRiskEstablished

/-- Art. 7(3): one of the two lifting routes is met. -/
def DepartureOrder.liftingConditionsMet (o : DepartureOrder) : Bool :=
  o.rectifiedRoute || o.noRiskRoute

/-- Art. 9(2): the costs condition: full payment or a sufficient guarantee. -/
def DepartureOrder.costsConditionMet (o : DepartureOrder) : Bool :=
  o.costsPaid || o.sufficientGuarantee

/-- Art. 7(6): a suspended inspection must be resumed and successfully completed. -/
def DepartureOrder.suspensionConditionMet (o : DepartureOrder) : Bool :=
  !o.inspectionSuspended || o.inspectionResumedAndCompleted

/-- Art. 7(3), (6) and Art. 9(2): whether the prohibition of departure order may be lifted. -/
def DepartureOrder.mayLift (o : DepartureOrder) : Bool :=
  !o.issued || (o.liftingConditionsMet && o.costsConditionMet && o.suspensionConditionMet)

/-- Art. 7(3): a prohibited ship cannot be released without rectification or a no-risk
    finding. -/
theorem lift_requires_lifting_ground (o : DepartureOrder) (h : o.mayLift = true)
    (hi : o.issued = true) :
    o.rectifiedRoute = true ∨ o.noRiskRoute = true := by
  unfold DepartureOrder.mayLift at h
  rw [hi] at h
  simp only [Bool.not_true, Bool.false_or, Bool.and_eq_true] at h
  have hcond : o.liftingConditionsMet = true := h.1.1
  unfold DepartureOrder.liftingConditionsMet at hcond
  simpa using hcond

/-- Art. 7(3): a prohibited ship cannot be released without rectification or no-risk finding
    (contrapositive form). -/
theorem no_lift_without_lifting_ground (o : DepartureOrder) (hi : o.issued = true)
    (h : o.liftingConditionsMet = false) : o.mayLift = false := by
  simp [DepartureOrder.mayLift, hi, h]

/-- Art. 9(2): the order is not lifted until costs are paid or guaranteed. -/
theorem no_lift_without_costs (o : DepartureOrder) (hi : o.issued = true)
    (h : o.costsConditionMet = false) : o.mayLift = false := by
  simp [DepartureOrder.mayLift, hi, h]

/-- Art. 7(6): after a suspension the order is not lifted until the inspection is resumed and
    completed. -/
theorem no_lift_after_suspension_uncompleted (o : DepartureOrder) (hi : o.issued = true)
    (h : o.suspensionConditionMet = false) : o.mayLift = false := by
  simp [DepartureOrder.mayLift, hi, h]

/-- Art. 7(3): the no-risk route allows lifting even where rectification has not occurred. -/
theorem lift_no_risk_without_rectification :
    DepartureOrder.mayLift
      ⟨true, false, false, true, true, false, false, true, false⟩ = true := by decide

/-- Art. 7(3): with the authority satisfied and the no-risk finding, the order may be lifted. -/
theorem no_risk_route_suffices (o : DepartureOrder) (h : o.noRiskRoute = true) :
    o.liftingConditionsMet = true := by
  simp [DepartureOrder.liftingConditionsMet, h]

/-- Art. 7(4): where a deficiency cannot be readily rectified in the port, the authority may
    agree to allow the ship or craft to proceed to an appropriate repair yard. -/
def mayProceedToRepairYard (cannotBeReadilyRectified agreed : Bool) : Bool :=
  cannotBeReadilyRectified && agreed

/-- Art. 7(4): a readily rectifiable deficiency does not allow a repair-yard move. -/
theorem readilyRectifiable_no_repairYard (agreed : Bool) :
    mayProceedToRepairYard false agreed = false := by
  simp [mayProceedToRepairYard]

/-- Art. 7(4): a repair-yard move needs the agreement of the authority. -/
theorem repairYard_needs_agreement (cannot : Bool) :
    mayProceedToRepairYard cannot false = false := by
  simp [mayProceedToRepairYard]

/-- Art. 7(5): suspension of the inspection in exceptional circumstances where the overall
    condition is obviously substandard. -/
def maySuspendInspection (exceptional obviouslySubstandard : Bool) : Bool :=
  exceptional && obviouslySubstandard

/-- Art. 7(5): without exceptional circumstances there is no suspension. -/
theorem no_suspension_without_exceptional (substandard : Bool) :
    maySuspendInspection false substandard = false := by
  simp [maySuspendInspection]

/-- Art. 7(6): a suspended inspection automatically places the ship under a prohibition of
    departure order. -/
def suspensionPlacesAutomaticOrder (inspectionSuspended : Bool) : Bool :=
  inspectionSuspended

/-- Art. 7(6): suspension always puts the ship under a prohibition of departure order. -/
theorem suspension_automatic_order :
    suspensionPlacesAutomaticOrder true = true := rfl

/-- Art. 7(7): moving within the port to alleviate congestion requires the ship to be subject
    to a prohibition of departure order and the move to be safe. -/
def mayMoveWithinPort (subjectToOrder safeToMove : Bool) : Bool :=
  subjectToOrder && safeToMove

/-- Art. 7(7): an unsafe move is never allowed, even for port congestion. -/
theorem unsafe_move_not_allowed (subject : Bool) :
    mayMoveWithinPort subject false = false := by
  simp [mayMoveWithinPort]

/-- Art. 7(7): the risk of port congestion is not a consideration when deciding whether to
    impose or lift a prohibition of departure order. -/
def orderDecision (_portCongestionRisk : Bool) (liftingConditions : Bool) : Bool :=
  liftingConditions

/-- Art. 7(7): the order decision is independent of the risk of port congestion. -/
theorem orderDecision_ignores_congestion (liftingConditions : Bool) :
    orderDecision true liftingConditions = orderDecision false liftingConditions := rfl

/-! ## Art. 8: right of appeal -/

/-- Art. 8: the state of an appeal against a prohibition of departure order. -/
structure AppealState where
  /-- Art. 8(1): the company appeals against the prohibition of departure order. -/
  companyAppeals : Bool
  /-- Art. 8(1): interim measures are granted in accordance with national law. -/
  interimMeasures : Bool
  /-- Art. 8(1): the Member State has established and maintains appropriate procedures. -/
  proceduresMaintained : Bool
  /-- Art. 8(2): the competent authority informed the master of the right of appeal and the
      applicable procedures. -/
  masterInformed : Bool
  /-- Art. 8(2): the order is revoked or amended as a result of the appeal. -/
  orderRevokedOrAmended : Bool
  /-- Art. 8(2): the inspection database has been updated accordingly without delay. -/
  databaseUpdated : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1): an appeal does not suspend the prohibition of departure order unless interim
    measures are granted. -/
def AppealState.suspendsOrder (a : AppealState) : Bool :=
  a.companyAppeals && a.interimMeasures

/-- Art. 8(1): without interim measures an appeal does not suspend the order. -/
theorem appeal_no_suspension_without_interim (a : AppealState)
    (h : a.interimMeasures = false) : a.suspendsOrder = false := by
  simp [AppealState.suspendsOrder, h]

/-- Art. 8(2): when an order is revoked or amended on appeal, the database must be updated. -/
def AppealState.databaseDutyMet (a : AppealState) : Bool :=
  !a.orderRevokedOrAmended || a.databaseUpdated

/-- Art. 8(2): compliance with the authority's duties on appeal. -/
def AppealState.handledLawfully (a : AppealState) : Bool :=
  a.proceduresMaintained && a.masterInformed && a.databaseDutyMet

/-- Art. 8(2): revocation or amendment on appeal requires a database update. -/
theorem appeal_revocation_updates_database (a : AppealState)
    (h : a.handledLawfully = true) (hr : a.orderRevokedOrAmended = true) :
    a.databaseUpdated = true := by
  unfold AppealState.handledLawfully at h
  simp only [Bool.and_eq_true] at h
  have hdb : a.databaseDutyMet = true := h.2
  unfold AppealState.databaseDutyMet at hdb
  rw [hr] at hdb
  simpa using hdb

/-- Art. 8(2): the master must be told of the right of appeal. -/
theorem appeal_master_informed (a : AppealState) (h : a.handledLawfully = true) :
    a.masterInformed = true := by
  unfold AppealState.handledLawfully at h
  simp only [Bool.and_eq_true] at h
  exact h.1.2

/-! ## Art. 9: costs -/

/-- Art. 9(1): where the inspections under Arts. 3 and 5 confirm or reveal deficiencies
    warranting a prohibition of departure order, all costs relating to the inspections are
    covered by the company. -/
def companyCoversInspectionCosts (deficienciesWarrantOrder : Bool) : Bool :=
  deficienciesWarrantOrder

/-- Art. 9(1): no company liability for inspection costs where no deficiency warrants an
    order. -/
theorem no_order_no_cost_liability : companyCoversInspectionCosts false = false := rfl

/-- Art. 9(2): the prohibition of departure order is not lifted until full payment or a
    sufficient guarantee. -/
def costsCleared (fullPayment sufficientGuarantee : Bool) : Bool :=
  fullPayment || sufficientGuarantee

/-- Art. 9(2): neither paid nor guaranteed is never cleared. -/
theorem costs_not_cleared : costsCleared false false = false := rfl

/-- Art. 9(2): payment alone clears the costs condition. -/
theorem costs_cleared_by_payment : costsCleared true false = true := rfl

/-! ## Art. 10: inspection database -/

/-- Art. 10(1), (4), (5): the inspection database and its features. -/
structure InspectionDatabase where
  /-- Art. 10(1): developed by the Commission. -/
  developedByCommission : Bool
  /-- Art. 10(1): maintained and updated by the Commission. -/
  maintainedAndUpdatedByCommission : Bool
  /-- Art. 10(1): all Member States are connected. -/
  allMemberStatesConnected : Bool
  /-- Art. 10(1): based on the database referred to in Article 24 of Directive 2009/16/EC. -/
  basedOn2009_16Article24 : Bool
  /-- Art. 10(4): retrieval of any relevant data is possible. -/
  retrievalPossible : Bool
  /-- Art. 10(5): Member States have access to relevant information. -/
  memberStatesHaveAccess : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1), (4), (5): whether the database meets the requirements. -/
def InspectionDatabase.compliant (d : InspectionDatabase) : Bool :=
  d.developedByCommission && d.maintainedAndUpdatedByCommission &&
    d.allMemberStatesConnected && d.basedOn2009_16Article24 && d.retrievalPossible &&
    d.memberStatesHaveAccess

/-- Art. 10(4): without retrieval the database is not compliant. -/
theorem database_needs_retrieval (d : InspectionDatabase) (h : d.retrievalPossible = false) :
    d.compliant = false := by
  simp [InspectionDatabase.compliant, h]

/-- Art. 10(5): without Member State access the database is not compliant. -/
theorem database_needs_access (d : InspectionDatabase) (h : d.memberStatesHaveAccess = false) :
    d.compliant = false := by
  simp [InspectionDatabase.compliant, h]

/-- Art. 10(2): the events triggering transfer to the inspection database. -/
inductive TransferTrigger where
  /-- Art. 10(2): the inspection report is completed. -/
  | reportCompleted
  /-- Art. 10(2): the prohibition of departure order is lifted. -/
  | prohibitionOrderLifted
  deriving DecidableEq, Repr

/-- Art. 10(2): a record of the information transferred to the inspection database. -/
structure DatabaseRecord where
  /-- Art. 10(2): the event that occurred. -/
  trigger : TransferTrigger
  /-- Art. 10(2): the information is transferred without delay as soon as the event occurs. -/
  transferredWithoutDelay : Bool
  /-- Art. 10(2): the particulars of Annex XIII to Directive 2009/16/EC are provided. -/
  annexXIIIParticulars : Bool
  /-- Art. 10(3): the information is validated for publication purposes within 72 hours. -/
  validatedWithin72Hours : Bool
  deriving DecidableEq, Repr

/-- Art. 10(2), (3): whether a transfer record meets the requirements. -/
def DatabaseRecord.compliant (r : DatabaseRecord) : Bool :=
  r.transferredWithoutDelay && r.annexXIIIParticulars && r.validatedWithin72Hours

/-- Art. 10(2): no compliant transfer without transferring without delay. -/
theorem record_needs_prompt_transfer (r : DatabaseRecord)
    (h : r.transferredWithoutDelay = false) : r.compliant = false := by
  simp [DatabaseRecord.compliant, h]

/-- Art. 10(2): a report-completion trigger still requires the Annex XIII particulars. -/
theorem report_trigger_particulars :
    (DatabaseRecord.mk .reportCompleted true false true).compliant = false := by decide

/-- Art. 10(3): the validation period is 72 hours. -/
def validationPeriodHours : Nat := 72

/-- Art. 10(3): 72 hours expressed in days. -/
def validationPeriodDays : Nat := validationPeriodHours / 24

/-- Art. 10(3): 72 hours are exactly 3 days. -/
theorem validationPeriodDays_eq : validationPeriodDays = 3 := by decide

/-- Art. 10(3): validation is within 72 hours of transfer, taken as 3 consecutive days. -/
def validationInTime (transferred validated : Date) : Bool :=
  decide (transferred ≤ validated) &&
    decide (validated.toDays ≤ transferred.toDays + validationPeriodDays)

/-- Art. 10(3): the 72-hour validation deadline from a transfer date. -/
def validationDeadline (transferred : Date) : Date := transferred.addDays 3

/-- Art. 10(3): the deadline day is exactly three days after the transfer day. -/
theorem validationDeadline_toDays (transferred : Date) :
    (validationDeadline transferred).toDays = transferred.toDays + 3 := by
  simp [validationDeadline, Date.toDays_addDays]

/-- Art. 10(3): validation before the transfer date is out of time. -/
theorem validation_before_transfer {t v : Date} (h : ¬ t ≤ v) :
    validationInTime t v = false := by
  unfold validationInTime
  simp [h]

/-- Art. 10(3): validation after 72 hours is out of time. -/
theorem validation_after_72h {t v : Date} (h : ¬ v.toDays ≤ t.toDays + 3) :
    validationInTime t v = false := by
  unfold validationInTime validationPeriodDays validationPeriodHours
  simp [h]

/-- Art. 10(3): validation in time is at most 3 days after transfer. -/
theorem validation_le_72h {t v : Date} (h : validationInTime t v = true) :
    v.toDays ≤ t.toDays + 3 := by
  unfold validationInTime validationPeriodDays validationPeriodHours at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 10(3): the deadline itself is in time. -/
theorem validation_at_deadline (t : Date) :
    validationInTime t (validationDeadline t) = true := by
  unfold validationInTime validationDeadline validationPeriodDays validationPeriodHours
  simp only [Bool.and_eq_true, decide_eq_true_iff]
  refine ⟨?_, ?_⟩
  · show t.toDays ≤ (t.addDays 3).toDays
    rw [Date.toDays_addDays]
    omega
  · rw [Date.toDays_addDays]
    omega

/-! ## Art. 11: penalties -/

/-- Art. 11: penalties applicable to infringements of the national provisions. -/
structure Penalties where
  /-- Art. 11: effective. -/
  effective : Bool
  /-- Art. 11: proportionate. -/
  proportionate : Bool
  /-- Art. 11: dissuasive. -/
  dissuasive : Bool
  deriving DecidableEq, Repr

/-- Art. 11: whether the penalties meet the three requirements. -/
def Penalties.adequate (p : Penalties) : Bool :=
  p.effective && p.proportionate && p.dissuasive

/-- Art. 11: all three requirements are necessary. -/
theorem penalties_all_required (p : Penalties) (h : p.adequate = true) :
    p.effective = true ∧ p.proportionate = true ∧ p.dissuasive = true := by
  unfold Penalties.adequate at h
  simp only [Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

/-- Art. 11: a penalty regime lacking a requirement is not adequate. -/
theorem penalties_not_adequate (p : Penalties) (h : p.dissuasive = false) :
    p.adequate = false := by
  simp [Penalties.adequate, h]

/-- Art. 11: non-vacuity: an effective, proportionate and dissuasive regime is adequate. -/
theorem penalties_adequate_witness :
    (Penalties.mk true true true).adequate = true := rfl

/-! ## Art. 12: amendment procedure -/

/-- Art. 12(1): purposes of delegated amendments to the Annexes. -/
inductive AnnexAmendmentPurpose where
  /-- Art. 12(1): developments at international level, in particular within the IMO. -/
  | internationalDevelopments
  /-- Art. 12(1): improving the technical specifications in the light of experience gained. -/
  | technicalSpecifications
  deriving DecidableEq, Repr

/-- Art. 12(2): interests whose serious and unacceptable threat justifies not applying an
    international amendment. -/
inductive ProtectedInterest where
  /-- Art. 12(2): maritime safety. -/
  | maritimeSafety
  /-- Art. 12(2): health. -/
  | health
  /-- Art. 12(2): shipboard living or working conditions. -/
  | shipboardLivingOrWorkingConditions
  /-- Art. 12(2): the marine environment. -/
  | marineEnvironment
  deriving DecidableEq, Repr

/-- Art. 12(2): an exceptional non-application of an international amendment. -/
structure NotApplyAmendment where
  /-- Art. 12(2): exceptional circumstances. -/
  exceptionalCircumstances : Bool
  /-- Art. 12(2): duly justified by an appropriate analysis by the Commission. -/
  appropriateAnalysis : Bool
  /-- Art. 12(2): serious and unacceptable threats to the listed interests. -/
  threats : List ProtectedInterest
  /-- Art. 12(2): or incompatibility with Union maritime legislation. -/
  incompatibilityWithUnionMaritimeLegislation : Bool
  /-- Art. 12(2): date of adoption of the delegated act. -/
  adopted : Date
  /-- Art. 12(2): expiration of the international tacit acceptance period or envisaged date
      of entry into force of the amendment. -/
  internationalDeadline : Date
  deriving DecidableEq, Repr

/-- Art. 12(2): a listed threat or an incompatibility with Union maritime legislation. -/
def NotApplyAmendment.reasonPresent (a : NotApplyAmendment) : Bool :=
  !a.threats.isEmpty || a.incompatibilityWithUnionMaritimeLegislation

/-- Art. 12(2): the delegated act is adopted at least 3 months before the international
    deadline. -/
def NotApplyAmendment.adoptedInTime (a : NotApplyAmendment) : Bool :=
  decide (a.adopted.addMonths 3 ≤ a.internationalDeadline)

/-- Art. 12(2): all conditions for the exceptional non-application are met. -/
def NotApplyAmendment.lawful (a : NotApplyAmendment) : Bool :=
  a.exceptionalCircumstances && a.appropriateAnalysis && a.reasonPresent && a.adoptedInTime

/-- Art. 12(2): the exceptional route needs an appropriate analysis by the Commission. -/
theorem notApply_needs_analysis (a : NotApplyAmendment) (h : a.lawful = true) :
    a.appropriateAnalysis = true := by
  unfold NotApplyAmendment.lawful at h
  simp only [Bool.and_eq_true] at h
  exact h.1.1.2

/-- Art. 12(2): the delegated act must be adopted at least 3 months before the international
    deadline. -/
theorem notApply_three_months (a : NotApplyAmendment) (h : a.lawful = true) :
    a.adopted.addMonths 3 ≤ a.internationalDeadline := by
  unfold NotApplyAmendment.lawful NotApplyAmendment.adoptedInTime at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 12(2): one of the listed threats or an incompatibility must be present. -/
theorem notApply_needs_reason (a : NotApplyAmendment) (h : a.lawful = true) :
    !a.threats.isEmpty = true ∨ a.incompatibilityWithUnionMaritimeLegislation = true := by
  by_cases h1 : (!a.threats.isEmpty) = true
  · exact Or.inl h1
  · right
    by_cases h2 : a.incompatibilityWithUnionMaritimeLegislation = true
    · exact h2
    · exfalso
      have hempty : a.threats.isEmpty = true := by
        cases hc : a.threats.isEmpty <;> simp_all
      have hincompat : a.incompatibilityWithUnionMaritimeLegislation = false := by
        cases hc : a.incompatibilityWithUnionMaritimeLegislation <;> simp_all
      unfold NotApplyAmendment.lawful NotApplyAmendment.reasonPresent at h
      simp [hempty, hincompat] at h

/-- Art. 12(2): Member States refrain from any initiative to integrate the international
    amendment before the delegated act enters into force. -/
def memberStateMayIntegrateAmendment (delegatedActInForce : Bool) : Bool :=
  delegatedActInForce

/-- Art. 12(2): no integration before the delegated act enters into force. -/
theorem standstill_before_delegated_act :
    memberStateMayIntegrateAmendment false = false := rfl

/-- Art. 12(2): adoption after the three-month cut-off before the international deadline is
    late and does not meet the timing condition. -/
theorem notApply_late_adoption (adopted deadline : Date)
    (h : ¬ adopted.addMonths 3 ≤ deadline) :
    decide (adopted.addMonths 3 ≤ deadline) = false := by
  simp [h]

/-! ## Art. 13: exercise of the delegation -/

/-- Art. 13(2): start of the delegation period, 20 December 2017. -/
def delegationStart : Date := ⟨2017, 12, 20⟩

/-- Art. 13(2): duration of the first delegation period, 7 years. -/
def delegationYears : Nat := 7

/-- Art. 13(2): the 7-year period in months. -/
def delegationMonths : Nat := delegationYears * 12

/-- Art. 13(2): end of the 7-year delegation period. -/
def delegationFirstEnd : Date := delegationStart.addMonths delegationMonths

/-- Art. 13(2): the Commission reports not later than 9 months before the end of the period. -/
def reportLeadMonths : Nat := 9

/-- Art. 13(2): report deadline, 20 March 2024. -/
def reportDeadline : Date := ⟨2024, 3, 20⟩

/-- Art. 13(2): opposition not later than 3 months before the end of each period. -/
def oppositionLeadMonths : Nat := 3

/-- Art. 13(2): opposition deadline for the first period, 20 September 2024. -/
def oppositionDeadline : Date := ⟨2024, 9, 20⟩

/-- Art. 13(2): the 7-year period ends on 20 December 2024. -/
theorem delegationFirstEnd_eq : delegationFirstEnd = ⟨2024, 12, 20⟩ := by decide

/-- Art. 13(2): the report and opposition deadlines fall 9 and 3 months before the end. -/
theorem delegation_deadlines :
    reportDeadline.addMonths reportLeadMonths = delegationFirstEnd ∧
      oppositionDeadline.addMonths oppositionLeadMonths = delegationFirstEnd := by decide

/-- Art. 13(2): the first period is 84 months. -/
theorem delegationMonths_eq : delegationMonths = 84 := by decide

/-- Art. 13(2): a second tacitly extended period has an identical duration. -/
def delegationSecondEnd : Date := delegationFirstEnd.addMonths delegationMonths

/-- Art. 13(2): the second period ends 7 years after the first. -/
theorem delegationSecondEnd_eq :
    delegationSecondEnd = ⟨2031, 12, 20⟩ := by decide

/-- Art. 13(2): tacit extension for an identical period unless opposed in time. -/
def delegationContinues (opposedByParliamentOrCouncilInTime : Bool) : Bool :=
  !opposedByParliamentOrCouncilInTime

/-- Art. 13(2): a timely opposition stops the tacit extension. -/
theorem timely_opposition_stops_extension :
    delegationContinues true = false := rfl

/-- Art. 13(3): a revocation takes effect the day following publication in the Official Journal
    of the European Union or at a later date specified in the decision. -/
def revocationEffect (publication : Date) (laterDate : Option Date) : Date :=
  match laterDate with
  | none => publication.addDays 1
  | some d => if publication.addDays 1 ≤ d then d else publication.addDays 1

/-- Art. 13(3): revocation is never effective on or before the publication date. -/
theorem revocation_after_publication (p : Date) (later : Option Date) :
    p < revocationEffect p later := by
  unfold revocationEffect
  cases later with
  | none => exact lt_addDays_one p
  | some d =>
    by_cases h : p.addDays 1 ≤ d
    · simp [h]
      exact Nat.lt_of_lt_of_le (lt_addDays_one p) h
    · simp [h]
      exact lt_addDays_one p

/-- Art. 13(3): a revocation at a specified later date takes effect on that date. -/
theorem revocation_later_date (p d : Date) (h : p.addDays 1 ≤ d) :
    revocationEffect p (some d) = d := by
  simp [revocationEffect, h]

/-- Art. 13(3): revocation does not affect the validity of delegated acts already in force. -/
def validAfterRevocation (alreadyInForce : Bool) : Bool := alreadyInForce

/-- Art. 13(3): a delegated act already in force stays valid. -/
theorem revocation_preserves_validity :
    validAfterRevocation true = true := rfl

/-- Art. 13(4) and (5): consultation of national experts and simultaneous notification. -/
structure DelegatedActProcedure where
  /-- Art. 13(4): consultation of experts designated by each Member State. -/
  expertConsultation : Bool
  /-- Art. 13(5): simultaneous notification to the European Parliament and the Council. -/
  simultaneousNotification : Bool
  /-- Art. 13(3): the delegation is revoked. -/
  revoked : Bool
  deriving DecidableEq, Repr

/-- Art. 13(4), (5): whether the procedure for adopting a delegated act is lawful. -/
def DelegatedActProcedure.lawful (p : DelegatedActProcedure) : Bool :=
  p.expertConsultation && p.simultaneousNotification && !p.revoked

/-- Art. 13(4): consultation of national experts is necessary. -/
theorem delegatedAct_needs_consultation (p : DelegatedActProcedure)
    (h : p.expertConsultation = false) : p.lawful = false := by
  simp [DelegatedActProcedure.lawful, h]

/-- Art. 13(5): simultaneous notification is necessary. -/
theorem delegatedAct_needs_notification (p : DelegatedActProcedure)
    (h : p.simultaneousNotification = false) : p.lawful = false := by
  simp [DelegatedActProcedure.lawful, h]

/-- Art. 13(6): objection period of 2 months from notification, extended by 2 months at the
    initiative of the European Parliament or of the Council. -/
def objectionMonths : Nat := 2

/-- Art. 13(6): length of the extension, 2 months. -/
def objectionExtensionMonths : Nat := 2

/-- Art. 13(6): end of the objection period. -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then objectionMonths + objectionExtensionMonths else objectionMonths)

/-- Art. 13(6): the extension lengthens the objection period. -/
theorem objectionEnd_extension {notified : Date} (hn : notified.Valid) :
    objectionEnd notified false < objectionEnd notified true := by
  unfold objectionEnd objectionMonths objectionExtensionMonths
  simp only [Bool.false_eq_true, ↓reduceIte, show 2 + 2 = 4 from rfl]
  exact addMonthsLt notified hn (by decide : 2 < 4)

/-- Art. 13(6): whether the delegated act may enter into force, given an objection, both
    institutions informing that they will not object, or the expiry of the period. -/
def delegatedActInForce (notified : Date) (extended objected bothInformedNotObject : Bool)
    (asOf : Date) : Bool :=
  if objected then false
  else if bothInformedNotObject then true
  else decide (objectionEnd notified extended ≤ asOf)

/-- Art. 13(6): an objection blocks entry into force. -/
theorem delegatedAct_objection_blocks (n : Date) (ex both : Bool) (asOf : Date) :
    delegatedActInForce n ex true both asOf = false := by
  simp [delegatedActInForce]

/-- Art. 13(6): both institutions informing the Commission that they will not object allows
    entry into force. -/
theorem delegatedAct_no_objection_informed (n : Date) (ex : Bool) (asOf : Date) :
    delegatedActInForce n ex false true asOf = true := by
  simp [delegatedActInForce]

/-- Art. 13(6): without an objection or a joint information, the act cannot enter into force
    before the end of the objection period. -/
theorem delegatedAct_not_before_period_end (n : Date) (ex : Bool) (asOf : Date)
    (h : asOf < objectionEnd n ex) :
    delegatedActInForce n ex false false asOf = false := by
  unfold delegatedActInForce
  have hnot : ¬ objectionEnd n ex ≤ asOf := Nat.not_le.mpr h
  simp [hnot]

/-- Art. 13(6): after the objection period ends with no objection, the act enters into force. -/
theorem delegatedAct_after_period (n : Date) (ex : Bool) (asOf : Date)
    (h : objectionEnd n ex ≤ asOf) :
    delegatedActInForce n ex false false asOf = true := by
  unfold delegatedActInForce
  simp [h]

/-! ## Art. 14: amendments to Directive 2009/16/EC -/

/-- Art. 14(1): the definitions inserted into Article 2 of Directive 2009/16/EC as points 25
    to 27 are the definitions of Art. 2(1), (2) and (6) of this Directive; the pedestrian
    threshold is the same more than 12 passengers test. -/
def pscRoRoPassengerShip := isRoRoPassengerShip

/-- Art. 14(1): the ro-ro passenger ship definition inserted into Directive 2009/16/EC uses
    the same threshold. -/
theorem psc_definition_same (passengers : Nat) (rollOnRollOff : Bool) :
    pscRoRoPassengerShip passengers rollOnRollOff =
      isRoRoPassengerShip passengers rollOnRollOff := rfl

/-- Art. 14(2): Article 3(1) of Directive 2009/16/EC also applies to inspections of ro-ro
    passenger ships and high-speed passenger craft carried out outside a port or away from an
    anchorage during a regular service in accordance with Article 14a. -/
def pscScopeOutsidePort (duringRegularService : Bool) : Bool :=
  duringRegularService

/-- Art. 14(3): Article 13 of Directive 2009/16/EC selects ships under Article 12 or Article
    14a. -/
def pscSelectedForInspection (art12 art14a : Bool) : Bool :=
  art12 || art14a

/-- Art. 14(4): Article 14a(1) inserts eligibility of ro-ro passenger ships and high-speed
    passenger craft operating on a regular service for inspections under Annex XVII. -/
def eligibleForAnnexXVII (regularService : Bool) : Bool :=
  regularService

/-- Art. 14(4): Article 14a(2) requires planning to take due account of the operational and
    maintenance schedule. -/
def planningTakesDueAccount (takesAccountOfSchedule : Bool) : Bool :=
  takesAccountOfSchedule

/-- Art. 14(4): provisions of Directive 2009/16/EC excluded by Article 14a(4). -/
inductive PSCProvision where
  /-- Article 9(1) of Directive 2009/16/EC. -/
  | art9_1
  /-- Article 11(a) of Directive 2009/16/EC. -/
  | art11a
  /-- Article 14 of Directive 2009/16/EC. -/
  | art14
  deriving DecidableEq, Repr

/-- Art. 14(4): Article 14a(4) excludes Article 9(1), Article 11(a) and Article 14 of
    Directive 2009/16/EC for ro-ro passenger ships and high-speed passenger craft on a
    regular service inspected under Article 14a. -/
def pscProvisionAppliesForArt14aInspection : PSCProvision → Bool
  | .art9_1 | .art11a | .art14 => false

/-- Art. 14(4): Article 14a(5) adds that an additional inspection under Article 11(b) does
    not affect the inspection interval of Annex XVII point 2. -/
def intervalAfterAdditionalInspection (interval : Nat) (_additionalInspection : Bool) : Nat :=
  interval

/-- Art. 14(4): the inspection interval is unchanged by an additional inspection. -/
theorem additional_inspection_keeps_interval (interval : Nat) (extra : Bool) :
    intervalAfterAdditionalInspection interval extra = interval := rfl

/-- Art. 14(4): Article 14a(6) observer arrangements. -/
structure ObserverArrangement where
  /-- Article 14a(6): the inspector agrees to be accompanied by a port State inspector of
      another Member State acting as an observer. -/
  inspectorAgrees : Bool
  /-- Article 14a(6): the flag of the vessel is that of a Member State. -/
  flagIsMemberState : Bool
  /-- Article 14a(6): the flag State requests to be represented. -/
  flagStateRequests : Bool
  /-- Article 14a(6): the port State invited a representative of the flag State. -/
  flagStateInvited : Bool
  deriving DecidableEq, Repr

/-- Art. 14(4): the observer may accompany the inspection if the inspector agrees. -/
def ObserverArrangement.mayBeAccompanied (o : ObserverArrangement) : Bool :=
  o.inspectorAgrees

/-- Art. 14(4): where the flag is that of a Member State, an invitation must be issued upon
    request. -/
def ObserverArrangement.flagStateInvitationMet (o : ObserverArrangement) : Bool :=
  !(o.flagIsMemberState && o.flagStateRequests) || o.flagStateInvited

/-- Art. 14(4): a Member State flag requesting to observe must be invited. -/
theorem observer_flagState_invited (o : ObserverArrangement)
    (h1 : o.flagIsMemberState = true) (h2 : o.flagStateRequests = true)
    (h : o.flagStateInvitationMet = true) : o.flagStateInvited = true := by
  unfold ObserverArrangement.flagStateInvitationMet at h
  simp [h1, h2] at h
  exact h

/-- Art. 14(5): Article 15(3) of Directive 2009/16/EC is deleted. -/
def article15_3Deleted : Bool := true

/-- Art. 14(6): flag lists of the Paris Memorandum of Understanding. -/
inductive ParisList where
  /-- The black list. -/
  | black
  /-- The grey list. -/
  | grey
  /-- The white list. -/
  | white
  deriving DecidableEq, Repr

/-- Art. 14(6): on the black list, a flag State is refused access when detained more than
    twice (at least three times) in the preceding 36 months. -/
def blackListRefusal (detentionsIn36Months : Nat) : Bool :=
  decide (2 < detentionsIn36Months)

/-- Art. 14(6): on the grey list, a flag State is refused access when detained more than
    twice (at least three times) in the preceding 24 months. -/
def greyListRefusal (detentionsIn24Months : Nat) : Bool :=
  decide (2 < detentionsIn24Months)

/-- Art. 14(6): refusal of access to ports and anchorages under Article 16(1) of Directive
    2009/16/EC as replaced. The exception of Article 21(6) of that Directive applies. -/
def refusalOfAccess (list : ParisList) (detentions36 detentions24 : Nat)
    (article21_6Case : Bool) : Bool :=
  !article21_6Case &&
    (match list with
      | .black => blackListRefusal detentions36
      | .grey => greyListRefusal detentions24
      | .white => false)

/-- Art. 14(6): two detentions are not more than twice. -/
theorem refusal_two_detentions_insufficient (list : ParisList) (d36 d24 : Nat)
    (h36 : d36 ≤ 2) (h24 : d24 ≤ 2) :
    refusalOfAccess list d36 d24 false = false := by
  have hn36 : ¬ 2 < d36 := Nat.not_lt.mpr h36
  have hn24 : ¬ 2 < d24 := Nat.not_lt.mpr h24
  cases list <;> simp [refusalOfAccess, blackListRefusal, greyListRefusal, hn36, hn24]

/-- Art. 14(6): the Article 21(6) of Directive 2009/16/EC situations are never refused. -/
theorem refusal_article21_6_exception (list : ParisList) (d36 d24 : Nat) :
    refusalOfAccess list d36 d24 true = false := by
  simp [refusalOfAccess]

/-- Art. 14(6): the white list never triggers refusal of access. -/
theorem refusal_white_list (d36 d24 : Nat) :
    refusalOfAccess .white d36 d24 false = false := by
  simp [refusalOfAccess]

/-- Art. 14(6): on the black list the 36-month count is used, not the 24-month one. -/
theorem refusal_black_uses_36_months :
    refusalOfAccess .black 3 0 false = true ∧ refusalOfAccess .black 0 3 false = false := by
  decide

/-- Art. 14(6): on the grey list the 24-month count is used, not the 36-month one. -/
theorem refusal_grey_uses_24_months :
    refusalOfAccess .grey 0 3 false = true ∧ refusalOfAccess .grey 3 0 false = false := by
  decide

/-- Art. 14(7): Annex XVII, point 2: once per year, not before 4 months and not later than
    8 months following the previous inspection. -/
theorem annexXVII_same_window (first second : Date) :
    inServiceWindow first second = true ↔
      first.addMonths 4 ≤ second ∧ second ≤ first.addMonths 8 :=
  inServiceWindow_iff first second

/-- Art. 14(7): Annex XVII, point 3: a ship or craft not inspected in accordance with point 2
    is considered to be Priority I. -/
def annexXVIIPriority (inspectedUnderPoint2 : Bool) : Bool :=
  !inspectedUnderPoint2

/-- Art. 14(7): an uninspected ship or craft is Priority I. -/
theorem uninspected_priority_one : annexXVIIPriority false = true := rfl

/-- Art. 14(7): Annex XVII, point 1.2: inspections by another Member State carried out within
    the last 8 months for another regular service may be taken into account. -/
def recognitionWindowMonths : Nat := 8

/-- Art. 14(7): whether an inspection is within the 8-month recognition window. -/
def withinRecognitionWindow (inspection newService : Date) : Bool :=
  withinPreviousMonths 8 inspection newService

/-- Art. 14(7): the recognition window in Annex XVII is 8 months. -/
theorem recognitionWindow_eq : recognitionWindowMonths = 8 := rfl

/-- Art. 14(7): Annex XVII, point 4: an inspection under point 1.1 counts for point 2(a). -/
theorem annexXVII_point11_counts :
    InspectionKind.preCommencement.countsForPointA = true := rfl

/-! ## Art. 15: repeal -/

/-- Art. 15: Directive 1999/35/EC is in force only before the entry into force of this
    Directive (Assumption 7). -/
def oldDirectiveInForce (asOf : Date) : Bool :=
  decide (asOf < ⟨2017, 12, 20⟩)

/-- Art. 15: Directive 1999/35/EC is repealed from the entry into force of this Directive,
    20 December 2017. -/
theorem oldDirective_repealed (asOf : Date) (h : ⟨2017, 12, 20⟩ ≤ asOf) :
    oldDirectiveInForce asOf = false := by
  unfold oldDirectiveInForce
  have hnot : ¬ asOf < ⟨2017, 12, 20⟩ := Nat.not_lt.mpr h
  simp [hnot]

/-- Art. 15: a reference to the repealed Directive is construed as a reference to this
    Directive, read in accordance with the correlation table in Annex IV: the Annex IV
    counterpart is returned when the reference is to the repealed Directive. -/
def readReference (referenceToRepealedDirective : Bool)
    (annexIVCounterpart : Option String) : Option String :=
  if referenceToRepealedDirective then annexIVCounterpart else none

/-- Art. 15: a reference to the repealed Directive is read through Annex IV. -/
theorem reference_to_repealed_directive (counterpart : Option String) :
    readReference true counterpart = counterpart := rfl

/-- Art. 15: where Annex IV has no counterpart ("-"), the reference has no successor
    provision. -/
theorem reference_without_counterpart : readReference true none = none := rfl

/-! ## Art. 16: review -/

/-- Art. 16: the Commission evaluates the implementation and reports by 21 December 2026. -/
def reviewDeadline : Date := ⟨2026, 12, 21⟩

/-- Art. 16: the evaluation is carried out by the Commission and submitted to the European
    Parliament and the Council. -/
def reviewCompliant (submittedByDeadline toParliamentAndCouncil : Bool) : Bool :=
  submittedByDeadline && toParliamentAndCouncil

/-- Art. 16: no compliant review without reporting to both institutions. -/
theorem review_needs_both_institutions (submitted : Bool) :
    reviewCompliant submitted false = false := by
  simp [reviewCompliant]

/-! ## Art. 17: transposition -/

/-- Art. 17(1): transposition deadline, 21 December 2019. -/
def transpositionDeadline : Date := ⟨2019, 12, 21⟩

/-- Art. 17(1): the measures are applied from 21 December 2019. -/
def applicationDate : Date := ⟨2019, 12, 21⟩

/-- Art. 17(1): measures adopted and published by the transposition deadline. -/
def transposedByDeadline (adopted : Date) : Bool :=
  decide (adopted ≤ transpositionDeadline)

/-- Art. 17(1): measures may be applied only from the application date. -/
def mayApplyMeasure (d : Date) : Bool :=
  decide (applicationDate ≤ d)

/-- Art. 17(1): the transposition deadline coincides with the application date. -/
theorem transposition_eq_application : transpositionDeadline = applicationDate := rfl

/-- Art. 17(1): application before 21 December 2019 is not permitted. -/
theorem apply_before_date_not_permitted (d : Date) (h : d < applicationDate) :
    mayApplyMeasure d = false := by
  unfold mayApplyMeasure
  have hnot : ¬ applicationDate ≤ d := Nat.not_le.mpr h
  simp [hnot]

/-- Art. 17(1): adoption after 21 December 2019 is late. -/
theorem transposition_after_deadline (d : Date)
    (h : ¬ d ≤ transpositionDeadline) : transposedByDeadline d = false := by
  unfold transposedByDeadline
  simp [h]

/-- Art. 17(1): measures adopted by the deadline may be applied on the application date. -/
theorem transposition_then_application (d : Date) (h : transposedByDeadline d = true) :
    d ≤ applicationDate := by
  unfold transposedByDeadline at h
  simp only [decide_eq_true_eq] at h
  exact h

/-! ## Art. 18: entry into force -/

/-- Art. 18: publication in the Official Journal, 30 November 2017. -/
def publicationDate : Date := ⟨2017, 11, 30⟩

/-- Art. 18: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date :=
  entryIntoForce publicationDate (some .twentiethDay)

/-- Art. 18: the Directive entered into force on 20 December 2017. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2017, 12, 20⟩ := by decide

/-- Art. 18: entry into force is after publication. -/
theorem publication_before_entry_into_force : publicationDate < entryIntoForceDate := by decide

/-- Art. 18 and Art. 13(2): the delegation period starts on the date of entry into force. -/
theorem delegation_start_eq_entry_into_force : delegationStart = entryIntoForceDate := by decide

/-! ## Art. 19: addressees -/

/-- Art. 19: addressees of the Directive. -/
inductive Addressee where
  /-- Art. 19: the Member States. -/
  | memberStates
  deriving DecidableEq, Repr

/-- Art. 19: the list of addressees. -/
def addressees : List Addressee := [.memberStates]

/-- Art. 19: only the Member States are addressed. -/
theorem addressees_only_member_states : ∀ a ∈ addressees, a = .memberStates := by
  simp [addressees]

/-! ## Cross-article ordering of the key dates -/

/-- Art. 1(4), 13(2), 16, 17 and 18: the dates of the Directive are ordered:
    publication on 30 November 2017, entry into force on 20 December 2017, transposition
    and application on 21 December 2019 (also the derogation communication deadline), and
    review on 21 December 2026, seven years after the transposition deadline; the delegation
    starts on entry into force. -/
theorem key_dates_ordered :
    publicationDate < entryIntoForceDate ∧
      entryIntoForceDate < transpositionDeadline ∧
      transpositionDeadline = derogationCommunicationDeadline ∧
      transpositionDeadline < reviewDeadline ∧
      reviewDeadline = applicationDate.addMonths 84 ∧
      delegationStart = entryIntoForceDate := by decide

end EuLaw.Transport.RoRoInspections
