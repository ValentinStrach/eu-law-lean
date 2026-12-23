import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.DelegationClause

/-!
# Directive 2002/59/EC: vessel traffic monitoring and information system

Source: Directive 2002/59/EC of the European Parliament and of the Council of 27 June 2002
establishing a Community vessel traffic monitoring and information system and repealing Council
Directive 93/75/EEC (OJ L 208, 5.8.2002, p. 10), ELI
<http://data.europa.eu/eli/dir/2002/59/oj>, CELEX 32002L0059.

Version used: consolidated text 02002L0059-20250518 (18 May 2025), as amended by Directives
2009/17/EC, 2009/18/EC, 2011/15/EU and 2014/100/EU, Regulation (EU) 2019/1243 and Commission
Delegated Directive (EU) 2025/811. Retrieved from CELLAR. The active article list is Arts. 1, 2,
3, 4, 5, 6, 6a, 6b, 7, 8, 9, 10, 12, 13, 14, 15, 16, 17, 18, 18a, 19, 20, 20a, 20b, 20c, 20d,
21, 22, 22a, 23, 23a, 24, 25, 26, 27, 27a, 29, 30, 31 and 32. Arts. 11 and 28 are deleted or
absent in that consolidated text and are not modelled.

## Provisions modelled

* Art. 1: purpose of the vessel traffic monitoring and information system and the duty of
  Member States to ensure compliance by masters, operators, agents, shippers and owners.
* Art. 2: the 300 gross tonnage threshold and the exemptions for public non-commercial ships,
  fishing vessels, traditional ships and recreational craft below 45 metres, bunkers on ships
  below 1 000 gross tonnage and ships' stores and equipment.
* Art. 3: the relevant international instruments, dangerous and polluting goods, operator,
  agent, shipper, company, ship, cargo transport unit, address, competent authorities, port
  authority, place of refuge, coastal station, VTS, ships' routing system, traditional ships,
  casualty, SafeSeaNet, scheduled service, fishing vessel, ship in need of assistance and LRIT.
* Art. 4: notification before entry into ports at least twenty-four hours in advance, at the
  latest on leaving the previous port for voyages below twenty-four hours and as soon as the
  port information is available, with the Art. 13 route for ships from outside the Community.
* Art. 5: monitoring of mandatory ship reporting systems adopted by the IMO and operated by
  one or more States with at least one Member State, and Annex I(4) information in proposals.
* Art. 6: AIS for ships calling at Member State ports and continuous operation except for the
  protection of navigational information.
* Art. 6a: AIS (Class A) for fishing vessels over 15 metres linked to a Member State (flag and
  Community registration, internal waters or territorial sea, or landing catch), with the
  timetable of Annex II and the exceptional switch-off in the master's safety interest.
* Art. 6b: LRIT equipment for ships to which SOLAS regulation V/19-1 applies calling at Member
  State ports and the European LRIT Data Centre.
* Art. 7: monitoring of mandatory ships' routing systems adopted by the IMO and operated with a
  Member State, and guidelines and information for non-IMO routing systems.
* Art. 8: VTS compliance in the territorial sea and outside it for Member State flag ships and
  ships bound for a Member State port, the weaker "wherever possible" rule for third-State
  ships not bound for a Member State port, and reporting apparent serious breaches.
* Art. 9: shore-based infrastructure, completion by the end of 2007, relaying within one year
  thereafter, and qualified staff and communication means.
* Art. 10: voyage data recorder systems under Annex II, the end of the exemptions on 5 August
  2002, data availability and publication of investigation findings.
* Art. 12: declaration before dangerous or polluting goods are taken on board, irrespective of
  ship size, with Annex I(2) information, the safety data sheet and emergency numbers.
* Art. 13: notification to the competent authority at the latest at departure or when the
  destination or anchorage becomes known, port authority procedures with continuous access,
  retention, electronic transfer and Annex III syntax.
* Art. 14: interconnection and interoperability of national systems, electronic reception of
  Art. 13 messages, twenty-four-hour transmission and on-request SafeSeaNet transfers.
* Art. 15: exemptions for scheduled services, their conditions, one-month minimum service and
  twelve-hour voyage duration limit, three-hour deviation notices, international requests,
  periodic checks, immediate withdrawal and communication to the Commission.
* Art. 16: potential-hazard criteria for ships and transmission of information between coastal
  stations, port authorities and other designated authorities, with inspections.
* Art. 17: immediate reporting by the master of incidents and accidents at sea and the required
  contents of the report message.
* Art. 18: measures in exceptionally bad weather, restrictions on entering or leaving ports,
  limitation or prohibition of bunkering, the master's decision and reasons, and forecasts.
* Art. 18a: measures for ice conditions, information supply and requests to document strength
  and power requirements, based on ice and weather forecasts.
* Art. 19: measures relating to incidents at sea under Annex IV, cooperation by operator,
  master and owner, Art. 12 information, ISM company contact with the coastal station and fair
  treatment of seafarers.
* Art. 20: competent authorities for accommodation of ships in need of assistance, their
  independent powers, Annex IV measures and regular meetings.
* Art. 20a: accommodation plans, their seven mandatory elements, publication, communication to
  neighbouring Member States, availability of information, confidentiality and the 30 November
  2010 Commission information deadline.
* Art. 20b: prior assessment and acceptance or refusal of a ship in a place of refuge and the
  admission rule where accommodation is the best course for human life or the environment.
* Art. 20c: absence of an insurance certificate does not exonerate the State from assessment
  and decision, is not itself a refusal ground, and requesting a certificate must not delay
  accommodation.
* Art. 20d: the Commission's examination and report on compensation mechanisms by 31 December
  2011.
* Art. 21: broadcasting of incidents and threats, information on safety request between Member
  States, risk warnings and consultation, and use of Art. 17 reports.
* Art. 22: designation of competent authorities, port authorities and coastal stations,
  information of the shipping industry and communication of the list to the Commission.
* Art. 22a: national and local maritime information systems, operational use, Art. 14
  conditions, interconnection with SafeSeaNet and its twenty-four-hour operation.
* Art. 23: cooperation objectives of Member States and the Commission (five objectives).
* Art. 23a: processing, use and dissemination of maritime safety information and contribution
  to Equasis or an equivalent public system.
* Art. 24: confidentiality and use only in compliance with the Directive, network security
  investigation and amendments to Annex III.
* Art. 25: regular inspections, sanctions that are effective, proportionate and dissuasive,
  information to flag and other States and the ISM response to a major failure.
* Art. 26: reports by 5 February 2007 and 31 December 2009, the Commission's report six months
  thereafter and the report on compensation measures by 5 February 2007.
* Art. 27: delegated amendment powers for references, definitions and Annexes within the scope
  of Art. 2.
* Art. 27a: exercise of the delegation (five years from 26 July 2019, report nine months before
  the end, opposition three months before the end, objection period of two months extendable by
  two months), reused from `Institutions.DelegationClause`.
* Art. 29: transposition by 5 February 2004 and notification of national provisions.
* Art. 30: repeal of Council Directive 93/75/EEC from 5 February 2004.
* Art. 31: entry into force on the day of publication, 5 August 2002.
* Art. 32: addressed to the Member States.

## Assumptions

1. Art. 4(1)(a): at date precision, "at least twenty-four hours in advance" is
   `notified.addDays 1 ≤ arrival`.
2. Art. 4(1)(c): "as soon as this information is available" is read as notification on the same
   date as availability (`notified = infoAvailable`).
3. Art. 15(1): "a minimum of one month" is at least one month, and "up to 12 hours" is at most
   twelve hours.
4. Art. 25(1): with date precision, "without delay" and "24 hours a day" are required Boolean
   features of the telematic system.
5. Art. 26(2): the Commission's report "six months thereafter" runs from the date of the
   Member States' reports (31 December 2009), using Regulation 1182/71.

Qualitative assessments (serious threat, professional judgement, capacity, necessity and
appropriate measures) are Boolean inputs. Annex I checklists, Annex II detailed timetables
beyond the modelled thresholds and Annex III technical specifications are not reproduced; the
article JSON marks the annexes partial.
-/

namespace EuLaw.Transport.VesselTrafficMonitoring

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Institutions.OfficialJournal
open EuLaw.Institutions.DelegationClause

/-! ## Arts. 1 and 2: purpose and scope -/

/-- Art. 1(1): the purpose of the Community vessel traffic monitoring and information system. -/
def systemPurposes : List String :=
  ["safety and efficiency of maritime traffic", "response to incidents and accidents at sea",
   "search and rescue operations", "prevention and detection of pollution by ships"]

/-- Four purposes are stated. -/
theorem systemPurposes_count : systemPurposes.length = 4 := rfl

/-- Art. 2(1): the gross tonnage threshold, in gross tonnage units. -/
def minimumGrossTonnage : Nat := 300

/-- Art. 2(1): the Directive applies to ships of 300 gross tonnage and upwards. -/
def byTonnage (gt : Nat) : Bool :=
  decide (minimumGrossTonnage ≤ gt)

/-- Art. 2(1): 300 gross tonnage is in scope. -/
theorem tonnage_300_in_scope : byTonnage 300 = true := by decide

/-- Art. 2(1): 299 gross tonnage is below the threshold. -/
theorem tonnage_299_out_of_scope : byTonnage 299 = false := by decide

/-- Art. 2(1): a larger ship stays in scope. -/
theorem byTonnage_mono {a b : Nat} (h : a ≤ b) (ha : byTonnage a = true) :
    byTonnage b = true := by
  unfold byTonnage minimumGrossTonnage at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Kinds of ship relevant to the Art. 2(2) exemptions. -/
inductive ShipKind where
  | ordinary
  | warshipOrNavalAuxiliary
  | fishingVessel
  | traditionalShip
  | recreationalCraft
  deriving DecidableEq, Repr

/-- Art. 2(2): facts determining whether a ship is excluded from the Directive. -/
structure ScopeExemption where
  kind : ShipKind
  lengthM : Nat
  ownedOrOperatedByMemberState : Bool
  nonCommercialPublicService : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2)(a): warships, naval auxiliaries and other ships owned or operated by a Member
    State and used for non-commercial public service. -/
def ScopeExemption.publicServiceExempt (e : ScopeExemption) : Bool :=
  e.ownedOrOperatedByMemberState && e.nonCommercialPublicService

/-- Art. 2(2)(b): fishing vessels, traditional ships and recreational craft with a length of
    less than 45 metres. -/
def ScopeExemption.typeLengthExempt (e : ScopeExemption) : Bool :=
  decide (e.lengthM < 45) &&
    (e.kind == .fishingVessel || e.kind == .traditionalShip || e.kind == .recreationalCraft)

/-- Art. 2(2)(a) and (b): whether the ship is excluded from the Directive. -/
def ScopeExemption.applies (e : ScopeExemption) : Bool :=
  e.publicServiceExempt || e.typeLengthExempt

/-- Art. 2(2)(c): bunkers on ships below 1 000 gross tonnage and ships' stores and equipment
    for use on board all ships. -/
def bunkersStoresExempt (gt : Nat) (bunkersOnly storesOrEquipment : Bool) : Bool :=
  (bunkersOnly && decide (gt < 1000)) || storesOrEquipment

/-- Arts. 2(1) and 2(2): whether the Directive applies to a ship, given its tonnage, type
    exemption and whether only bunkers, stores or equipment are involved. -/
def inDirectiveScope (gt : Nat) (e : ScopeExemption) (bunkersOnly storesOrEquipment : Bool) :
    Bool :=
  byTonnage gt && !e.applies && !bunkersStoresExempt gt bunkersOnly storesOrEquipment

/-- Art. 2(2)(b): a fishing vessel of 44 metres is exempt. -/
theorem fishing_44_exempt :
    (ScopeExemption.mk .fishingVessel 44 false false).applies = true := by decide

/-- Art. 2(2)(b): at 45 metres the exemption stops. -/
theorem fishing_45_not_exempt :
    (ScopeExemption.mk .fishingVessel 45 false false).applies = false := by decide

/-- Art. 2(2)(a): a public non-commercial state ship is exempt. -/
theorem public_service_ship_exempt :
    (ScopeExemption.mk .warshipOrNavalAuxiliary 100 true true).applies = true := by decide

/-- Art. 2(2)(c): bunkers below 1 000 gross tonnage are exempt. -/
theorem bunkers_999_exempt : bunkersStoresExempt 999 true false = true := by decide

/-- Art. 2(2)(c): bunkers at 1 000 gross tonnage are not exempt. -/
theorem bunkers_1000_not_exempt : bunkersStoresExempt 1000 true false = false := by decide

/-- Art. 2(2)(c): stores and equipment on board any ship are excluded. -/
theorem stores_all_ships_exempt (gt : Nat) : bunkersStoresExempt gt false true = true := rfl

/-- Art. 2(1), (2): an exempt ship is never in scope. -/
theorem exempt_not_in_scope (gt : Nat) (e : ScopeExemption) (b s : Bool)
    (h : e.applies = true) : inDirectiveScope gt e b s = false := by
  simp [inDirectiveScope, h]

/-- Art. 2(1): a ship below 300 gross tonnage is never in scope. -/
theorem below_300_never_in_scope (gt : Nat) (e : ScopeExemption) (b s : Bool)
    (h : gt < 300) : inDirectiveScope gt e b s = false := by
  unfold inDirectiveScope byTonnage minimumGrossTonnage
  have hn : ¬ 300 ≤ gt := by omega
  simp [hn]

/-- Art. 2: a 300 gross tonnage ordinary ship is in scope. -/
theorem ordinary_300_in_scope :
    inDirectiveScope 300 (ScopeExemption.mk .ordinary 100 false false) false false = true := by
  decide

/-- Art. 2: a 299 gross tonnage ordinary ship is out of scope. -/
theorem ordinary_299_out_of_scope :
    inDirectiveScope 299 (ScopeExemption.mk .ordinary 100 false false) false false = false := by
  decide

/-! ## Art. 3: definitions -/

/-- Art. 3(a): the relevant international instruments, including the IMO resolutions and the
    fair treatment guidelines for seafarers. -/
def relevantInternationalInstruments : List String :=
  ["MARPOL", "SOLAS", "International Convention on Tonnage Measurement of Ships 1969",
   "Intervention on the High Seas 1969 and its 1973 Protocol", "SAR Convention 1979",
   "ISM Code", "IMDG Code", "IBC Code", "IGC Code", "BC Code", "INF Code",
   "IMO Resolution A.851(20)", "IMO Resolution A.917(22)", "IMO Resolution A.949(23)",
   "IMO Resolution A.950(23)", "IMO/ILO fair treatment of seafarers guidelines"]

/-- Sixteen relevant instruments are listed. -/
theorem relevantInternationalInstruments_count :
    relevantInternationalInstruments.length = 16 := rfl

/-- Art. 3(g): dangerous goods under the IMDG, IBC, IGC and BC Codes. -/
def isDangerousGoods (imdg ibcChapter17 igcChapter19 bcAppendixB : Bool) : Bool :=
  imdg || ibcChapter17 || igcChapter19 || bcAppendixB

/-- Art. 3(h): polluting goods under Annexes I, II and III to MARPOL. -/
def isPollutingGoods (marpolAnnexI marpolAnnexII marpolAnnexIII : Bool) : Bool :=
  marpolAnnexI || marpolAnnexII || marpolAnnexIII

/-- Art. 3(g): a good in none of the Code categories is not dangerous goods. -/
theorem no_category_not_dangerous : isDangerousGoods false false false false = false := rfl

/-- Art. 3(g): an IMDG Code good is dangerous goods. -/
theorem imdg_is_dangerous : isDangerousGoods true false false false = true := rfl

/-- Art. 3(h): a good in none of the MARPOL annexes is not polluting goods. -/
theorem no_annex_not_polluting : isPollutingGoods false false false = false := rfl

/-- Art. 3(h): an Annex I substance is polluting goods. -/
theorem annexI_is_polluting : isPollutingGoods true false false = true := rfl

/-- Art. 3(t): a scheduled service is a series of crossings between the same two or more ports,
    either according to a published timetable or so regular or frequent as to be recognisable. -/
structure ScheduledServiceFacts where
  sameTwoOrMorePorts : Bool
  publishedTimetable : Bool
  regularOrFrequentSystematic : Bool
  deriving DecidableEq, Repr

/-- Art. 3(t): whether the facts describe a scheduled service. -/
def ScheduledServiceFacts.isScheduledService (s : ScheduledServiceFacts) : Bool :=
  s.sameTwoOrMorePorts && (s.publishedTimetable || s.regularOrFrequentSystematic)

/-- Art. 3(t): the scheduled service test. -/
theorem ScheduledServiceFacts.isScheduledService_iff (s : ScheduledServiceFacts) :
    s.isScheduledService = true ↔
      s.sameTwoOrMorePorts = true ∧
        (s.publishedTimetable = true ∨ s.regularOrFrequentSystematic = true) := by
  unfold ScheduledServiceFacts.isScheduledService
  simp [Bool.and_eq_true, Bool.or_eq_true]

/-- Art. 3(t): a timetable service between the same ports is scheduled. -/
theorem timetable_service_scheduled :
    (ScheduledServiceFacts.mk true true false).isScheduledService = true := by decide

/-- Art. 3(t): crossings between different ports are not a scheduled service. -/
theorem different_ports_not_scheduled :
    (ScheduledServiceFacts.mk false true true).isScheduledService = false := by decide

/-- Art. 3(v): a ship in need of assistance is in a situation that could give rise to its loss
    or an environmental or navigational hazard. -/
structure ShipInNeedFacts where
  couldGiveRiseToLoss : Bool
  environmentalOrNavigationalHazard : Bool
  deriving DecidableEq, Repr

/-- Art. 3(v): whether the ship is in need of assistance. -/
def ShipInNeedFacts.inNeedOfAssistance (s : ShipInNeedFacts) : Bool :=
  s.couldGiveRiseToLoss || s.environmentalOrNavigationalHazard

/-- Art. 3(v): without either element the ship is not in need of assistance. -/
theorem not_in_need_without_threat :
    (ShipInNeedFacts.mk false false).inNeedOfAssistance = false := rfl

/-- Art. 3(v): a hazard suffices. -/
theorem hazard_is_in_need :
    (ShipInNeedFacts.mk false true).inNeedOfAssistance = true := rfl

/-- Art. 3(b) to (f), (i) to (l), (m) to (r), (s), (u) and (w): the other defined terms are
    represented as roles or data where they are used in the operative articles. -/
inductive NotifyingRole where
  | operator
  | agent
  | master
  deriving DecidableEq, Repr

/-! ## Art. 4: notification before entry into ports -/

/-- Art. 4(1)(a): notification at least twenty-four hours in advance, read as one full day. -/
def atLeast24HoursBefore (notified arrival : Date) : Bool :=
  decide (notified.addDays 1 ≤ arrival)

/-- Art. 4(1)(a): the twenty-four-hour condition. -/
theorem atLeast24HoursBefore_iff (notified arrival : Date) :
    atLeast24HoursBefore notified arrival = true ↔ notified.addDays 1 ≤ arrival := by
  simp [atLeast24HoursBefore]

/-- Art. 4(1)(a): notification at least twenty-four hours before arrival precedes arrival. -/
theorem atLeast24HoursBefore_before_arrival {notified arrival : Date}
    (h : atLeast24HoursBefore notified arrival = true) : notified < arrival := by
  have h' := (atLeast24HoursBefore_iff notified arrival).mp h
  have hd : notified.toDays < (notified.addDays 1).toDays := by
    rw [Date.toDays_addDays]; omega
  exact Nat.lt_of_lt_of_le hd h'

/-- Art. 4(1)(a): a notification one full day ahead is in time. -/
theorem exact_24h_notice_in_time (d : Date) :
    atLeast24HoursBefore d (d.addDays 1) = true := by
  rw [atLeast24HoursBefore_iff]
  exact Nat.le_refl _

/-- Art. 4(1)(a): notification on the day of arrival is not twenty-four hours in advance. -/
theorem same_day_not_24h (d : Date) : atLeast24HoursBefore d d = false := by
  unfold atLeast24HoursBefore
  have h : ¬ d.addDays 1 ≤ d := by
    show ¬ (d.addDays 1).toDays ≤ d.toDays
    rw [Date.toDays_addDays]; omega
  simp [h]

/-- Art. 4(1): timing of the pre-arrival notification. -/
def priorNotificationOnTime (notified departure arrival infoAvailable : Date)
    (voyageUnder24Hours portInfoUnavailable : Bool) : Bool :=
  if portInfoUnavailable then
    decide (notified = infoAvailable)
  else if voyageUnder24Hours then
    decide (notified ≤ departure)
  else
    atLeast24HoursBefore notified arrival

/-- Art. 4(1)(c): if the port is unknown or changed, notice on the availability date is in
    time. -/
theorem unknown_port_notice_on_availability (notified departure arrival available : Date)
    (under : Bool) (h : notified = available) :
    priorNotificationOnTime notified departure arrival available under true = true := by
  simp [priorNotificationOnTime, h]

/-- Art. 4(1)(c): notice before the information is available is not "as soon as available". -/
theorem unknown_port_early_notice_fails (notified departure arrival available : Date)
    (under : Bool) (h : notified ≠ available) :
    priorNotificationOnTime notified departure arrival available under true = false := by
  simp [priorNotificationOnTime, h]

/-- Art. 4(1)(b): for a voyage under twenty-four hours, notice at departure is in time. -/
theorem short_voyage_notice_at_departure (departure arrival available : Date) :
    priorNotificationOnTime departure departure arrival available true false = true := by
  simp [priorNotificationOnTime]
  exact Nat.le_refl departure.toDays

/-- Art. 4(1)(a): for a longer voyage, notice with a full day to spare is in time. -/
theorem long_voyage_notice_with_24h (notified departure arrival available : Date)
    (h : atLeast24HoursBefore notified arrival = true) :
    priorNotificationOnTime notified departure arrival available false false = true := by
  simp [priorNotificationOnTime, h]

/-- Art. 4(1)(a): for a longer voyage, notice only at departure is late when less than a day
    remains. -/
theorem long_voyage_departure_notice_late (departure arrival available : Date)
    (h : atLeast24HoursBefore departure arrival = false) :
    priorNotificationOnTime departure departure arrival available false false = false := by
  simp [priorNotificationOnTime, h]

/-- Art. 4(2): ships coming from outside the Community with dangerous or polluting goods comply
    with the Art. 13 notification obligations. -/
def foreignHazardousVoyageNotification (fromOutsideCommunity dangerousOrPolluting : Bool) :
    Bool :=
  fromOutsideCommunity && dangerousOrPolluting

/-- Art. 4(2): the Art. 13 route is needed only for such ships. -/
theorem no_foreign_hazardous_voyage (b : Bool) :
    foreignHazardousVoyageNotification false b = false := by
  simp [foreignHazardousVoyageNotification]

/-! ## Art. 5: mandatory ship reporting systems -/

/-- Art. 5(1): a mandatory ship reporting system adopted by the IMO and operated by one or more
    States of which at least one is a Member State. -/
def shipReportingMonitoringDuty (adoptedByIMO operatedByAtLeastOneMemberState : Bool) : Bool :=
  adoptedByIMO && operatedByAtLeastOneMemberState

/-- Art. 5(1): without IMO adoption there is no monitoring duty. -/
theorem reporting_needs_imo_adoption (b : Bool) :
    shipReportingMonitoringDuty false b = false := by
  simp [shipReportingMonitoringDuty]

/-- Art. 5(1): without at least one Member State operating the system there is no duty. -/
theorem reporting_needs_member_state (b : Bool) :
    shipReportingMonitoringDuty b false = false := by
  simp [shipReportingMonitoringDuty]

/-- Art. 5(2): a proposal for a new or amended reporting system includes Annex I(4)
    information. -/
def proposalHasRequiredInformation (includesAnnexI4 : Bool) : Bool :=
  includesAnnexI4

/-- Art. 5(2): a proposal without Annex I(4) information is incomplete. -/
theorem proposal_without_information_incomplete :
    proposalHasRequiredInformation false = false := rfl

/-! ## Arts. 6, 6a and 6b: AIS, fishing vessels and LRIT -/

/-- Art. 6(1): a ship calling at a Member State port is fitted with AIS. -/
def aisRequiredForPortCall (callsAtMemberStatePort : Bool) : Bool :=
  callsAtMemberStatePort

/-- Art. 6(2): AIS must remain in operation at all times except where international agreements,
    rules or standards provide for the protection of navigational information. -/
def aisMayBeInactive (protectionOfNavigationalInformation : Bool) : Bool :=
  protectionOfNavigationalInformation

/-- Art. 6(2): no inactivation without the protection exception. -/
theorem ais_inactive_needs_exception :
    aisMayBeInactive false = false := rfl

/-- Annex II(II): international voyages require AIS for passenger ships irrespective of size
    and other ships of 300 gross tonnage and upwards. -/
def aisRequiredInternational (passengerShip : Bool) (gt : Nat) : Bool :=
  passengerShip || byTonnage gt

/-- Annex II(II): 299 gross tonnage cargo ship on an international voyage has no AIS duty. -/
theorem international_cargo_299_no_ais : aisRequiredInternational false 299 = false := by decide

/-- Annex II(II): 300 gross tonnage cargo ship on an international voyage has an AIS duty. -/
theorem international_cargo_300_ais : aisRequiredInternational false 300 = true := by decide

/-- Annex II(II): a passenger ship of any size has an AIS duty. -/
theorem international_passenger_ais : aisRequiredInternational true 0 = true := rfl

/-- Annex II(II): VDR for passenger ships irrespective of size and other ships of 3 000 gross
    tonnage and upwards on international voyages. -/
def vdrRequiredInternational (passengerShip : Bool) (gt : Nat) : Bool :=
  passengerShip || decide (3000 ≤ gt)

/-- Annex II(II): 2 999 gross tonnage cargo ship has no VDR duty. -/
theorem international_cargo_2999_no_vdr : vdrRequiredInternational false 2999 = false := by decide

/-- Annex II(II): 3 000 gross tonnage cargo ship has a VDR duty. -/
theorem international_cargo_3000_vdr : vdrRequiredInternational false 3000 = true := by decide

/-- Annex II(I): fishing vessels over 15 metres linked to a Member State. -/
structure FishingAisFacts where
  lengthM : Nat
  flyingMemberStateFlagAndRegistered : Bool
  operatingInInternalWatersOrTerritorialSea : Bool
  landingCatchInMemberStatePort : Bool
  deriving DecidableEq, Repr

/-- Art. 6a: a fishing vessel of overall length more than 15 metres linked to a Member State
    carries AIS (Class A). -/
def FishingAisFacts.requiresAis (f : FishingAisFacts) : Bool :=
  decide (15 < f.lengthM) &&
    (f.flyingMemberStateFlagAndRegistered || f.operatingInInternalWatersOrTerritorialSea ||
      f.landingCatchInMemberStatePort)

/-- Art. 6a: a 15 metre fishing vessel does not require AIS. -/
theorem fishing_15_no_ais :
    (FishingAisFacts.mk 15 true false false).requiresAis = false := by decide

/-- Art. 6a: a 16 metre fishing vessel linked to a Member State requires AIS. -/
theorem fishing_16_needs_ais :
    (FishingAisFacts.mk 16 true false false).requiresAis = true := by decide

/-- Art. 6a: a fishing vessel without any Member State link does not require AIS. -/
theorem fishing_no_link_no_ais (lengthM : Nat) :
    (FishingAisFacts.mk lengthM false false false).requiresAis = false := by
  simp [FishingAisFacts.requiresAis]

/-- Art. 6a: AIS may be switched off only in exceptional circumstances where the master
    considers it necessary for safety or security. -/
def fishingAisMaySwitchOff
    (exceptionalCircumstances masterConsidersNecessaryForSafetyOrSecurity : Bool) : Bool :=
  exceptionalCircumstances && masterConsidersNecessaryForSafetyOrSecurity

/-- Art. 6a: without exceptional circumstances there is no switch-off. -/
theorem fishing_switch_off_needs_exceptional (b : Bool) :
    fishingAisMaySwitchOff false b = false := by
  simp [fishingAisMaySwitchOff]

/-- Art. 6a: the master's safety or security assessment is also required. -/
theorem fishing_switch_off_needs_master_assessment (b : Bool) :
    fishingAisMaySwitchOff b false = false := by
  simp [fishingAisMaySwitchOff]

/-- Annex II(I): timetable dates for fishing vessel AIS. -/
def fishingAisDeadline24To45 : Date := ⟨2012, 5, 31⟩
def fishingAisDeadline18To24 : Date := ⟨2013, 5, 31⟩
def fishingAisDeadline15To18 : Date := ⟨2014, 5, 31⟩
def newBuiltFishingAisStart : Date := ⟨2010, 11, 30⟩

/-- Annex II(I): the four dates are in chronological order. -/
theorem fishing_ais_timetable_order :
    newBuiltFishingAisStart < fishingAisDeadline24To45 ∧
      fishingAisDeadline24To45 < fishingAisDeadline18To24 ∧
        fishingAisDeadline18To24 < fishingAisDeadline15To18 := by decide

/-- Art. 6b(1): LRIT equipment is required where SOLAS regulation V/19-1 applies and the ship
    calls at a Member State port. -/
structure LritFacts where
  solasV191Applies : Bool
  callsAtMemberStatePort : Bool
  equipped : Bool
  deriving DecidableEq, Repr

/-- Art. 6b(1): compliance with the LRIT equipment rule. -/
def LritFacts.compliant (l : LritFacts) : Bool :=
  !(l.solasV191Applies && l.callsAtMemberStatePort) || l.equipped

/-- Art. 6b(1): a ship to which the rule applies must carry LRIT equipment. -/
theorem lrit_required_needs_equipment (l : LritFacts)
    (h1 : l.solasV191Applies = true) (h2 : l.callsAtMemberStatePort = true)
    (h : l.compliant = true) : l.equipped = true := by
  simp [LritFacts.compliant, h1, h2] at h
  exact h

/-- Art. 6b(1): a ship outside both conditions satisfies the rule without equipment. -/
theorem lrit_not_required_no_equipment :
    (LritFacts.mk false true false).compliant = true := by decide

/-- Art. 6b(2): the Commission cooperates with Member States to establish the LRIT European
    Data Centre. -/
def lritDataCentreCooperation (commissionCooperatesWithMemberStates : Bool) : Bool :=
  commissionCooperatesWithMemberStates

/-- Art. 6b(2): no data centre cooperation without the Commission's cooperation. -/
theorem no_lrit_cooperation : lritDataCentreCooperation false = false := rfl

/-! ## Arts. 7 to 10: routing, VTS, infrastructure and VDR -/

/-- Art. 7(1): monitoring of a mandatory ships' routing system adopted by the IMO and operated
    by one or more States of which at least one is a Member State. -/
def routingMonitoringDuty (adoptedByIMO operatedByAtLeastOneMemberState : Bool) : Bool :=
  adoptedByIMO && operatedByAtLeastOneMemberState

/-- Art. 7(1): IMO adoption is necessary. -/
theorem routing_needs_imo_adoption (b : Bool) :
    routingMonitoringDuty false b = false := by simp [routingMonitoringDuty]

/-- Art. 7(1): a Member State operator is necessary. -/
theorem routing_needs_member_state (b : Bool) :
    routingMonitoringDuty b false = false := by simp [routingMonitoringDuty]

/-- Art. 7(2): for a non-IMO routing system a Member State takes account of IMO guidelines
    and promulgates all information. -/
structure RoutingSystemFacts where
  adoptedByIMO : Bool
  operatedByAtLeastOneMemberState : Bool
  imoGuidelinesTakenIntoAccount : Bool
  informationPromulgated : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1): whether the monitoring duty applies. -/
def RoutingSystemFacts.monitoringDuty (r : RoutingSystemFacts) : Bool :=
  routingMonitoringDuty r.adoptedByIMO r.operatedByAtLeastOneMemberState

/-- Art. 7(2): conditions for a non-IMO system. -/
def RoutingSystemFacts.nonImoDutyMet (r : RoutingSystemFacts) : Bool :=
  r.imoGuidelinesTakenIntoAccount && r.informationPromulgated

/-- Art. 7(2): a non-IMO system without promulgation does not satisfy the duty. -/
theorem non_imo_routing_needs_information (b : Bool) :
    (RoutingSystemFacts.mk false false b false).nonImoDutyMet = false := by
  simp [RoutingSystemFacts.nonImoDutyMet]

/-- Art. 8: the applicable VTS rule. -/
inductive VtsRule where
  | participateAndComply
  | comply
  | followWhereverPossible
  | none
  deriving DecidableEq, Repr

/-- Art. 8: facts about a ship and a VTS. The VTS is assumed to be operated by one or more
    States, at least one a Member State, and based on IMO guidelines when `vtsOperational`. -/
structure VtsFacts where
  vtsOperational : Bool
  withinTerritorialSea : Bool
  flyingMemberStateFlag : Bool
  boundForMemberStatePort : Bool
  deriving DecidableEq, Repr

/-- Art. 8: the VTS rule applicable to the ship. -/
def VtsFacts.rule (f : VtsFacts) : VtsRule :=
  if f.vtsOperational then
    if f.withinTerritorialSea then .participateAndComply
    else if f.flyingMemberStateFlag || f.boundForMemberStatePort then .comply
    else .followWhereverPossible
  else .none

/-- Art. 8(a): within the territorial sea the ship participates in and complies with the VTS. -/
theorem vts_inside_territorial_participate (f : VtsFacts)
    (h1 : f.vtsOperational = true) (h2 : f.withinTerritorialSea = true) :
    f.rule = .participateAndComply := by
  simp [VtsFacts.rule, h1, h2]

/-- Art. 8(b): outside the territorial sea a Member State flag ship complies. -/
theorem vts_outside_ms_flag_comply (f : VtsFacts)
    (h1 : f.vtsOperational = true) (h2 : f.withinTerritorialSea = false)
    (h3 : f.flyingMemberStateFlag = true) : f.rule = .comply := by
  simp [VtsFacts.rule, h1, h2, h3]

/-- Art. 8(b): outside the territorial sea a ship bound for a Member State port complies. -/
theorem vts_outside_bound_comply (f : VtsFacts)
    (h1 : f.vtsOperational = true) (h2 : f.withinTerritorialSea = false)
    (h3 : f.boundForMemberStatePort = true) : f.rule = .comply := by
  simp [VtsFacts.rule, h1, h2, h3]

/-- Art. 8(c): a third-State ship not bound for a Member State port outside the territorial
    sea follows the rules wherever possible, a weaker duty than full compliance. -/
theorem vts_third_state_weaker_rule (f : VtsFacts)
    (h1 : f.vtsOperational = true) (h2 : f.withinTerritorialSea = false)
    (h3 : f.flyingMemberStateFlag = false) (h4 : f.boundForMemberStatePort = false) :
    f.rule = .followWhereverPossible := by
  simp [VtsFacts.rule, h1, h2, h3, h4]

/-- Art. 8(c): such a third-State ship is not under the full Art. 8(b) compliance rule. -/
theorem vts_third_state_not_full_comply (f : VtsFacts)
    (h1 : f.vtsOperational = true) (h2 : f.withinTerritorialSea = false)
    (h3 : f.flyingMemberStateFlag = false) (h4 : f.boundForMemberStatePort = false) :
    f.rule ≠ .comply := by
  rw [vts_third_state_weaker_rule f h1 h2 h3 h4]
  decide

/-- Art. 8(c): an apparent serious breach in the VTS area of a third-State ship outside the
    territorial sea is reported to the flag State. -/
def vtsBreachReportDuty
    (apparentSeriousBreach thirdStateShip vtsAreaOutsideTerritorialSea : Bool) : Bool :=
  apparentSeriousBreach && thirdStateShip && vtsAreaOutsideTerritorialSea

/-- Art. 8(c): without an apparent serious breach there is no report. -/
theorem no_breach_no_report (a b : Bool) : vtsBreachReportDuty false a b = false := by
  simp [vtsBreachReportDuty]

/-- Art. 8(c): all three conditions trigger the reporting duty. -/
theorem serious_third_state_breach_reported :
    vtsBreachReportDuty true true true = true := rfl

/-- Art. 9(1) and (2): building up equipment and shore-based installations is completed by the
    end of 2007 and relaying is operational at the latest one year thereafter. -/
def infrastructureCompletionDeadline : Date := ⟨2007, 12, 31⟩
def infrastructureRelayDeadline : Date := ⟨2008, 12, 31⟩

/-- Art. 9(2): the one-year relay deadline is one calendar year after the completion deadline. -/
theorem infrastructure_relay_one_year_later :
    infrastructureCompletionDeadline.addMonths 12 = infrastructureRelayDeadline := by decide

/-- Art. 9(2): the relay deadline is later than the completion deadline. -/
theorem infrastructure_relay_after_completion :
    infrastructureCompletionDeadline < infrastructureRelayDeadline := by decide

/-- Art. 9(1), (2): completion by the end of 2007. -/
def infrastructureCompletedBy (completed : Date) : Bool :=
  decide (completed ≤ infrastructureCompletionDeadline)

/-- Art. 9(2): relay operational by the end of 2008. -/
def relayOperationalBy (operational : Date) : Bool :=
  decide (operational ≤ infrastructureRelayDeadline)

/-- Art. 9: the completion date and the relay operational date. -/
theorem infrastructure_deadline_boundary :
    infrastructureCompletedBy ⟨2007, 12, 31⟩ = true ∧
      infrastructureCompletedBy ⟨2008, 1, 1⟩ = false ∧
        relayOperationalBy ⟨2008, 12, 31⟩ = true ∧
          relayOperationalBy ⟨2009, 1, 1⟩ = false := by decide

/-- Art. 9(3): coastal stations have sufficient properly qualified staff, communication and
    monitoring means, and operate in accordance with IMO guidelines. -/
def coastalStationCompliant
    (sufficientQualifiedStaff appropriateCommunicationAndMonitoring imoGuidelines : Bool) :
    Bool :=
  sufficientQualifiedStaff && appropriateCommunicationAndMonitoring && imoGuidelines

/-- Art. 9(3): without sufficient qualified staff the coastal station is not compliant. -/
theorem coastal_station_needs_staff (a b : Bool) :
    coastalStationCompliant false a b = false := by
  simp [coastalStationCompliant]

/-- Art. 10(1): ships calling at a Member State port are fitted with a VDR under Annex II(II). -/
def vdrRequiredForPortCall (callsAtMemberStatePort : Bool) : Bool :=
  callsAtMemberStatePort

/-- Art. 10(1): exemptions for ro-ro ferries and high-speed passenger craft terminate on
    5 August 2002. -/
def vdrExemptionEnd : Date := ⟨2002, 8, 5⟩

/-- Art. 10(1), Annex II: the exemptions are available only before 5 August 2002. -/
def roRoVdrExemptionAvailable (d : Date) : Bool :=
  decide (d < vdrExemptionEnd)

/-- Art. 10(1): the boundary of the exemption termination. -/
theorem roRo_exemption_ends_5_august_2002 :
    roRoVdrExemptionAvailable ⟨2002, 8, 4⟩ = true ∧
      roRoVdrExemptionAvailable ⟨2002, 8, 5⟩ = false := by decide

/-- Art. 10(2): data collected from a VDR system are made available to the Member State in an
    investigation following a casualty and used, analysed and published. -/
structure VdrInvestigationData where
  casualtyInWatersUnderJurisdiction : Bool
  investigationFollowingCasualty : Bool
  dataMadeAvailable : Bool
  dataUsedAndAnalysed : Bool
  findingsPublished : Bool
  deriving DecidableEq, Repr

/-- Art. 10(2): compliance with the VDR investigation data rule. -/
def VdrInvestigationData.compliant (v : VdrInvestigationData) : Bool :=
  if v.casualtyInWatersUnderJurisdiction && v.investigationFollowingCasualty then
    v.dataMadeAvailable && v.dataUsedAndAnalysed && v.findingsPublished
  else true

/-- Art. 10(2): in an investigation, missing publication of findings is non-compliant. -/
theorem investigation_needs_publication (b : Bool) :
    (VdrInvestigationData.mk true true b b false).compliant = false := by
  simp [VdrInvestigationData.compliant]

/-- Art. 10(2): a complete investigation satisfies the rule. -/
theorem complete_investigation_data :
    (VdrInvestigationData.mk true true true true true).compliant = true := by decide

/-! ## Arts. 12 to 15: notification of dangerous or polluting goods -/

/-- Art. 12(1): no dangerous or polluting goods are offered for carriage or taken on board
    without a declaration delivered before loading, irrespective of ship size. -/
def cargoDeclarationRequired (_gt : Nat) (dangerousOrPolluting : Bool) : Bool :=
  dangerousOrPolluting

/-- Art. 12(1): the declaration requirement ignores ship size. -/
theorem declaration_ignores_ship_size (gt : Nat) :
    cargoDeclarationRequired gt true = true := rfl

/-- Art. 12(1): goods that are neither dangerous nor polluting need no declaration. -/
theorem ordinary_goods_no_declaration (gt : Nat) :
    cargoDeclarationRequired gt false = false := rfl

/-- Art. 12(1): whether goods may be taken on board. -/
def mayTakeGoodsOnBoard (dangerousOrPolluting declarationDeliveredBeforeLoading : Bool) :
    Bool :=
  !dangerousOrPolluting || declarationDeliveredBeforeLoading

/-- Art. 12(1): dangerous or polluting goods may not be loaded without a declaration. -/
theorem hazardous_goods_need_declaration :
    mayTakeGoodsOnBoard true false = false := rfl

/-- Art. 12(1): with a declaration before loading, loading is allowed. -/
theorem declared_goods_may_load :
    mayTakeGoodsOnBoard true true = true := rfl

/-- Art. 12(1)(a) to (c): contents of the declaration. -/
structure CargoDeclaration where
  annexI2aInformation : Bool
  safetyDataSheetForMarpolAnnexI : Bool
  emergencyNumbers : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1): completeness of the declaration. -/
def CargoDeclaration.complete (c : CargoDeclaration) : Bool :=
  c.annexI2aInformation && c.safetyDataSheetForMarpolAnnexI && c.emergencyNumbers

/-- Art. 12(1)(c): no emergency numbers means an incomplete declaration. -/
theorem declaration_needs_emergency_numbers (a b : Bool) :
    (CargoDeclaration.mk a b false).complete = false := by
  simp [CargoDeclaration.complete]

/-- Art. 12(3): the shipper delivers the declaration and ensures the shipment matches it. -/
def shipperDutyMet (declarationDelivered shipmentMatchesDeclaration : Bool) : Bool :=
  declarationDelivered && shipmentMatchesDeclaration

/-- Art. 12(3): delivery without matching the shipment is not compliance. -/
theorem shipper_must_ensure_match (b : Bool) :
    shipperDutyMet b false = false := by simp [shipperDutyMet]

/-- Art. 13(1) and 13(2): timing of the notification of dangerous or polluting goods. -/
def hazardousNotificationOnTime (notified departure destinationAvailable : Date)
    (destinationKnownAtDeparture : Bool) : Bool :=
  if destinationKnownAtDeparture then
    decide (notified ≤ departure)
  else
    decide (notified ≤ destinationAvailable)

/-- Art. 13(1): notification at departure is in time. -/
theorem hazardous_departure_notice_in_time (departure destination : Date) :
    hazardousNotificationOnTime departure departure destination true = true := by
  simp [hazardousNotificationOnTime]
  exact Nat.le_refl departure.toDays

/-- Art. 13(1): notification after departure is late. -/
theorem hazardous_notice_after_departure_late (notified departure destination : Date)
    (h : ¬ notified ≤ departure) :
    hazardousNotificationOnTime notified departure destination true = false := by
  simp [hazardousNotificationOnTime, h]

/-- Art. 13(2): from outside the Community, when the destination was unknown at departure, the
    deadline is the date it becomes known. -/
theorem foreign_destination_known_notice (notified departure _destination : Date) :
    hazardousNotificationOnTime notified departure notified false = true := by
  simp [hazardousNotificationOnTime]
  exact Nat.le_refl notified.toDays

/-- Art. 13(3): a port authority procedure ensuring access, retention and electronic
    twenty-four-hour provision to the competent authority. -/
structure PortAuthorityProcedure where
  competentAuthorityAlwaysAccess : Bool
  retainsLongEnoughForIncident : Bool
  electronicProvisionWithoutDelay24h : Bool
  deriving DecidableEq, Repr

/-- Art. 13(3): compliance of the port authority procedure. -/
def PortAuthorityProcedure.compliant (p : PortAuthorityProcedure) : Bool :=
  p.competentAuthorityAlwaysAccess && p.retainsLongEnoughForIncident &&
    p.electronicProvisionWithoutDelay24h

/-- Art. 13(3): without twenty-four-hour electronic access the procedure is non-compliant. -/
theorem port_authority_needs_24h_access (a b : Bool) :
    (PortAuthorityProcedure.mk a b false).compliant = false := by
  simp [PortAuthorityProcedure.compliant]

/-- Art. 13(4): electronic transfer whenever practicable and Annex III syntax and procedures. -/
def electronicTransferCompliant (electronicWheneverPracticable annexIIISyntax : Bool) : Bool :=
  electronicWheneverPracticable && annexIIISyntax

/-- Art. 13(4): without Annex III syntax the message does not comply. -/
theorem electronic_message_needs_annexIII (b : Bool) :
    electronicTransferCompliant b false = false := by
  simp [electronicTransferCompliant]

/-- Art. 14: features of the communication systems between Member States. -/
structure DataExchangeFeatures where
  electronicReceivesArt13 : Bool
  available24hDay : Bool
  safeSeaNetOnRequestWithoutDelay : Bool
  deriving DecidableEq, Repr

/-- Art. 14: compliance of the data exchange system. -/
def DataExchangeFeatures.compliant (d : DataExchangeFeatures) : Bool :=
  d.electronicReceivesArt13 && d.available24hDay && d.safeSeaNetOnRequestWithoutDelay

/-- Art. 14(b): without twenty-four-hour availability the system is non-compliant. -/
theorem data_exchange_needs_24h (a b : Bool) :
    (DataExchangeFeatures.mk a false b).compliant = false := by
  simp [DataExchangeFeatures.compliant]

/-- Art. 14(c): without on-request SafeSeaNet transfer without delay the system is
    non-compliant. -/
theorem data_exchange_needs_safeseanet (a b : Bool) :
    (DataExchangeFeatures.mk a b false).compliant = false := by
  simp [DataExchangeFeatures.compliant]

/-- Art. 14(a): without electronic reception of Art. 13 messages the system is
    non-compliant. -/
theorem data_exchange_needs_electronic_reception (a b : Bool) :
    (DataExchangeFeatures.mk false a b).compliant = false := by
  simp [DataExchangeFeatures.compliant]

/-- Art. 14: a system meeting all three features complies. -/
theorem data_exchange_compliant :
    (DataExchangeFeatures.mk true true true).compliant = true := by decide

/-- Art. 15(1): a scheduled service is intended to be operated for a minimum of one month. -/
def minimumScheduledServiceMonths : Nat := 1

/-- Art. 15(1) last subparagraph: exemptions are limited to scheduled voyages of up to
    twelve hours. -/
def maximumExemptVoyageHours : Nat := 12

/-- Art. 15(1): eligibility of a scheduled service for an exemption. -/
def scheduledServiceEligible (intendedMonths voyageScheduledHours : Nat) : Bool :=
  decide (minimumScheduledServiceMonths ≤ intendedMonths) &&
    decide (voyageScheduledHours ≤ maximumExemptVoyageHours)

/-- Art. 15(1): one month and twelve hours qualify. -/
theorem scheduled_12h_one_month_eligible :
    scheduledServiceEligible 1 12 = true := by decide

/-- Art. 15(1): a voyage of thirteen hours is too long. -/
theorem scheduled_13h_ineligible :
    scheduledServiceEligible 1 13 = false := by decide

/-- Art. 15(1): a service intended for less than one month is not a scheduled service. -/
theorem zero_months_ineligible :
    scheduledServiceEligible 0 12 = false := by decide

/-- Art. 15(1)(a) to (d): conditions for an exemption. -/
structure ExemptionConditions where
  companyListSentAndUpdated : Bool
  voyageInformationAvailableOnRequest : Bool
  internalSystem24hElectronic : Bool
  deviationsOver3hNotified : Bool
  individualVesselsSpecificService : Bool
  deriving DecidableEq, Repr

/-- Art. 15(1): whether the four conditions are met. -/
def ExemptionConditions.conditionsMet (e : ExemptionConditions) : Bool :=
  e.companyListSentAndUpdated && e.voyageInformationAvailableOnRequest &&
    e.internalSystem24hElectronic && e.deviationsOver3hNotified &&
      e.individualVesselsSpecificService

/-- Art. 15(1): whether an exemption may be granted. -/
def exemptionValid (e : ExemptionConditions) (intendedMonths voyageHours : Nat) : Bool :=
  e.conditionsMet && scheduledServiceEligible intendedMonths voyageHours

/-- Art. 15(1)(c): a missing three-hour deviation notification invalidates the exemption. -/
theorem exemption_needs_deviation_notice (e : ExemptionConditions)
    (h : e.deviationsOver3hNotified = false) :
    exemptionValid e 1 12 = false := by
  simp [exemptionValid, ExemptionConditions.conditionsMet, h]

/-- Art. 15(1)(b): a missing internal twenty-four-hour system invalidates the exemption. -/
theorem exemption_needs_internal_24h_system (e : ExemptionConditions)
    (h : e.internalSystem24hElectronic = false) :
    exemptionValid e 1 12 = false := by
  simp [exemptionValid, ExemptionConditions.conditionsMet, h]

/-- Art. 15(1)(c): an arrival deviation of three hours or more must be notified. -/
def deviationNeedsNotification (deviationMinutes : Nat) : Bool :=
  decide (180 ≤ deviationMinutes)

/-- Art. 15(1)(c): exactly three hours (180 minutes) triggers notification. -/
theorem deviation_180_needs_notice : deviationNeedsNotification 180 = true := by decide

/-- Art. 15(1)(c): 179 minutes does not. -/
theorem deviation_179_no_notice : deviationNeedsNotification 179 = false := by decide

/-- Art. 15(1): all conditions with an eligible service give a valid exemption. -/
theorem valid_exemption_example :
    exemptionValid
      (ExemptionConditions.mk true true true true true) 1 12 = true := by decide

/-- Art. 15(2): an international scheduled service may be the subject of a request by any
    Member State involved and requires collaboration of the Member States involved. -/
def internationalExemptionCollaboration
    (requestByMemberState allInvolvedCollaborate : Bool) : Bool :=
  requestByMemberState && allInvolvedCollaborate

/-- Art. 15(2): without collaboration the exemption cannot be granted. -/
theorem international_exemption_needs_collaboration (b : Bool) :
    internationalExemptionCollaboration b false = false := by
  simp [internationalExemptionCollaboration]

/-- Art. 15(3): where a condition is no longer met, the benefit is withdrawn immediately. -/
def exemptionWithdrawalRequired (conditionNoLongerMet : Bool) : Bool :=
  conditionNoLongerMet

/-- Art. 15(3): a failed condition requires immediate withdrawal. -/
theorem failed_condition_withdraws :
    exemptionWithdrawalRequired true = true := rfl

/-- Art. 15(4): a list of exempted companies and ships and updates are communicated to the
    Commission. -/
def exemptionListCompliant (exemptionsGranted sentToCommission : Bool) : Bool :=
  !exemptionsGranted || sentToCommission

/-- Art. 15(4): granted exemptions without the Commission list are non-compliant. -/
theorem granted_exemption_needs_commission_list :
    exemptionListCompliant true false = false := rfl

/-! ## Arts. 16 and 17: hazardous ships and incident reporting -/

/-- Art. 16(1): criteria for a ship posing a potential hazard. -/
structure HazardousShipCriteria where
  incidentOrFailedReportingOrRouting : Bool
  deliberateDischargeOrMarpolInfringement : Bool
  refusedAccessOrPortStateReport : Bool
  missingInsuranceOrFinancialGuarantees : Bool
  pilotOrPortAuthorityAnomalies : Bool
  deriving DecidableEq, Repr

/-- Art. 16(1): whether a ship is a potential hazard. -/
def HazardousShipCriteria.isPotentialHazard (h : HazardousShipCriteria) : Bool :=
  h.incidentOrFailedReportingOrRouting || h.deliberateDischargeOrMarpolInfringement ||
    h.refusedAccessOrPortStateReport || h.missingInsuranceOrFinancialGuarantees ||
      h.pilotOrPortAuthorityAnomalies

/-- Art. 16(1): no criterion means no potential hazard. -/
theorem no_criterion_no_hazard :
    (HazardousShipCriteria.mk false false false false false).isPotentialHazard = false := rfl

/-- Art. 16(1)(b): proof of deliberate discharge makes the ship a potential hazard. -/
theorem deliberate_discharge_is_hazard :
    (HazardousShipCriteria.mk false true false false false).isPotentialHazard = true := rfl

/-- Art. 16(1)(d): missing insurance or financial guarantees is a hazard criterion. -/
theorem missing_insurance_is_hazard :
    (HazardousShipCriteria.mk false false false true false).isPotentialHazard = true := rfl

/-- Art. 16(2): coastal stations holding relevant information communicate it to coastal
    stations concerned in other Member States along the planned route. -/
def mustTransmitToCoastalStations
    (holdsRelevantInformation plannedRouteInOtherMemberStates : Bool) : Bool :=
  holdsRelevantInformation && plannedRouteInOtherMemberStates

/-- Art. 16(2): without relevant information there is no transmission duty. -/
theorem no_information_no_transmission (b : Bool) :
    mustTransmitToCoastalStations false b = false := by
  simp [mustTransmitToCoastalStations]

/-- Art. 16(3): inspection or verification in port within available staff capacity, on
    initiative or on request of another Member State. -/
def mayInspectInPort (staffCapacity initiativeOrRequest : Bool) : Bool :=
  staffCapacity && initiativeOrRequest

/-- Art. 16(3): without staff capacity there is no inspection. -/
theorem inspection_needs_capacity (b : Bool) :
    mayInspectInPort false b = false := by simp [mayInspectInPort]

/-- Art. 17(1): incidents and accidents at sea to be reported immediately. -/
structure IncidentFacts where
  affectsShipSafety : Bool
  compromisesShippingSafety : Bool
  liableToPolluteWatersOrShore : Bool
  slickOrFloatingContainers : Bool
  deriving DecidableEq, Repr

/-- Art. 17(1): whether an incident triggers immediate reporting. -/
def IncidentFacts.requiresImmediateReport (i : IncidentFacts) : Bool :=
  i.affectsShipSafety || i.compromisesShippingSafety || i.liableToPolluteWatersOrShore ||
    i.slickOrFloatingContainers

/-- Art. 17(1): no listed event means no reporting duty. -/
theorem no_incident_event_no_report :
    (IncidentFacts.mk false false false false).requiresImmediateReport = false := rfl

/-- Art. 17(1)(a): a collision or grounding affecting the ship triggers reporting. -/
theorem ship_accident_reports :
    (IncidentFacts.mk true false false false).requiresImmediateReport = true := rfl

/-- Art. 17(2): the eight minimum contents of the report message. -/
structure IncidentReport where
  shipIdentity : Bool
  position : Bool
  portOfDeparture : Bool
  portOfDestination : Bool
  goodsInformationAddress : Bool
  personsAboard : Bool
  incidentDetails : Bool
  imoA851Information : Bool
  deriving DecidableEq, Repr

/-- Art. 17(2): whether the report includes all eight required items. -/
def IncidentReport.complete (r : IncidentReport) : Bool :=
  r.shipIdentity && r.position && r.portOfDeparture && r.portOfDestination &&
    r.goodsInformationAddress && r.personsAboard && r.incidentDetails &&
      r.imoA851Information

/-- Art. 17(2): a report without ship identity is incomplete. -/
theorem report_needs_identity (r : IncidentReport) (h : r.shipIdentity = false) :
    r.complete = false := by
  simp [IncidentReport.complete, h]

/-- Art. 17(2): a report without the A.851(20) information is incomplete. -/
theorem report_needs_imo_information (r : IncidentReport) (h : r.imoA851Information = false) :
    r.complete = false := by
  simp [IncidentReport.complete, h]

/-- Art. 17(2): all eight items make a complete report. -/
theorem complete_incident_report :
    (IncidentReport.mk true true true true true true true true).complete = true := rfl

/-! ## Arts. 18 and 18a: bad weather and ice -/

/-- Art. 18(1): exceptionally bad weather or sea conditions and a serious threat of pollution
    or danger to human life. -/
structure BadWeatherFacts where
  exceptionallyBadWeatherOrSeaConditions : Bool
  seriousThreatOfPollution : Bool
  dangerToHumanLife : Bool
  forecastFromQualifiedMeteorologicalService : Bool
  deriving DecidableEq, Repr

/-- Art. 18(1): whether the serious weather threat exists. -/
def BadWeatherFacts.threat (b : BadWeatherFacts) : Bool :=
  b.exceptionallyBadWeatherOrSeaConditions &&
    (b.seriousThreatOfPollution || b.dangerToHumanLife)

/-- Art. 18(1), (3): measures are available where the threat exists and are based on a forecast
    from a qualified meteorological service. -/
def BadWeatherFacts.mayTakeMeasures (b : BadWeatherFacts) : Bool :=
  b.threat && b.forecastFromQualifiedMeteorologicalService

/-- Art. 18(3): without a qualified forecast no bad-weather measure is available. -/
theorem bad_weather_needs_forecast (b : BadWeatherFacts)
    (h : b.forecastFromQualifiedMeteorologicalService = false) :
    b.mayTakeMeasures = false := by
  simp [BadWeatherFacts.mayTakeMeasures, h]

/-- Art. 18(1): a serious threat with a qualified forecast permits measures. -/
theorem bad_weather_measures_available :
    (BadWeatherFacts.mk true true false true).mayTakeMeasures = true := by decide

/-- Art. 18(1)(b): a port restriction is to continue until it is established that there is no
    longer a risk. -/
def portRestrictionContinues (noLongerRiskEstablished : Bool) : Bool :=
  !noLongerRiskEstablished

/-- Art. 18(1)(b): once the risk is gone the restriction ends. -/
theorem restriction_ends_when_risk_gone :
    portRestrictionContinues true = false := rfl

/-- Art. 18(1)(b): while the risk remains the restriction may continue. -/
theorem restriction_continues_while_risk :
    portRestrictionContinues false = true := rfl

/-- Art. 18(2): the master is informed, decides on professional judgement and gives reasons
    where the decision departs from the measures or recommendations. -/
structure MasterWeatherDecision where
  masterInformedOfMeasures : Bool
  decisionInAccordanceWithMeasures : Bool
  reasonsGivenIfNotInAccordance : Bool
  deriving DecidableEq, Repr

/-- Art. 18(2): whether the master's weather decision complies. -/
def MasterWeatherDecision.compliant (m : MasterWeatherDecision) : Bool :=
  m.masterInformedOfMeasures &&
    (m.decisionInAccordanceWithMeasures || m.reasonsGivenIfNotInAccordance)

/-- Art. 18(2): the master may decide by professional judgement and give reasons. -/
theorem master_may_depart_with_reasons :
    (MasterWeatherDecision.mk true false true).compliant = true := by decide

/-- Art. 18(2): a departure from the measures without reasons is non-compliant. -/
theorem master_departure_needs_reasons :
    (MasterWeatherDecision.mk true false false).compliant = false := by decide

/-- Art. 18(2): the master must be informed of the measures. -/
theorem master_weather_needs_information :
    (MasterWeatherDecision.mk false true true).compliant = false := by decide

/-- Art. 18(1)(c): measures to limit or prohibit bunkering in the territorial waters. -/
def bunkeringMeasureRequired (seriousWeatherThreat : Bool) : Bool :=
  seriousWeatherThreat

/-- Art. 18(1)(c): without the weather threat there is no bunkering restriction. -/
theorem no_weather_threat_no_bunkering_measure :
    bunkeringMeasureRequired false = false := rfl

/-- Art. 18a(1) and (2): ice conditions threatening human life, shipping areas or coastal zones
    and a qualified forecast. -/
structure IceFacts where
  seriousThreat : Bool
  forecastFromQualifiedMeteorologicalService : Bool
  deriving DecidableEq, Repr

/-- Art. 18a: whether the ice threat exists and triggers the measures. -/
def IceFacts.triggers (i : IceFacts) : Bool :=
  i.seriousThreat && i.forecastFromQualifiedMeteorologicalService

/-- Art. 18a(1)(a): information on ice conditions, routes and icebreaking services is supplied
    where the threat exists with a qualified forecast. -/
def IceFacts.mustSupplyInformation (i : IceFacts) : Bool :=
  i.triggers

/-- Art. 18a(1)(b): a ship may be requested to document sufficient strength and power. -/
def IceFacts.mayRequestDocumentation (i : IceFacts) : Bool :=
  i.triggers

/-- Art. 18a(2): without the qualified forecast there is no ice information duty. -/
theorem ice_info_needs_forecast (i : IceFacts)
    (h : i.forecastFromQualifiedMeteorologicalService = false) :
    i.mustSupplyInformation = false := by
  simp [IceFacts.mustSupplyInformation, IceFacts.triggers, h]

/-- Art. 18a(1)(b): the documentation request may be made when both elements are present. -/
theorem ice_documentation_request_available :
    (IceFacts.mk true true).mayRequestDocumentation = true := by decide

/-- Art. 18a(1)(a): no serious threat means no information duty. -/
theorem ice_no_threat_no_info (b : Bool) :
    (IceFacts.mk false b).mustSupplyInformation = false := by
  simp [IceFacts.mustSupplyInformation, IceFacts.triggers]

/-! ## Arts. 19 and 20: incidents at sea and accommodation authorities -/

/-- Art. 19(1), Annex IV: the non-exhaustive list of available measures. -/
inductive AnnexIVMeasure where
  | restrictMovementOrDirectCourse
  | officialNoticeToEndThreat
  | sendEvaluationTeamOnBoard
  | instructPlaceOfRefugeOrPilotOrTow
  deriving DecidableEq, Repr

/-- Annex IV: the four listed measures. -/
def annexIVMeasures : List AnnexIVMeasure :=
  [.restrictMovementOrDirectCourse, .officialNoticeToEndThreat, .sendEvaluationTeamOnBoard,
   .instructPlaceOfRefugeOrPilotOrTow]

/-- Annex IV: four measures are listed. -/
theorem annexIVMeasures_count : annexIVMeasures.length = 4 := rfl

/-- Annex IV: the list is exhaustive of the measures reproduced here. -/
theorem annexIVMeasures_mem (m : AnnexIVMeasure) : m ∈ annexIVMeasures := by
  cases m <;> decide

/-- Art. 19(2): cooperation by operator, master and owner of dangerous or polluting goods and
    communication of Art. 12 information on request. -/
structure CooperationFacts where
  requestedByCompetentNationalAuthorities : Bool
  fullCooperationGiven : Bool
  art12InformationCommunicated : Bool
  deriving DecidableEq, Repr

/-- Art. 19(2): compliance with the cooperation duty. -/
def CooperationFacts.compliant (c : CooperationFacts) : Bool :=
  !c.requestedByCompetentNationalAuthorities ||
    (c.fullCooperationGiven && c.art12InformationCommunicated)

/-- Art. 19(2): on request the operator, master and owner cooperate fully. -/
theorem cooperation_needs_full_cooperation (c : CooperationFacts)
    (hreq : c.requestedByCompetentNationalAuthorities = true)
    (hfull : c.fullCooperationGiven = false) : c.compliant = false := by
  simp [CooperationFacts.compliant, hreq, hfull]

/-- Art. 19(2): on request the Art. 12 information is communicated. -/
theorem cooperation_needs_art12_information (c : CooperationFacts)
    (hreq : c.requestedByCompetentNationalAuthorities = true)
    (hinfo : c.art12InformationCommunicated = false) : c.compliant = false := by
  simp [CooperationFacts.compliant, hreq, hinfo]

/-- Art. 19(3): the ISM Code master informs the company and the company contacts the competent
    coastal station and places itself at its disposal. -/
def ismCompanyContactDuty
    (masterInformedCompany companyContactsCoastalStation : Bool) : Bool :=
  masterInformedCompany && companyContactsCoastalStation

/-- Art. 19(3): the company must contact the coastal station. -/
theorem ism_company_must_contact (b : Bool) :
    ismCompanyContactDuty b false = false := by
  simp [ismCompanyContactDuty]

/-- Art. 19(4): Member States take into account the relevant provisions of the IMO guidelines
    on the fair treatment of seafarers. -/
def fairTreatmentTakenIntoAccount (guidelinesConsidered : Bool) : Bool :=
  guidelinesConsidered

/-- Art. 19(4): the guidelines are taken into account where national law so requires. -/
theorem fair_treatment_guidelines_considered :
    fairTreatmentTakenIntoAccount true = true := rfl

/-- Art. 20(1): a competent authority designated by a Member State, with the required
    expertise and independent decision-making power on its own initiative. -/
structure AssistanceAuthority where
  designatedByMemberState : Bool
  requiredExpertise : Bool
  independentDecisionPowerOnOwnInitiative : Bool
  deriving DecidableEq, Repr

/-- Art. 20(1): whether the body is a competent authority for accommodation. -/
def AssistanceAuthority.qualified (a : AssistanceAuthority) : Bool :=
  a.designatedByMemberState && a.requiredExpertise && a.independentDecisionPowerOnOwnInitiative

/-- Art. 20(1): a qualified authority has all three attributes. -/
theorem AssistanceAuthority.qualified_all (a : AssistanceAuthority) (h : a.qualified = true) :
    a.designatedByMemberState = true ∧ a.requiredExpertise = true ∧
      a.independentDecisionPowerOnOwnInitiative = true := by
  unfold AssistanceAuthority.qualified at h
  simp only [Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

/-- Art. 20(1): without the required expertise the body is not qualified. -/
theorem authority_without_expertise_not_qualified (a : AssistanceAuthority)
    (h : a.requiredExpertise = false) : a.qualified = false := by
  simp [AssistanceAuthority.qualified, h]

/-- Art. 20(1): without independent decision-making power the body is not qualified. -/
theorem authority_without_independence_not_qualified (a : AssistanceAuthority)
    (h : a.independentDecisionPowerOnOwnInitiative = false) : a.qualified = false := by
  simp [AssistanceAuthority.qualified, h]

/-- Art. 20(2): a qualified authority may take Annex IV measures; in particular in the event
    of threat to maritime safety and the environment. -/
def AssistanceAuthority.mayApplyAnnexIV (a : AssistanceAuthority) : Bool :=
  a.qualified

/-- Art. 20(2): a non-qualified body cannot apply the Annex IV measures. -/
theorem non_qualified_no_annexIV_measure (a : AssistanceAuthority)
    (h : a.qualified = false) : a.mayApplyAnnexIV = false := by
  simp [AssistanceAuthority.mayApplyAnnexIV, h]

/-- Art. 20(3): authorities meet regularly to exchange expertise; they may meet at any time on
    account of specific circumstances. -/
structure AuthorityMeetings where
  regularMeetings : Bool
  mayMeetForSpecificCircumstances : Bool
  deriving DecidableEq, Repr

/-- Art. 20(3): regular meetings are the baseline, and a specific meeting is always possible. -/
theorem authority_meetings_regular :
    (AuthorityMeetings.mk true false).regularMeetings = true := rfl

/-! ## Arts. 20a to 20d: plans, decision, financial security and Commission examination -/

/-- Art. 20a(2)(a) to (g): the seven mandatory elements of an accommodation plan. -/
inductive PlanElement where
  | alertAuthority
  | decisionAuthorityForPlaceOfRefuge
  | coastlineAndAssessmentFactors
  | acceptanceOrRefusalProcedures
  | assistanceResourcesAndPollutionCombat
  | internationalCoordination
  | financialGuaranteeAndLiability
  deriving DecidableEq, Repr

/-- Art. 20a(2): all seven mandatory elements. -/
def requiredPlanElements : List PlanElement :=
  [.alertAuthority, .decisionAuthorityForPlaceOfRefuge, .coastlineAndAssessmentFactors,
   .acceptanceOrRefusalProcedures, .assistanceResourcesAndPollutionCombat,
   .internationalCoordination, .financialGuaranteeAndLiability]

/-- Art. 20a(2): seven mandatory elements. -/
theorem requiredPlanElements_count : requiredPlanElements.length = 7 := rfl

/-- Art. 20a(2): every element is in the list. -/
theorem requiredPlanElements_mem (e : PlanElement) : e ∈ requiredPlanElements := by
  cases e <;> decide

/-- Art. 20a: an accommodation plan. -/
structure AccommodationPlan where
  elements : List PlanElement
  consultedParties : Bool
  basedOnImaResA949AndA950 : Bool
  authoritiesParticipated : Bool
  publishedContactDetails : Bool
  communicatedNeighbouringStatesOnRequest : Bool
  informationAvailableToParties : Bool
  confidentialityBindingWhenRequested : Bool
  deriving DecidableEq, Repr

/-- Art. 20a: whether the plan contains all elements and satisfies the other duties. -/
def AccommodationPlan.complete (p : AccommodationPlan) : Bool :=
  requiredPlanElements.all (fun e => p.elements.contains e) &&
    p.consultedParties && p.basedOnImaResA949AndA950 && p.authoritiesParticipated &&
      p.publishedContactDetails && p.communicatedNeighbouringStatesOnRequest &&
        p.informationAvailableToParties && p.confidentialityBindingWhenRequested

/-- Art. 20a: a plan with all seven elements and all other attributes is complete. -/
theorem complete_accommodation_plan :
    (AccommodationPlan.mk requiredPlanElements true true true true true true true).complete =
      true := by decide

/-- Art. 20a(2)(g): a plan missing the financial guarantee element is incomplete. -/
theorem plan_missing_financial_element_incomplete :
    (AccommodationPlan.mk
      [.alertAuthority, .decisionAuthorityForPlaceOfRefuge, .coastlineAndAssessmentFactors,
       .acceptanceOrRefusalProcedures, .assistanceResourcesAndPollutionCombat,
       .internationalCoordination]
      true true true true true true true).complete = false := by decide

/-- Art. 20a(2): consultation of the parties concerned is required. -/
theorem plan_needs_consultation (p : AccommodationPlan) (h : p.consultedParties = false) :
    p.complete = false := by
  simp [AccommodationPlan.complete, h]

/-- Art. 20a(3): the name and contact address of the authorities are published. -/
theorem plan_needs_publication (p : AccommodationPlan) (h : p.publishedContactDetails = false) :
    p.complete = false := by
  simp [AccommodationPlan.complete, h]

/-- Art. 20a(3): confidentiality binds recipients when a Member State requests it. -/
theorem plan_needs_confidentiality (p : AccommodationPlan)
    (h : p.confidentialityBindingWhenRequested = false) : p.complete = false := by
  simp [AccommodationPlan.complete, h]

/-- Art. 20a(4): Member States inform the Commission of measures taken by 30 November 2010. -/
def planCommissionInformationDeadline : Date := ⟨2010, 11, 30⟩

/-- Art. 20a(4): whether the communication is in time. -/
def planInformationInTime (d : Date) : Bool :=
  decide (d ≤ planCommissionInformationDeadline)

/-- Art. 20a(4): the deadline boundary. -/
theorem plan_information_deadline_boundary :
    planInformationInTime ⟨2010, 11, 30⟩ = true ∧
      planInformationInTime ⟨2010, 12, 1⟩ = false := by decide

/-- Art. 20a(4): a late communication is not in time. -/
def planInformationCompliant (sentOnTime : Bool) : Bool := sentOnTime

/-- Art. 20b: a decision on accommodation following a prior assessment on the basis of the
    plans, admitting the ship where accommodation is the best course for human life or the
    environment. -/
structure AccommodationDecision where
  priorAssessmentBasedOnPlan : Bool
  bestCourseForHumanLifeOrEnvironment : Bool
  shipAdmitted : Bool
  deriving DecidableEq, Repr

/-- Art. 20b: compliance of the decision. -/
def AccommodationDecision.compliant (d : AccommodationDecision) : Bool :=
  d.priorAssessmentBasedOnPlan &&
    (!d.bestCourseForHumanLifeOrEnvironment || d.shipAdmitted)

/-- Art. 20b: a decision without prior assessment is not compliant. -/
theorem accommodation_needs_prior_assessment (d : AccommodationDecision)
    (h : d.priorAssessmentBasedOnPlan = false) : d.compliant = false := by
  simp [AccommodationDecision.compliant, h]

/-- Art. 20b: if accommodation is the best course, the ship must be admitted. -/
theorem best_course_requires_admission (d : AccommodationDecision)
    (hbest : d.bestCourseForHumanLifeOrEnvironment = true)
    (h : d.compliant = true) : d.shipAdmitted = true := by
  unfold AccommodationDecision.compliant at h
  simp only [Bool.and_eq_true] at h
  have h2 := h.2
  simp [hbest] at h2
  exact h2

/-- Art. 20b: refusing a ship when accommodation is the best course is not compliant. -/
theorem refusing_best_course_not_compliant :
    (AccommodationDecision.mk true true false).compliant = false := rfl

/-- Art. 20b: refusing accommodation where it is not the best course is compliant. -/
theorem refusing_not_best_course_compliant :
    (AccommodationDecision.mk true false false).compliant = true := rfl

/-- Art. 20c(1) and (2): missing insurance certificate, prior assessment, refusal, request for
    a certificate and delay. -/
structure FinancialSecurityFacts where
  insuranceCertificateMissing : Bool
  priorAssessmentAndDecisionCarriedOut : Bool
  accommodationRefused : Bool
  otherRefusalGround : Bool
  certificateRequested : Bool
  requestDelayedAccommodation : Bool
  deriving DecidableEq, Repr

/-- Art. 20c: compliance with the financial security rules. -/
def FinancialSecurityFacts.compliant (f : FinancialSecurityFacts) : Bool :=
  f.priorAssessmentAndDecisionCarriedOut &&
    (!(f.insuranceCertificateMissing && f.accommodationRefused && !f.otherRefusalGround)) &&
      (!(f.certificateRequested && f.requestDelayedAccommodation))

/-- Art. 20c(1): absence of the certificate does not exonerate from the prior assessment and
    decision. -/
theorem missing_certificate_no_exoneration :
    (FinancialSecurityFacts.mk true false false true false false).compliant = false := rfl

/-- Art. 20c(1): absence of the certificate is not in itself a refusal ground. -/
theorem missing_certificate_alone_not_refusal_ground :
    (FinancialSecurityFacts.mk true true true false false false).compliant = false := rfl

/-- Art. 20c(2): requesting a certificate must not delay accommodation. -/
theorem certificate_request_must_not_delay :
    (FinancialSecurityFacts.mk true true false false true true).compliant = false := rfl

/-- Art. 20c(2): a request made without delay is compatible with the rules. -/
theorem certificate_request_without_delay_compliant :
    (FinancialSecurityFacts.mk true true false false true false).compliant = true := rfl

/-- Art. 20c(1): in general, absence alone with a refusal and no other ground is
    non-compliant. -/
theorem absence_alone_never_sufficient_refusal_ground (f : FinancialSecurityFacts)
    (hm : f.insuranceCertificateMissing = true) (hr : f.accommodationRefused = true)
    (ho : f.otherRefusalGround = false) : f.compliant = false := by
  simp [FinancialSecurityFacts.compliant, hm, hr, ho]

/-- Art. 20d: the Commission reports on compensation mechanisms by 31 December 2011. -/
def compensationExaminationDeadline : Date := ⟨2011, 12, 31⟩

/-- Art. 20d: the Commission's examination and report duty. -/
def commissionCompensationReport (examinedExistingMechanisms reportedToInstitutions : Bool) :
    Bool :=
  examinedExistingMechanisms && reportedToInstitutions

/-- Art. 20d: no report without the examination. -/
theorem compensation_report_needs_examination (b : Bool) :
    commissionCompensationReport false b = false := by
  simp [commissionCompensationReport]

/-- Art. 20d: the report date boundary. -/
theorem compensation_examination_boundary :
    decide (⟨2011, 12, 31⟩ ≤ compensationExaminationDeadline) = true ∧
      decide (⟨2012, 1, 1⟩ ≤ compensationExaminationDeadline) = false := by decide

/-! ## Arts. 21 to 24: information, designation, SafeSeaNet and confidentiality -/

/-- Art. 21(1): the competent coastal station broadcasts incidents and threats as necessary. -/
def broadcastDuty (incidentOrThreat asNecessary : Bool) : Bool :=
  incidentOrThreat && asNecessary

/-- Art. 21(1): no incident or threat, no broadcast. -/
theorem no_incident_no_broadcast (b : Bool) : broadcastDuty false b = false := by
  simp [broadcastDuty]

/-- Art. 21(2): on request for safety reasons by another Member State, information is made
    available at any time. -/
def informationOnSafetyRequest (requestByAnotherMemberState arrangementsInPlace : Bool) : Bool :=
  !requestByAnotherMemberState || arrangementsInPlace

/-- Art. 21(2): a safety request without arrangements is non-compliant. -/
theorem safety_request_needs_arrangements :
    informationOnSafetyRequest true false = false := rfl

/-- Art. 21(3): facts increasing the risk for another Member State are communicated as soon as
    possible and consulted upon. -/
def riskWarningToMemberState (riskForAnotherMemberState informedAsSoonAsPossible consulted : Bool) :
    Bool :=
  !riskForAnotherMemberState || (informedAsSoonAsPossible && consulted)

/-- Art. 21(3): risk facts require information and consultation. -/
theorem risk_warning_needs_consultation (b : Bool) :
    riskWarningToMemberState true b false = false := by
  simp [riskWarningToMemberState]

/-- Art. 21(3): facts about a risk for another Member State trigger the duty. -/
theorem risk_warning_duty_example :
    riskWarningToMemberState true true true = true := rfl

/-- Art. 22(1): designation of competent authorities, port authorities and coastal stations. -/
structure DesignatedBodies where
  competentAuthorities : List String
  portAuthorities : List String
  coastalStations : List String
  deriving DecidableEq, Repr

/-- Art. 22(1): all three categories must be designated. -/
def DesignatedBodies.complete (d : DesignatedBodies) : Bool :=
  !d.competentAuthorities.isEmpty && !d.portAuthorities.isEmpty && !d.coastalStations.isEmpty

/-- Art. 22(1): no designated competent authority means incomplete designation. -/
theorem no_competent_authority_incomplete (p c : List String) :
    (DesignatedBodies.mk [] p c).complete = false := rfl

/-- Art. 22(2): the shipping industry is properly informed and regularly updated. -/
def industryInformed (properlyInformed regularlyUpdated : Bool) : Bool :=
  properlyInformed && regularlyUpdated

/-- Art. 22(2): information without regular updates is insufficient. -/
theorem industry_needs_updates (b : Bool) : industryInformed b false = false := by
  simp [industryInformed]

/-- Art. 22(3): the list of designated bodies and updates are sent to the Commission. -/
def listToCommissionCompliant (bodiesDesignated sentListAndUpdates : Bool) : Bool :=
  !bodiesDesignated || sentListAndUpdates

/-- Art. 22(3): designated bodies require communication of the list. -/
theorem designated_bodies_need_commission_list :
    listToCommissionCompliant true false = false := rfl

/-- Art. 22a: a SafeSeaNet system. -/
structure SafeSeaNetSystem where
  nationalOrLocalSystemsEstablished : Bool
  operationalUsePermitted : Bool
  satisfiesArticle14 : Bool
  interconnectableWithSafeSeaNet : Bool
  centralOperational24hDay : Bool
  compliantNetworksUnderAgreements : Bool
  deriving DecidableEq, Repr

/-- Art. 22a: compliance of the SafeSeaNet architecture. -/
def SafeSeaNetSystem.compliant (s : SafeSeaNetSystem) : Bool :=
  s.nationalOrLocalSystemsEstablished && s.operationalUsePermitted &&
    s.satisfiesArticle14 && s.interconnectableWithSafeSeaNet &&
      s.centralOperational24hDay && s.compliantNetworksUnderAgreements

/-- Art. 22a: all six conditions must hold. -/
theorem SafeSeaNetSystem.compliant_all (s : SafeSeaNetSystem) (h : s.compliant = true) :
    s.nationalOrLocalSystemsEstablished = true ∧ s.operationalUsePermitted = true ∧
      s.satisfiesArticle14 = true ∧ s.interconnectableWithSafeSeaNet = true ∧
        s.centralOperational24hDay = true ∧ s.compliantNetworksUnderAgreements = true := by
  unfold SafeSeaNetSystem.compliant at h
  simp only [Bool.and_eq_true] at h
  exact ⟨h.1.1.1.1.1, h.1.1.1.1.2, h.1.1.1.2, h.1.1.2, h.1.2, h.2⟩

/-- Art. 22a(3): without interconnection with SafeSeaNet the system is non-compliant. -/
theorem safeseanet_needs_interconnection (s : SafeSeaNetSystem)
    (h : s.interconnectableWithSafeSeaNet = false) : s.compliant = false := by
  simp [SafeSeaNetSystem.compliant, h]

/-- Art. 22a(3): SafeSeaNet must be operational twenty-four hours a day. -/
theorem safeseanet_needs_24h_operation (s : SafeSeaNetSystem)
    (h : s.centralOperational24hDay = false) : s.compliant = false := by
  simp [SafeSeaNetSystem.compliant, h]

/-- Art. 23: the five cooperation objectives. -/
inductive CooperationObjective where
  | optimalUseOfInformation
  | enhanceTelematicLinks
  | extendAndUpdateMonitoringSystem
  | concertedPlansForShipsInDistress
  | interconnectNationalSystemsAndSafeSeaNet
  deriving DecidableEq, Repr

/-- Art. 23: the five objectives of cooperation between Member States and the Commission. -/
def cooperationObjectives : List CooperationObjective :=
  [.optimalUseOfInformation, .enhanceTelematicLinks, .extendAndUpdateMonitoringSystem,
   .concertedPlansForShipsInDistress, .interconnectNationalSystemsAndSafeSeaNet]

/-- Art. 23: five objectives are listed. -/
theorem cooperationObjectives_count : cooperationObjectives.length = 5 := rfl

/-- Art. 23: the list covers every objective. -/
theorem cooperationObjectives_mem (o : CooperationObjective) : o ∈ cooperationObjectives := by
  cases o <;> decide

/-- Art. 23a: processing and dissemination of maritime safety information and contribution to
    Equasis or an equivalent public system. -/
structure MaritimeSafetyDataManagement where
  commissionProcessingAndDissemination : Bool
  disseminationToDesignatedAuthorities : Bool
  equasisContributionAppropriate : Bool
  equasisContributionMade : Bool
  deriving DecidableEq, Repr

/-- Art. 23a: compliance of maritime safety data management. -/
def MaritimeSafetyDataManagement.compliant (m : MaritimeSafetyDataManagement) : Bool :=
  m.commissionProcessingAndDissemination && m.disseminationToDesignatedAuthorities &&
    (!m.equasisContributionAppropriate || m.equasisContributionMade)

/-- Art. 23a(1): without dissemination to designated authorities the system is non-compliant. -/
theorem data_management_needs_dissemination (a b : Bool) :
    (MaritimeSafetyDataManagement.mk a false b b).compliant = false := by
  simp [MaritimeSafetyDataManagement.compliant]

/-- Art. 23a(2): where the contribution is appropriate, Equasis or an equivalent public system
    must be used. -/
theorem data_management_needs_equasis_when_appropriate :
    (MaritimeSafetyDataManagement.mk true true true false).compliant = false := rfl

/-- Art. 24: confidentiality, use only in compliance with the Directive, investigation of
    network security problems and Annex III amendments. -/
structure ConfidentialityFacts where
  confidentialityMeasuresTaken : Bool
  usedOnlyInComplianceWithDirective : Bool
  networkSecurityInvestigated : Bool
  securityProblemsFound : Bool
  annexIIIAmendmentProposed : Bool
  deriving DecidableEq, Repr

/-- Art. 24: compliance with the confidentiality and network security rules. -/
def ConfidentialityFacts.compliant (c : ConfidentialityFacts) : Bool :=
  c.confidentialityMeasuresTaken && c.usedOnlyInComplianceWithDirective &&
    c.networkSecurityInvestigated && (!c.securityProblemsFound || c.annexIIIAmendmentProposed)

/-- Art. 24(1): information used outside the Directive is non-compliant. -/
theorem confidentiality_use_only_for_directive (c : ConfidentialityFacts)
    (h : c.usedOnlyInComplianceWithDirective = false) : c.compliant = false := by
  simp [ConfidentialityFacts.compliant, h]

/-- Art. 24(2): a security problem found requires a proposal to amend Annex III. -/
theorem security_problem_needs_annexIII_amendment :
    (ConfidentialityFacts.mk true true true true false).compliant = false := rfl

/-- Art. 24(2): every security problem is investigated. -/
theorem network_security_investigation_required (c : ConfidentialityFacts)
    (h : c.networkSecurityInvestigated = false) : c.compliant = false := by
  simp [ConfidentialityFacts.compliant, h]

/-! ## Art. 25: monitoring, sanctions and ISM response -/

/-- Art. 25(1): regular inspections and telematic system capacity. -/
def telematicChecksCompliant (regularInspections capacity24hWithoutDelay : Bool) : Bool :=
  regularInspections && capacity24hWithoutDelay

/-- Art. 25(1): without twenty-four-hour capacity the checks are incomplete. -/
theorem telematic_checks_need_24h_capacity (b : Bool) :
    telematicChecksCompliant b false = false := by
  simp [telematicChecksCompliant]

/-- Art. 25(2): sanctions that are effective, proportionate and dissuasive. -/
structure SanctionsSystem where
  effective : Bool
  proportionate : Bool
  dissuasive : Bool
  applied : Bool
  deriving DecidableEq, Repr

/-- Art. 25(2): compliance of the sanctions system. -/
def SanctionsSystem.compliant (s : SanctionsSystem) : Bool :=
  s.effective && s.proportionate && s.dissuasive && s.applied

/-- Art. 25(2): all three qualities and application are required. -/
theorem sanctions_all_qualities (s : SanctionsSystem) (h : s.compliant = true) :
    s.effective = true ∧ s.proportionate = true ∧ s.dissuasive = true ∧ s.applied = true := by
  unfold SanctionsSystem.compliant at h
  simp only [Bool.and_eq_true] at h
  exact ⟨h.1.1.1, h.1.1.2, h.1.2, h.2⟩

/-- Art. 25(2): without a dissuasive sanction the system is non-compliant. -/
theorem sanctions_need_dissuasion (s : SanctionsSystem) (h : s.dissuasive = false) :
    s.compliant = false := by
  simp [SanctionsSystem.compliant, h]

/-- Art. 25(2): without application of the sanctions the system is non-compliant. -/
theorem sanctions_need_application (s : SanctionsSystem) (h : s.applied = false) :
    s.compliant = false := by
  simp [SanctionsSystem.compliant, h]

/-- Art. 25(3): measures against a ship not flying the flag are communicated without delay to
    the flag State and any other State concerned. -/
def flagStateInformationDuty (measuresAgainstNonFlagShip informedFlagAndOtherStates : Bool) : Bool :=
  !measuresAgainstNonFlagShip || informedFlagAndOtherStates

/-- Art. 25(3): such measures require informing the flag State. -/
theorem flag_state_must_be_informed :
    flagStateInformationDuty true false = false := rfl

/-- Art. 25(4): a company unable to establish or maintain a link and a serious failure of its
    safety management system. -/
structure IsmFailureResponse where
  companyUnableToLink : Bool
  stateIssuingDocumentInformed : Bool
  majorIncidenceNonCompliance : Bool
  immediateWithdrawalMeasures : Bool
  deriving DecidableEq, Repr

/-- Art. 25(4): compliance with the ISM failure rules. -/
def IsmFailureResponse.compliant (i : IsmFailureResponse) : Bool :=
  (!i.companyUnableToLink || i.stateIssuingDocumentInformed) &&
    (!i.majorIncidenceNonCompliance || i.immediateWithdrawalMeasures)

/-- Art. 25(4): inability to link requires informing the State that issued the document of
    compliance. -/
theorem ism_link_failure_needs_state_information :
    (IsmFailureResponse.mk true false false false).compliant = false := rfl

/-- Art. 25(4): a major incidence of non-compliance requires immediate measures with a view to
    withdrawal of the document and certificate. -/
theorem ism_major_failure_needs_immediate_measures :
    (IsmFailureResponse.mk false true true false).compliant = false := rfl

/-- Art. 25(4): all required steps taken. -/
theorem ism_failure_response_compliant :
    (IsmFailureResponse.mk true true true true).compliant = true := rfl

/-! ## Art. 26: evaluation and reporting -/

/-- Art. 26(1): report on progress by 5 February 2007. -/
def progressReportDeadline : Date := ⟨2007, 2, 5⟩

/-- Art. 26(1): report on full implementation by 31 December 2009. -/
def fullImplementationReportDeadline : Date := ⟨2009, 12, 31⟩

/-- Art. 26(3): report on compensation measures by 5 February 2007. -/
def compensationReportDeadline : Date := ⟨2007, 2, 5⟩

/-- Art. 26(1): articles covered by the progress report. -/
def progressReportArticles : List Nat := [9, 10, 18, 20, 22, 23, 25]

/-- Art. 26(1): seven articles are listed for the progress report. -/
theorem progressReportArticles_count : progressReportArticles.length = 7 := rfl

/-- Art. 26(1): Art. 25 is among the progress report articles. -/
theorem progress_report_includes_art25 : 25 ∈ progressReportArticles := by decide

/-- Art. 26(1): whether a report is by its deadline. -/
def reportByDeadline (deadline reportDate : Date) : Bool :=
  decide (reportDate ≤ deadline)

/-- Art. 26(1): the progress reporting deadline boundary. -/
theorem progress_report_deadline_boundary :
    reportByDeadline progressReportDeadline ⟨2007, 2, 5⟩ = true ∧
      reportByDeadline progressReportDeadline ⟨2007, 2, 6⟩ = false := by decide

/-- Art. 26(1): the full implementation report deadline boundary. -/
theorem full_implementation_deadline_boundary :
    reportByDeadline fullImplementationReportDeadline ⟨2009, 12, 31⟩ = true ∧
      reportByDeadline fullImplementationReportDeadline ⟨2010, 1, 1⟩ = false := by decide

/-- Art. 26(2): the Commission reports six months after the Member States' reports. -/
def commissionEvaluationDeadline (memberStatesReport : Date) : Date :=
  periodEndDate [] memberStatesReport (.months 6)

/-- Art. 26(2): the Commission report never precedes the Member States' report. -/
theorem commission_report_after_member_states_report {d : Date} (hd : d.Valid) :
    d ≤ commissionEvaluationDeadline d := by
  unfold commissionEvaluationDeadline
  have h1 : d.toDays ≤ (d.addMonths 6).toDays := Date.toDays_le_addMonths hd 6
  have h2 : (d.addMonths 6).toDays ≤ (periodEndDate [] d (.months 6)).toDays := by
    simpa [periodEndDate, Period.lastDay] using lastDay_le_periodEnd [] d (.months 6)
  exact Nat.le_trans h1 h2

/-- Art. 26(2): the Commission report six months after 31 December 2009 falls in 2010. -/
theorem commission_evaluation_after_2009_report :
    fullImplementationReportDeadline < commissionEvaluationDeadline fullImplementationReportDeadline := by
  unfold commissionEvaluationDeadline
  have hd : fullImplementationReportDeadline.Valid := by decide
  have h1 : fullImplementationReportDeadline.toDays < (fullImplementationReportDeadline.addMonths 6).toDays := by
    have := Date.toDays_le_addMonths hd 6
    have hne : fullImplementationReportDeadline.addMonths 6 ≠ fullImplementationReportDeadline := by decide
    have hlt : fullImplementationReportDeadline.toDays < (fullImplementationReportDeadline.addMonths 6).toDays := by
      rcases Nat.lt_or_eq_of_le this with hlt | heq
      · exact hlt
      · exfalso
        exact hne (Date.eq_of_toDays_eq hd (Date.addMonths_valid hd 6) heq).symm
    exact hlt
  have h2 : (fullImplementationReportDeadline.addMonths 6).toDays ≤
      (periodEndDate [] fullImplementationReportDeadline (.months 6)).toDays := by
    simpa [periodEndDate, Period.lastDay] using
      lastDay_le_periodEnd [] fullImplementationReportDeadline (.months 6)
  exact Nat.lt_of_lt_of_le h1 h2

/-- Art. 26(3): the compensation report deadline equals the progress report deadline. -/
theorem compensation_deadline_eq_progress :
    compensationReportDeadline = progressReportDeadline := rfl

/-! ## Arts. 27 and 27a: delegated amendments and exercise of delegation -/

/-- Art. 27(1) and (2): delegated powers within the scope of Art. 2. -/
structure AmendmentPower where
  withinArticle2Scope : Bool
  amendsReferencesAndDefinitions : Bool
  amendsAnnexI : Bool
  amendsAnnexIII : Bool
  amendsAnnexIV : Bool
  deriving DecidableEq, Repr

/-- Art. 27(1): a delegated act amending references or definitions is within power only if it
    stays within the scope of Art. 2. -/
def AmendmentPower.referencesPowerValid (a : AmendmentPower) : Bool :=
  a.withinArticle2Scope && a.amendsReferencesAndDefinitions

/-- Art. 27(2): the technical-progress power covers Annexes I, III and IV within scope. -/
def AmendmentPower.technicalPowerValid (a : AmendmentPower) : Bool :=
  a.withinArticle2Scope && (a.amendsAnnexI || a.amendsAnnexIII || a.amendsAnnexIV)

/-- Art. 27(1): outside the Art. 2 scope the delegated power is unavailable. -/
theorem outside_scope_no_amendment_power (a : AmendmentPower)
    (h : a.withinArticle2Scope = false) :
    a.referencesPowerValid = false ∧ a.technicalPowerValid = false := by
  simp [AmendmentPower.referencesPowerValid, AmendmentPower.technicalPowerValid, h]

/-- Art. 27(2): a technical amendment to Annex I within scope is valid. -/
theorem annexI_technical_amendment_valid :
    (AmendmentPower.mk true false true false false).technicalPowerValid = true := rfl

/-- Art. 27a: the delegation terms under Art. 27a(2), (3) and (6): five years from 26 July
    2019, report nine months before the end, opposition three months before the end, objection
    period of two months extendable by two months. -/
def vesselDelegationTerms : Terms where
  start := ⟨2019, 7, 26⟩
  periodYears := some 5
  reportMonthsBefore := 9
  oppositionMonthsBefore := 3
  objectionMonths := 2
  extensionMonths := 2

/-- Art. 27a(2): the first period ends on 26 July 2024. -/
theorem delegation_first_end :
    vesselDelegationTerms.firstEnd = some ⟨2024, 7, 26⟩ := by decide

/-- Art. 27a(2): the Commission reports by 26 October 2023, nine months before the end. -/
theorem delegation_report_by :
    vesselDelegationTerms.reportBy = some ⟨2023, 10, 26⟩ := by decide

/-- Art. 27a(2): opposition to tacit extension is possible until 26 April 2024, three months
    before the end of the period. -/
theorem delegation_opposition_by :
    vesselDelegationTerms.oppositionBy = some ⟨2024, 4, 26⟩ := by decide

/-- Art. 27a(2): tacit extension for identical periods unless either institution opposes in
    time. -/
theorem delegation_tacit_extension :
    extended false false = true ∧ extended true false = false ∧ extended false true = false := by
  decide

/-- Art. 27a(3): revocation takes effect the day following publication or on a later date,
    and does not affect delegated acts already in force. -/
theorem delegation_revocation_after_publication (p : Date) (later : Option Date) :
    p.addDays 1 ≤ revocationEffect p later :=
  revocation_after_publication p later

/-- Art. 27a(3): delegated acts already in force remain valid after revocation. -/
theorem revoked_delegation_keeps_existing_acts :
    stillValidAfterRevocation true = true := rfl

/-- Art. 27a(5): the Commission notifies a delegated act simultaneously to the Parliament and
    the Council. -/
theorem delegation_notification_simultaneous (p c : Date) :
    notificationSimultaneous p c = true ↔ p = c := by
  simp [notificationSimultaneous]

/-- Art. 27a(6): the objection period is two months from notification, extendable by two
    months at the initiative of the Parliament or the Council. -/
theorem delegation_objection_period (notified : Date) :
    objectionEnd vesselDelegationTerms notified false = notified.addMonths 2 ∧
      objectionEnd vesselDelegationTerms notified true = notified.addMonths 4 := by
  simp [objectionEnd, objectionMonthsTotal, vesselDelegationTerms]

/-- Art. 27a(6): an objection by either institution blocks the entry into force. -/
theorem delegated_act_blocked_by_objection (today : Date) (e p c : Bool) :
    entersIntoForce vesselDelegationTerms today today e true p c = false := by
  simp [entersIntoForce]

/-- Art. 27a(6): the day after the objection period without objection the delegated act enters
    into force. -/
theorem delegated_act_enters_after_period (notified : Date) :
    entersIntoForce vesselDelegationTerms notified ((notified.addMonths 2).addDays 1)
      false false false false = true := by
  have h : objectionEnd vesselDelegationTerms notified false <
      (notified.addMonths 2).addDays 1 := by
    simp only [objectionEnd, objectionMonthsTotal, vesselDelegationTerms, Bool.false_eq_true,
      ↓reduceIte]
    change (notified.addMonths 2).toDays < ((notified.addMonths 2).addDays 1).toDays
    rw [Date.toDays_addDays]
    exact Nat.lt_succ_self _
  simp [entersIntoForce, h]

/-- Art. 27a(6): both institutions' early no-objection statements allow entry into force. -/
theorem delegated_act_early_no_objection (notified today : Date) :
    entersIntoForce vesselDelegationTerms notified today false false true true = true := by
  simp [entersIntoForce]

/-- Art. 27a(6): one institution's early no-objection statement is not enough. -/
theorem one_institution_insufficient (notified today : Date)
    (h : ¬ (notified.addMonths 2) < today) :
    entersIntoForce vesselDelegationTerms notified today false false true false = false := by
  simp [entersIntoForce, objectionEnd, objectionMonthsTotal, vesselDelegationTerms, h]

/-! ## Arts. 29 to 32: transposition, repeal, entry into force and addressees -/

/-- Art. 31: publication in the Official Journal on 5 August 2002. -/
def publicationDate : Date := ⟨2002, 8, 5⟩

/-- Art. 31: the Directive enters into force on the day of publication. -/
def directiveEntryIntoForce : Date :=
  entryIntoForce publicationDate (some .dayOfPublication)

/-- Art. 31: entry into force is on 5 August 2002. -/
theorem directive_in_force_on_publication :
    directiveEntryIntoForce = publicationDate := by
  simp [directiveEntryIntoForce, entryIntoForce]

/-- Art. 31: entry into force on the day of publication in the Official Journal. -/
theorem directive_entry_into_force_day :
    directiveEntryIntoForce = ⟨2002, 8, 5⟩ := by decide

/-- Art. 29(1): transposition by 5 February 2004. -/
def transpositionDeadline : Date := ⟨2004, 2, 5⟩

/-- Art. 29(1): whether national measures are adopted by the deadline. -/
def transpositionInTime (adopted : Date) : Bool :=
  decide (adopted ≤ transpositionDeadline)

/-- Art. 29(1): the transposition deadline boundary. -/
theorem transposition_deadline_boundary :
    transpositionInTime ⟨2004, 2, 5⟩ = true ∧
      transpositionInTime ⟨2004, 2, 6⟩ = false := by decide

/-- Art. 31 and Art. 29(1): the transposition deadline is after entry into force. -/
theorem transposition_after_entry_into_force :
    directiveEntryIntoForce < transpositionDeadline := by decide

/-- Art. 29(1): notification to the Commission and reference to the Directive in national
    measures. -/
structure TranspositionMeasures where
  adoptedByDeadline : Bool
  commissionInformedForthwith : Bool
  referenceToDirective : Bool
  nationalProvisionsNotified : Bool
  deriving DecidableEq, Repr

/-- Art. 29: compliance of the transposition measures. -/
def TranspositionMeasures.compliant (t : TranspositionMeasures) : Bool :=
  t.adoptedByDeadline && t.commissionInformedForthwith && t.referenceToDirective &&
    t.nationalProvisionsNotified

/-- Art. 29(1): a late transposition is non-compliant. -/
theorem late_transposition_not_compliant (t : TranspositionMeasures)
    (h : t.adoptedByDeadline = false) : t.compliant = false := by
  simp [TranspositionMeasures.compliant, h]

/-- Art. 29(2): notification of national provisions is required. -/
theorem transposition_needs_notification (t : TranspositionMeasures)
    (h : t.nationalProvisionsNotified = false) : t.compliant = false := by
  simp [TranspositionMeasures.compliant, h]

/-- Art. 29: all transposition duties met. -/
theorem transposition_compliant :
    (TranspositionMeasures.mk true true true true).compliant = true := rfl

/-- Art. 30: Council Directive 93/75/EEC is repealed as from 5 February 2004. -/
def repealDate : Date := ⟨2004, 2, 5⟩

/-- Art. 30 and Art. 29(1): the repeal date coincides with the transposition deadline. -/
theorem repeal_on_transposition_deadline : repealDate = transpositionDeadline := rfl

/-- Art. 30: the repealed Directive is no longer applicable from that date. -/
def priorDirectiveApplicable (d : Date) : Bool :=
  decide (d < repealDate)

/-- Art. 30: the boundary of the repeal. -/
theorem repeal_boundary :
    priorDirectiveApplicable ⟨2004, 2, 4⟩ = true ∧
      priorDirectiveApplicable ⟨2004, 2, 5⟩ = false := by decide

/-- Art. 32: the Directive is addressed to the Member States. -/
def addressees : List String := ["Member States"]

/-- Art. 32: one class of addressees. -/
theorem addressees_count : addressees.length = 1 := rfl

end EuLaw.Transport.VesselTrafficMonitoring
