import EuLawLean.Environment.EndOfLifeVehicles
import EuLawLean.Transport.LCategoryVehicles
import EuLawLean.Transport.VehicleRecyclability
import EuLawLean.Time.Reg1182_71Periods

/-!
# Regulation (EU) 2026/1738 on vehicle circularity and end-of-life vehicles

Regulation (EU) 2026/1738 of the European Parliament and of the Council of 8 July 2026 on
circularity requirements for vehicle design and on management of end-of-life vehicles, amending
Regulations (EU) No 168/2013, (EU) 2018/858, (EU) 2019/1020 and (EU) 2023/1542 and repealing
Directives 2000/53/EC and 2005/64/EC, OJ L, 2026/1738, 24.7.2026,
ELI <http://data.europa.eu/eli/reg/2026/1738/oj>, CELEX 32026R1738.

## Version used

EUR-Lex lists one consolidated version, 02026R1738-20260724 (000.002), which incorporates the
corrigendum published in OJ L of 10.11.2026 (C1). That consolidation exists only in German,
Italian and Dutch. The English text was read from the original OJ publication on 25 December
2026; the figures and dates modelled here were cross-checked against the German consolidated
text (the corrigendum marker C1 covers Art. 28(1), whose English text already reads "within
30 days"). EUR-Lex status: in force.

The law is modelled as it stands on 25 December 2026 (`modelDate`). On that date the Regulation
is in force (since 13 August 2026) but, apart from the empowerments listed in Art. 59(2) (which
apply from 14 September 2026) and Art. 53 (amending Regulation (EU) 2023/1542, from 13 August
2026), it does not yet apply: it applies from 1 September 2028, several obligations start later
still (2029 to 2036), and Directive 2000/53/EC continues to govern end-of-life vehicles until
31 August 2028 (`EuLaw.Environment.EndOfLifeVehicles`). Every rule below carries the date from
which it binds, and `binding` refuses it before that date.

## Checked figures and rules

* Art. 59: entry into force on the twentieth day after publication (24 July 2026), that is
  13 August 2026, computed with `OfficialJournal.entryIntoForce`; application from 1 September
  2028; Arts. 4(3), 5(2) to (9), 6(4) to (9), 6(11), 7(3), 7(4), 9(7), 11(4), 12(2), 13(6),
  14(4), 15(6), 21(2), 22(6), 26(3), 37(3), 41(3), 46(5) and 50(5) from 14 September 2026;
  Art. 53 from 13 August 2026; Art. 55 from 1 September 2032.
* Art. 2(1): M1 and N1 from the date of application; special purpose vehicles of M1 and N1
  from 1 September 2029; M2, M3, N2, N3, O, their special purpose vehicles and L-category
  vehicles from 1 September 2031. Art. 2(2): the nine exclusions (a) to (i). Art. 2(3), (4),
  (5): the provisions that do not apply to heavy-duty vehicles and trailers, to L-category
  vehicles and to special purpose vehicles; Art. 2(6)(a), (b), (f) and (g).
* Art. 3(2) and (33) with Annex I: a vehicle is an end-of-life vehicle if it is waste under
  Directive 2008/98/EC or meets a Part A criterion, or meets a Part B criterion and no
  roadworthiness certificate was obtained within five years of the technical assessment; a
  'used vehicle' is a registered vehicle that is not an end-of-life vehicle.
* Art. 4(1): vehicles of types type-approved as from 1 September 2032 reusable or recyclable to
  at least 85 % and reusable or recoverable to at least 95 % by mass (the same figures as
  Directive 2005/64/EC, reused from `Transport.VehicleRecyclability`).
* Art. 5(4): no lead, mercury, cadmium or hexavalent chromium in types type-approved as from
  1 September 2032, subject to Annex IV (input).
* Art. 6(1) to (4): recycled plastic from post-consumer waste of at least 15 % (types
  type-approved as from 1 September 2032) and 25 % (as from 1 September 2036); at least 20 % of
  that target from plastics recycled from end-of-life vehicles or parts removed in the use
  phase; installations in third countries count only from 14 August 2030 and when meeting
  Annex XIII. Art. 6(7), (8): steel and aluminium delegated acts due by 30 September 2028, with
  an application date no later than 14 August 2033.
* Arts. 16 to 20: extended producer responsibility from 1 September 2029; individual or
  collective fulfilment; authorisation before registration; registration before making
  available; registration within 12 weeks of a complete application; self-control at least
  every three years; costs covered, with the "significant part" rule for vehicles made available
  before 13 August 2026 and the orphan-vehicle share by market share; special purpose vehicles
  only collection and depollution; multi-stage contributions with the microenterprise exemption.
* Arts. 23 to 26 and 28: collection points transfer to an authorised treatment facility within
  two months; delivery without undue delay, except motor caravans used for housing; free
  delivery unless an essential part is missing or waste was added, with the battery
  documentation and technical total loss rules; certificate of destruction issued by the
  authorised treatment facility, recognised in all Member States and required for cancellation
  of registration; treatment within 12 months; depollution within 30 days.
* Art. 33: from 1 January 2030, reuse and recovery at least 95 % and reuse and recycling at least
  85 % by average weight per vehicle, excluding batteries, and year; from 1 January 2032, plastic
  recycling at least 30 %. Art. 34: landfill ban from 1 September 2029. Art. 35(2).
* Arts. 36 and 37: documentation on transfer of ownership of a used vehicle.
* Arts. 39, 42 to 44: export of used vehicles from 1 September 2031 only if not an end-of-life
  vehicle and roadworthy at the date of the export declaration (unless of special cultural
  interest); release after suspension if the competent authority does not ask, within four
  working days, to maintain the suspension.
* Art. 57: Directive 2000/53/EC repealed with effect from 1 September 2028 (survival dates
  reused from `EndOfLifeVehicles.lastDayOfApplication`); Directive 2005/64/EC repealed with
  effect from 31 August 2032, its Art. 6(3) with effect from 31 August 2029; until 14 August
  2032 the Art. 8(2) references to Arts. 4 and 5 are read as Arts. 5 and 6(2) of Directive
  2005/64/EC.

## Assumptions

* Categories reuse `VehicleTypeApproval.Category` (Regulation (EU) 2018/858) and
  `LCategoryVehicles.SubCategory` (Regulation (EU) No 168/2013). Special purpose status, small
  series, armed services, historical or special cultural interest, trailer caravan and
  small-volume manufacturer are inputs.
* Art. 2(1)(a) carries no date of its own and is read as applying from the general date of
  application, 1 September 2028.
* Art. 2(2)(i) is read as excluding every L1e-A vehicle (the category consists of cycles designed
  to pedal) and an L1e-B vehicle only when it is designed to pedal (input).
* A paragraph-level exclusion (Art. 35(2), Art. 37(1), Art. 16(2)(b), Art. 23(6)) leaves the
  rest of the article applicable; a question about a paragraph must name it (`Ref`).
* "Repealed with effect from 31 August 2032" (Art. 57(2)) is read literally: Directive 2005/64/EC
  no longer applies on 31 August 2032, while Art. 4 of the Regulation covers types type-approved
  "as from 1 September 2032". `typeApproval_gap_2032` shows the one-day gap this literal reading
  leaves; Directive 2000/53/EC, by contrast, is repealed with effect from 1 September 2028, the
  date the Regulation applies, so there is no gap there (`no_gap_2028`).
* Art. 6: the plastic weights are given after the exclusions of Art. 6(3); "at least 20 % of the
  target" is read as 20 % of the required recycled weight (target percentage times the plastic
  weight), not 20 % of the plastic. For third-country recycled content the relevant date is the
  date of type-approval.
* Art. 19(2): the duty to be registered before making vehicles available binds once the national
  register exists and in any case from 1 September 2029 (the register is due by 31 August 2029).
* Art. 24(3) lists essential parts "in particular"; other essential parts are an input
  constructor. Art. 24(5) waives only the missing essential parts, not added waste.
* Annex I: a vehicle meeting a Part B criterion without a technical assessment yet has no
  determined status (`Status.needsAssessment`); an owner's decision to discard makes it waste.
  The five years run under Regulation 1182/71 from the date of the technical assessment.
* Periods (two months, 12 weeks, 12 months, 30 days, four working days) follow Regulation
  1182/71; public holidays are an input list.
* Qualitative findings (permits, Annex IV, Annex XIII, documentary evidence, roadworthiness) are
  inputs.

Not modelled: Art. 5(1) to (3), (5) to (9) and Annex IV; Arts. 7 to 13 (removability, general
obligations other than the cross-reference rule of Art. 57(4), circularity strategy, recycled
content declaration, dismantling information, labelling, Digital Circularity Vehicle Passport);
Art. 6(5) to (9) beyond the dates; Arts. 14, 15 beyond the certificate competence; Art. 17(2) to
(5); Arts. 21 and 22 (fee modulation, cross-border cost allocation); Art. 27, Art. 28(2) to (6),
Arts. 29 to 32 and Annex VIII; Arts. 38, 40, 41, 45 to 48 (authorities, electronic systems,
risk management, cooperation, inspections); Arts. 49 to 56 (penalties, reporting, delegation,
committee, amendments, review); Art. 58 (Northern Ireland); Annexes II to XV except the Annex
II certificate as an input.
-/

namespace EuLaw.Environment.VehicleCircularity2026

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (periodEndDate workingDaysPeriodEnd)

/-- Art. 2(1)(a) and (c): the categories of Regulation (EU) 2018/858. -/
abbrev Category := EuLaw.InternalMarket.VehicleTypeApproval.Category

/-- Art. 2(1)(e): the L sub-categories of Regulation (EU) No 168/2013. -/
abbrev LSub := EuLaw.Transport.LCategoryVehicles.SubCategory

/-- The repealed Directive 2000/53/EC, modelled in `EndOfLifeVehicles`. -/
abbrev Directive2000_53Ref := EuLaw.Environment.EndOfLifeVehicles.Ref

/-! ## Dates (Arts. 57 and 59) -/

/-- Art. 59(1): publication in the Official Journal on 24 July 2026 (shared with the Directive
    module). -/
def published : Date := EuLaw.Environment.EndOfLifeVehicles.reg2026_1738Published

/-- Art. 59(1): entry into force on 13 August 2026. -/
def entryIntoForce : Date := EuLaw.Environment.EndOfLifeVehicles.reg2026_1738InForce

/-- Art. 59(1): the twentieth day following publication. -/
theorem entryIntoForce_twentieth :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = entryIntoForce := by
  decide

/-- Art. 59(2), first subparagraph: general date of application. -/
def applicationDate : Date := ⟨2028, 9, 1⟩

/-- Art. 59(2), second subparagraph: date of application of the listed empowerments. -/
def empowermentsDate : Date := ⟨2026, 9, 14⟩

/-- Art. 59(2), second subparagraph: date of application of Art. 55. -/
def art55Date : Date := ⟨2032, 9, 1⟩

/-- The date at which the law is modelled. -/
def modelDate : Date := ⟨2026, 12, 25⟩

/-- Art. 2(1)(b): special purpose vehicles of categories M1 and N1. -/
def spvLightFrom : Date := ⟨2029, 9, 1⟩

/-- Art. 2(1)(c) to (e): heavy-duty categories, trailers and L-category vehicles. -/
def heavyAndLFrom : Date := ⟨2031, 9, 1⟩

/-- Arts. 4(1), 5(4), 6(1) first subparagraph, 7(1), 13(1): types type-approved as from this
    date. -/
def typeApproval2032 : Date := ⟨2032, 9, 1⟩

/-- Art. 6(1), second subparagraph: the higher recycled plastic target. -/
def typeApproval2036 : Date := ⟨2036, 9, 1⟩

/-- Art. 6(4)(b) and (5): third-country recycling installations count from this date. -/
def thirdCountryRecyclingFrom : Date := ⟨2030, 8, 14⟩

/-- Art. 6(7) and (8): the latest date of application of the steel and aluminium recycled
    content obligations to be set by delegated act. -/
def steelAluminiumLatest : Date := ⟨2033, 8, 14⟩

/-- Art. 6(7) and (8): deadline for those delegated acts. -/
def steelAluminiumActsDue : Date := ⟨2028, 9, 30⟩

/-- Arts. 9(1), 16(1), 29(1), 34, 50(1): the 2029 obligations. -/
def eprFrom : Date := ⟨2029, 9, 1⟩

/-- Art. 19(1): deadline for the national registers of producers. -/
def registerDeadline : Date := ⟨2029, 8, 31⟩

/-- Art. 39(1): export controls on used vehicles. -/
def exportControlsFrom : Date := ⟨2031, 9, 1⟩

/-- Art. 20(1), second subparagraph: vehicles made available before this date keep the
    "significant part" financing. -/
def legacyCutoff : Date := ⟨2026, 8, 13⟩

/-- Art. 57(2): Directive 2005/64/EC is repealed with effect from this date. -/
def dir2005_64Repeal : Date := ⟨2032, 8, 31⟩

/-- Art. 57(2): Art. 6(3) of Directive 2005/64/EC is repealed with effect from this date. -/
def dir2005_64Art6_3Repeal : Date := ⟨2029, 8, 31⟩

/-- Art. 57(4): last day on which Art. 8(2) cross-references are read as references to
    Directive 2005/64/EC ("until 14 August 2032", read as inclusive). -/
def crossReferenceUntil : Date := ⟨2032, 8, 14⟩

/-- Art. 57(1): Directive 2000/53/EC is repealed with effect from 1 September 2028; its last day
    of general application comes from the Directive module. -/
theorem no_gap_2028 :
    EuLaw.Environment.EndOfLifeVehicles.repealLastDay.addDays 1 = applicationDate := by
  decide

/-- Art. 57(2) read literally and Art. 4(1): Directive 2005/64/EC stops applying on 31 August
    2032, but Art. 4 only reaches types type-approved as from 1 September 2032, so a type-approval
    granted on 31 August 2032 falls under neither (see Assumptions). -/
theorem typeApproval_gap_2032 :
    dir2005_64Repeal < typeApproval2032 ∧ dir2005_64Repeal.addDays 1 = typeApproval2032 := by
  decide

/-- Art. 57(2): whether Directive 2005/64/EC still applies on a date. -/
def dir2005_64AppliesOn (d : Date) : Bool := decide (d < dir2005_64Repeal)

/-- Art. 57(4): whether a reference in Art. 8(2) to Art. 4 (or Art. 5) of the Regulation is
    read as a reference to Art. 5 (or Art. 6(2)) of Directive 2005/64/EC on a date. -/
def readAsDirective2005_64 (d : Date) : Bool := decide (d ≤ crossReferenceUntil)

/-- Art. 57(1): the Directive 2000/53/EC rules still apply on the model date: free take-back
    (Art. 5(4)), the 2015 targets (Art. 7(2)(b)) and the heavy-metal ban (Art. 4(2)). -/
theorem directive2000_53_governs_on_modelDate :
    EuLaw.Environment.EndOfLifeVehicles.applicableOn .art5_4_first modelDate = true ∧
      EuLaw.Environment.EndOfLifeVehicles.applicableOn .art7_2_b modelDate = true ∧
      EuLaw.Environment.EndOfLifeVehicles.applicableOn .art4_2 modelDate = true := by
  decide

/-- Art. 57(1)(a): the battery entries of Annex II to Directive 2000/53/EC ceased on entry into
    force of the Regulation, before the model date. -/
theorem battery_entries_ceased :
    EuLaw.Environment.EndOfLifeVehicles.batteryEntriesCease = entryIntoForce ∧
      entryIntoForce ≤ modelDate := by
  decide

/-! ## Application of provisions in time (Art. 59 and the dates inside the articles) -/

/-- The provisions whose dates are modelled. -/
inductive Provision where
  /-- Art. 4(1): reusability, recyclability, recoverability rates. -/
  | art4_1
  /-- Art. 4(3): methodology implementing act (empowerment). -/
  | art4_3
  /-- Art. 5(4): heavy-metal ban. -/
  | art5_4
  /-- Art. 6(1) to (3): recycled plastic content. -/
  | art6_1
  /-- Art. 6(4) to (9): origin of recycled content, methodologies, delegated acts. -/
  | art6_4to9
  /-- Art. 9(1): circularity strategy. -/
  | art9_1
  /-- Art. 13(1): Digital Circularity Vehicle Passport. -/
  | art13_1
  /-- Art. 16: extended producer responsibility. -/
  | art16
  /-- Art. 19(1): national register of producers. -/
  | art19_1
  /-- Art. 23: collection. -/
  | art23
  /-- Art. 24: delivery. -/
  | art24
  /-- Art. 25: certificate of destruction. -/
  | art25
  /-- Art. 26(1), (2): obligations of authorised treatment facilities. -/
  | art26
  /-- Art. 29(1): mandatory removal before shredding. -/
  | art29
  /-- Art. 33(1): reuse, recycling and recovery targets. -/
  | art33_1
  /-- Art. 33(2): plastic recycling target. -/
  | art33_2
  /-- Art. 34: landfill ban. -/
  | art34
  /-- Art. 36: transfer of ownership of used vehicles. -/
  | art36
  /-- Art. 37(1), (2): status of the vehicle. -/
  | art37
  /-- Art. 37(3): delegated acts on Annex I (empowerment). -/
  | art37_3
  /-- Art. 39: export controls. -/
  | art39
  /-- Art. 53: amendments to Regulation (EU) 2023/1542. -/
  | art53
  /-- Art. 55: amendments to Regulations (EU) 2018/858 and (EU) No 168/2013. -/
  | art55
  /-- Art. 57: repeal and transitional provisions. -/
  | art57
  deriving DecidableEq, Repr

/-- Art. 59(2): the date from which a provision applies. -/
def appliesFrom : Provision → Date
  | .art4_3 | .art6_4to9 | .art37_3 => empowermentsDate
  | .art53 => entryIntoForce
  | .art55 => art55Date
  | _ => applicationDate

/-- The date written in the provision itself from which its obligation operates, if later than
    the date of application (Arts. 4(1), 5(4), 6(1), 9(1), 13(1), 16(1), 19(1), 29(1), 33, 34,
    39(1)). For Art. 57 the repeal of Directive 2000/53/EC operates from 1 September 2028. -/
def operativeFrom : Provision → Date
  | .art4_1 | .art5_4 | .art6_1 | .art13_1 => typeApproval2032
  | .art9_1 | .art16 | .art29 | .art34 => eprFrom
  | .art33_1 => ⟨2030, 1, 1⟩
  | .art33_2 => ⟨2032, 1, 1⟩
  | .art39 => exportControlsFrom
  | p => appliesFrom p

/-- Arts. 59(2) and the dates inside the articles: whether a provision binds on a date. -/
def binding (p : Provision) (d : Date) : Bool :=
  decide (appliesFrom p ≤ d) && decide (operativeFrom p ≤ d)

/-- Art. 59(2): on 25 December 2026 only the empowerments and Art. 53 apply; the core
    obligations (rates, recycled content, EPR, collection, certificates, targets, used vehicles,
    export) do not. -/
theorem modelDate_bindings :
    binding .art4_3 modelDate = true ∧ binding .art6_4to9 modelDate = true ∧
      binding .art53 modelDate = true ∧ binding .art4_1 modelDate = false ∧
      binding .art6_1 modelDate = false ∧ binding .art16 modelDate = false ∧
      binding .art25 modelDate = false ∧ binding .art33_1 modelDate = false ∧
      binding .art36 modelDate = false ∧ binding .art39 modelDate = false := by
  decide


/-- Art. 59(2): every provision applies at the earliest on entry into force. -/
theorem appliesFrom_ge (p : Provision) : entryIntoForce ≤ appliesFrom p := by
  cases p <;> decide

/-- Art. 59: no provision binds before entry into force on 13 August 2026. -/
theorem nothing_before_entryIntoForce (p : Provision) (d : Date) (h : d < entryIntoForce) :
    binding p d = false := by
  have h1 := appliesFrom_ge p
  have hn : ¬ appliesFrom p ≤ d := fun h2 => by
    have a : entryIntoForce.toDays ≤ (appliesFrom p).toDays := h1
    have b : (appliesFrom p).toDays ≤ d.toDays := h2
    have c : d.toDays < entryIntoForce.toDays := h
    omega
  simp [binding, hn]

/-! ## Scope (Art. 2) -/

/-- Art. 2(1): the vehicle categories covered. -/
inductive Kind where
  /-- Art. 2(1)(a) to (d): a category of Regulation (EU) 2018/858. -/
  | approved (c : Category)
  /-- Art. 2(1)(e): an L sub-category of Regulation (EU) No 168/2013. -/
  | lcat (s : LSub)
  deriving DecidableEq, Repr

/-- Art. 2(1)(a): categories M1 and N1. -/
def Kind.isLight : Kind → Bool
  | .approved .M1 | .approved .N1 => true
  | _ => false

/-- Art. 2(1)(c): categories M2, M3, N2, N3 and O. -/
def Kind.isHeavy : Kind → Bool
  | .approved .M1 | .approved .N1 => false
  | .approved _ => true
  | .lcat _ => false

/-- Art. 2(1)(e): L-category vehicles. -/
def Kind.isL : Kind → Bool
  | .lcat _ => true
  | _ => false

/-- Art. 2(6)(g): categories L1e, L2e and L6e, which a Member State may exempt. -/
def Kind.isSmallL : Kind → Bool
  | .lcat s =>
      let c := s.category
      c == .L1e || c == .L2e || c == .L6e
  | _ => false

/-- Art. 2: the facts about a vehicle that decide the scope. -/
structure Vehicle where
  /-- Art. 2(1). -/
  kind : Kind
  /-- Art. 2(1)(b), (d), Art. 3(40): special purpose vehicle (Art. 3(31) of Regulation (EU)
      2018/858; ignored for L-category vehicles). -/
  specialPurpose : Bool := false
  /-- Art. 2(2)(a), (b): produced in small series. -/
  smallSeries : Bool := false
  /-- Art. 2(2)(c), (d): for the armed services (and, for L-category vehicles, civil defence,
      fire services, public order forces and emergency medical services). -/
  armedServices : Bool := false
  /-- Art. 2(2)(e): vehicle of historical interest (Art. 3(7) of Directive 2014/45/EU). -/
  historicalInterest : Bool := false
  /-- Art. 2(2)(f) and Annex II: officially recognised as of special cultural interest. -/
  specialCulturalInterest : Bool := false
  /-- Art. 2(2)(g): trailer caravan (point 5.6 of Annex I to Regulation (EU) 2018/858). -/
  trailerCaravan : Bool := false
  /-- Art. 2(2)(h): produced by a small-volume manufacturer (Art. 3(47)). -/
  smallVolumeManufacturer : Bool := false
  /-- Art. 2(2)(i): an L1e-B vehicle designed to pedal. -/
  designedToPedal : Bool := false
  /-- Art. 2(6)(a): a part type-approved in a multi-stage type-approval other than the base
      vehicle. -/
  nonBaseStage : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1)(b), (d), (5): special purpose status only exists for 2018/858 categories. -/
def Vehicle.isSpv (v : Vehicle) : Bool := v.specialPurpose && !v.kind.isL

/-- Art. 2(2)(a) to (i): the vehicle is excluded from the Regulation. -/
def Vehicle.excluded (v : Vehicle) : Bool :=
  v.smallSeries || v.armedServices || v.historicalInterest || v.specialCulturalInterest ||
    v.trailerCaravan || (v.isSpv && v.kind.isHeavy && v.smallVolumeManufacturer) ||
    match v.kind with
    | .lcat .L1eA => true
    | .lcat .L1eB => v.designedToPedal
    | _ => false

/-- Art. 2(1) and Art. 59(2): the date from which the Regulation applies to the vehicle, or
    `none` if it is excluded. -/
def scopeStart (v : Vehicle) : Option Date :=
  if v.excluded then none
  else if v.kind.isLight then
    some (if v.isSpv then spvLightFrom else applicationDate)
  else some heavyAndLFrom

/-- Art. 2(1): whether the vehicle is within scope on a date. -/
def inScopeOn (v : Vehicle) (d : Date) : Bool :=
  match scopeStart v with
  | some s => decide (s ≤ d)
  | none => false

/-- Art. 2(1): the three scope dates come in order. -/
theorem scope_dates_ordered : applicationDate < spvLightFrom ∧ spvLightFrom < heavyAndLFrom := by
  decide

/-- Art. 2(1)(a) and Art. 59(2): an ordinary passenger car is not yet within scope on the model
    date and is from 1 September 2028. -/
theorem car_scope :
    inScopeOn { kind := .approved .M1 } modelDate = false ∧
      inScopeOn { kind := .approved .M1 } applicationDate = true := by
  decide

/-- Art. 2(2)(i): an L1e-A powered cycle is never within scope. -/
theorem powered_cycle_out (v : Vehicle) (d : Date) (h : v.kind = .lcat .L1eA) :
    inScopeOn v d = false := by
  simp [inScopeOn, scopeStart, Vehicle.excluded, h]

/-- Art. 2: a reference to a provision, at article level or, where Art. 2 excludes only a part of
    an article, at the level of that part. -/
inductive Ref where
  /-- A whole article (any paragraph not listed below). -/
  | art (n : Nat)
  /-- Art. 16(2)(b): targets met by waste management operators (Art. 2(6)(f)). -/
  | art16_2b
  /-- Art. 23(6): receipt by collection points (Art. 2(6)(g)). -/
  | art23_6
  /-- Art. 35(2): shipments counting towards the targets (Art. 2(3)(l), (4)(j), (5)(r)). -/
  | art35_2
  /-- Art. 37(1): assessment by insurers (Art. 2(5)(t)). -/
  | art37_1
  deriving DecidableEq, Repr

/-- The article number of a reference. -/
def Ref.article : Ref → Nat
  | .art n => n
  | .art16_2b => 16
  | .art23_6 => 23
  | .art35_2 => 35
  | .art37_1 => 37

/-- Art. 2(3): provisions not applying to categories M2, M3, N2, N3 and O. -/
def heavyExcluded : List Ref :=
  [.art 4, .art 5, .art 6, .art 8, .art 9, .art 10, .art 12, .art 13, .art 21, .art 22, .art 33,
    .art35_2]

/-- Art. 2(4): provisions not applying to L-category vehicles. -/
def lExcluded : List Ref :=
  [.art 4, .art 5, .art 6, .art 9, .art 10, .art 13, .art 21, .art 22, .art 33, .art35_2] ++
    (List.range 9).map (fun i => .art (38 + i))

/-- Art. 2(5): provisions not applying to special purpose vehicles. -/
def spvExcluded : List Ref :=
  [.art 4, .art 6, .art 7, .art 8, .art 9, .art 10, .art 11, .art 12, .art 13, .art 14, .art 15,
    .art 17, .art 18, .art 19, .art 21, .art 22, .art 33, .art35_2, .art 36, .art37_1] ++
    (List.range 9).map (fun i => .art (38 + i))

/-- Art. 2(3) to (5): a list excludes a reference if it lists it or its whole article. -/
def hits (l : List Ref) (r : Ref) : Bool := l.contains r || l.contains (.art r.article)

/-- Art. 2(3) to (6): whether a provision is disapplied for the vehicle. `msExemptsSmallL` is
    the Member State option of Art. 2(6)(g). -/
def provisionExcluded (v : Vehicle) (msExemptsSmallL : Bool) (r : Ref) : Bool :=
  (v.kind.isHeavy && hits heavyExcluded r) || (v.kind.isL && hits lExcluded r) ||
    (v.isSpv && hits spvExcluded r) ||
    -- Art. 2(6)(b)
    (v.isSpv && v.kind.isHeavy && r.article == 5) ||
    -- Art. 2(6)(f)
    (r == .art16_2b && (v.kind.isL || v.kind.isHeavy || v.isSpv)) ||
    -- Art. 2(6)(a)
    (v.nonBaseStage && v.kind.isHeavy && decide (4 ≤ r.article) && decide (r.article ≤ 13)) ||
    -- Art. 2(6)(g)
    (msExemptsSmallL && v.kind.isSmallL &&
      (r == .art23_6 || r.article == 25 || r.article == 36 || r.article == 37))

/-- Arts. 2 and 59: whether a provision applies to a vehicle on a date. -/
def provisionApplies (v : Vehicle) (msExemptsSmallL : Bool) (r : Ref) (d : Date) : Bool :=
  inScopeOn v d && !provisionExcluded v msExemptsSmallL r

/-- Art. 2(3)(a): the circularity rates of Art. 4 never apply to a lorry of category N3. -/
theorem lorry_no_art4 (ms : Bool) (d : Date) :
    provisionApplies { kind := .approved .N3 } ms (.art 4) d = false := by
  cases ms <;> simp [provisionApplies, provisionExcluded, hits, heavyExcluded, Kind.isHeavy]

/-- Art. 2(3)(l): for a bus the shipment rule of Art. 35(2) is disapplied, but Art. 35(1) is not. -/
theorem bus_art35 :
    provisionExcluded { kind := .approved .M3 } false .art35_2 = true ∧
      provisionExcluded { kind := .approved .M3 } false (.art 35) = false := by
  decide

/-- Art. 2(6)(f): producers of special purpose vehicles are not responsible for the Art. 33
    targets, though they keep the collection and treatment duty of Art. 16(2)(a). -/
theorem spv_no_target_duty :
    provisionExcluded { kind := .approved .M1, specialPurpose := true } false .art16_2b = true ∧
      provisionExcluded { kind := .approved .M1, specialPurpose := true } false (.art 16) =
        false := by
  decide

/-- Art. 2(4)(l) and (k): the export chapter does not apply to L-category vehicles. -/
theorem moped_no_export (s : LSub) (ms : Bool) :
    provisionExcluded { kind := .lcat s } ms (.art 39) = true := by
  cases s <;> cases ms <;> decide

/-! ## Circularity requirements verified at type-approval (Arts. 4, 5(4), 6) -/

/-- Art. 4(1): whether Art. 4 governs a vehicle of a type type-approved on `typeApproved`. -/
def art4Applies (v : Vehicle) (typeApproved : Date) : Bool :=
  !v.excluded && !provisionExcluded v false (.art 4) && decide (typeApproval2032 ≤ typeApproved)

/-- Art. 4(1)(a): reusable or recyclable to at least 85 % by mass, in tenths of a percent. -/
def recyclabilityMinPermille : Nat := EuLaw.Transport.VehicleRecyclability.recyclabilityMin

/-- Art. 4(1)(b): reusable or recoverable to at least 95 % by mass, in tenths of a percent. -/
def recoverabilityMinPermille : Nat := EuLaw.Transport.VehicleRecyclability.recoverabilityMin

/-- Art. 4(1): both rates (in tenths of a percent, Art. 4(2)(e)) are reached. -/
def meetsArt4Rates (recyclable recoverable : Nat) : Bool :=
  EuLaw.Transport.VehicleRecyclability.meetsRates recyclable recoverable

/-- Art. 4(1): the figures are those of Directive 2005/64/EC, 85 % and 95 %. -/
theorem art4_figures : recyclabilityMinPermille = 850 ∧ recoverabilityMinPermille = 950 :=
  ⟨rfl, rfl⟩

/-- Art. 4(1): compliance of a vehicle with given rates; vehicles outside Art. 4 comply
    trivially. -/
def art4Compliant (v : Vehicle) (typeApproved : Date) (recyclable recoverable : Nat) : Bool :=
  !art4Applies v typeApproved || meetsArt4Rates recyclable recoverable

/-- Art. 5(4): whether the ban on lead, mercury, cadmium and hexavalent chromium governs a type
    type-approved on `typeApproved` (subject to the Annex IV derogations of Art. 5(5)). -/
def heavyMetalBanApplies (v : Vehicle) (typeApproved : Date) : Bool :=
  !v.excluded && !provisionExcluded v false (.art 5) && decide (typeApproval2032 ≤ typeApproved)

/-- Art. 5(4) and Art. 57(1)(a): the Directive's heavy-metal ban (Art. 4(2) of Directive
    2000/53/EC) applies until 31 August 2032 and the Regulation's ban reaches types type-approved
    as from the next day. The triggers differ (vehicles put on the market against types
    type-approved), so older types still on the market after 2032 fall under neither ban. -/
theorem heavyMetal_handover :
    EuLaw.Environment.EndOfLifeVehicles.art4_2LastDay.addDays 1 = typeApproval2032 := by
  decide

/-- Art. 6(1): the minimum share of recycled post-consumer plastic, in percent, for a type
    type-approved on a date. -/
def recycledPlasticTargetPct (typeApproved : Date) : Option Nat :=
  if typeApproval2036 ≤ typeApproved then some 25
  else if typeApproval2032 ≤ typeApproved then some 15
  else none

/-- Art. 6(2): share of the target to be met with plastics recycled from end-of-life vehicles or
    from parts removed during the use phase, in percent. -/
def closedLoopSharePct : Nat := 20

/-- Art. 6(2): 20 % of a 15 % target is 3 % of the plastic, and of a 25 % target 5 %. -/
theorem closedLoop_shares :
    closedLoopSharePct * 15 = 3 * 100 ∧ closedLoopSharePct * 25 = 5 * 100 := by decide

/-- Art. 6(4): a batch of recycled plastic used in the vehicle type. -/
structure RecycledBatch where
  /-- Weight in grams (after the exclusions of Art. 6(3)). -/
  grams : Nat
  /-- Art. 6(1), (4): recycled from post-consumer plastic waste. -/
  postConsumer : Bool
  /-- Art. 6(4)(a): recycled in an installation located in the Union. -/
  inUnion : Bool
  /-- Art. 6(4)(b) and Annex XIII: a third-country installation meeting Annex XIII. -/
  meetsAnnexXIII : Bool := false
  /-- Art. 6(2): recycled from end-of-life vehicles or parts removed during the use phase. -/
  fromVehicles : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(4): whether a batch counts towards the target of a type type-approved on a date. -/
def RecycledBatch.counts (b : RecycledBatch) (typeApproved : Date) : Bool :=
  b.postConsumer &&
    (b.inUnion || (decide (thirdCountryRecyclingFrom ≤ typeApproved) && b.meetsAnnexXIII))

/-- Art. 6(1): the plastic of a vehicle type. -/
structure PlasticContent where
  /-- Weight of plastic in grams, after the exclusions of Art. 6(3). -/
  plasticGrams : Nat
  /-- The recycled batches incorporated. -/
  batches : List RecycledBatch
  deriving DecidableEq, Repr

/-- Art. 6(1), (4): grams of recycled plastic that count. -/
def PlasticContent.countedGrams (p : PlasticContent) (typeApproved : Date) : Nat :=
  ((p.batches.filter (·.counts typeApproved)).map (·.grams)).foldr (· + ·) 0

/-- Art. 6(2): grams of counted recycled plastic coming from vehicles. -/
def PlasticContent.closedLoopGrams (p : PlasticContent) (typeApproved : Date) : Nat :=
  ((p.batches.filter (fun b => b.counts typeApproved && b.fromVehicles)).map (·.grams)).foldr
    (· + ·) 0

/-- Art. 6(1) and (2): compliance of a vehicle type with the recycled plastic targets. -/
def art6Compliant (v : Vehicle) (p : PlasticContent) (typeApproved : Date) : Bool :=
  if v.excluded || provisionExcluded v false (.art 6) then true
  else match recycledPlasticTargetPct typeApproved with
    | none => true
    | some t =>
        decide (t * p.plasticGrams ≤ 100 * p.countedGrams typeApproved) &&
          decide (closedLoopSharePct * t * p.plasticGrams ≤
            100 * 100 * p.closedLoopGrams typeApproved)

/-- Art. 6(1) and (4)(b): every type subject to a recycled plastic target is type-approved after
    14 August 2030, so recycled content from an Annex XIII third-country installation always
    counts for it. -/
theorem thirdCountry_counts_for_targets (b : RecycledBatch) (ta : Date)
    (h : (recycledPlasticTargetPct ta).isSome = true) (hp : b.postConsumer = true)
    (hx : b.meetsAnnexXIII = true) : b.counts ta = true := by
  have h2032 : typeApproval2032 ≤ ta := by
    unfold recycledPlasticTargetPct at h
    by_cases h1 : typeApproval2036 ≤ ta
    · have a : typeApproval2032.toDays ≤ typeApproval2036.toDays := by decide
      have b' : typeApproval2036.toDays ≤ ta.toDays := h1
      show typeApproval2032.toDays ≤ ta.toDays
      omega
    · by_cases h2 : typeApproval2032 ≤ ta
      · exact h2
      · simp [h1, h2] at h
  have a : thirdCountryRecyclingFrom.toDays ≤ typeApproval2032.toDays := by decide
  have b' : typeApproval2032.toDays ≤ ta.toDays := h2032
  have c : thirdCountryRecyclingFrom ≤ ta :=
    show thirdCountryRecyclingFrom.toDays ≤ ta.toDays by omega
  simp [RecycledBatch.counts, hp, hx, c]

/-- Art. 6(1): the 2036 target is higher than the 2032 target. -/
theorem targets_rise :
    recycledPlasticTargetPct typeApproval2032 = some 15 ∧
      recycledPlasticTargetPct typeApproval2036 = some 25 ∧
      recycledPlasticTargetPct ⟨2032, 8, 31⟩ = none := by
  decide

/-- Art. 6(7), (8): the steel and aluminium obligations, still to be set by delegated act, may
    apply no later than 14 August 2033, after the plastic target. -/
theorem steelAluminium_after_plastic :
    steelAluminiumActsDue < typeApproval2032 ∧ typeApproval2032 < steelAluminiumLatest := by
  decide

/-! ## Extended producer responsibility (Arts. 16 to 20) -/

/-- Art. 3(23): the roles that can make someone a producer. -/
inductive Role where
  /-- Art. 3(40), (41): manufacturer. -/
  | manufacturer
  /-- Art. 3(40), (41): importer. -/
  | importer
  /-- Art. 3(40), (41): distributor. -/
  | distributor
  /-- Anyone else (for example a private seller). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(23) and Art. 16(1): a supply of a vehicle in a Member State. -/
structure Supply where
  /-- Art. 3(23): the supplier's role. -/
  role : Role
  /-- Art. 3(23): on a professional basis. -/
  professional : Bool
  /-- Art. 3(23), Art. 16(1): first making available within the territory of this Member State,
      even if the vehicle was made available earlier in another Member State. -/
  firstInThisMemberState : Bool
  deriving DecidableEq, Repr

/-- Art. 3(23): the supplier is the producer for this Member State. -/
def Supply.isProducer (s : Supply) : Bool :=
  s.role != .other && s.professional && s.firstInThisMemberState

/-- Art. 16(1): extended producer responsibility attaches to the supply on a date. -/
def eprApplies (s : Supply) (d : Date) : Bool := s.isProducer && decide (eprFrom ≤ d)

/-- Art. 16(1): a dealer who brings a car first registered in another Member State into this
    Member State is its producer here, but only from 1 September 2029. -/
theorem crossBorder_dealer_producer :
    eprApplies ⟨.distributor, true, true⟩ ⟨2029, 9, 1⟩ = true ∧
      eprApplies ⟨.distributor, true, true⟩ modelDate = false := by
  decide

/-- Art. 17(1): individual or collective fulfilment. -/
inductive Fulfilment where
  /-- Art. 17(1): the producer fulfils individually. -/
  | individual
  /-- Art. 17(1): through an authorised producer responsibility organisation. -/
  | collective
  deriving DecidableEq, Repr

/-- Art. 17(1), second subparagraph: individual fulfilment is closed if the Member State requires
    a producer responsibility organisation. -/
def fulfilmentAllowed (f : Fulfilment) (msRequiresPro : Bool) : Bool :=
  match f with
  | .individual => !msRequiresPro
  | .collective => true

/-- Arts. 18 and 19: the producer's (or its organisation's) standing in a Member State. -/
structure ProducerStanding where
  /-- Art. 18(1): authorisation held (by the producer or its organisation). -/
  authorised : Bool
  /-- Art. 19(2), (5), (6): registered (itself, through its organisation or its authorised
      representative). -/
  registered : Bool
  deriving DecidableEq, Repr

/-- Art. 18(2), second subparagraph: registration is possible only with an authorisation. -/
def mayBeRegistered (s : ProducerStanding) : Bool := s.authorised

/-- Art. 19(2) (see Assumptions): the registration duty binds from the date of application once
    the national register exists, and in any case from 1 September 2029. -/
def registrationRequired (registerEstablished : Bool) (d : Date) : Bool :=
  (registerEstablished && decide (applicationDate ≤ d)) || decide (eprFrom ≤ d)

/-- Art. 19(2), third subparagraph, with Art. 18(2): vehicles may be made available only by a
    registered (and therefore authorised) producer. -/
def mayMakeAvailable (s : ProducerStanding) (registerEstablished : Bool) (d : Date) : Bool :=
  !registrationRequired registerEstablished d || (s.registered && s.authorised)

/-- Art. 19(8)(b): the registration number is due within 12 weeks of a complete application. -/
def registrationDeadline (hol : List Date) (complete : Date) : Date :=
  periodEndDate hol complete (.weeks 12)

/-- Art. 18(5): the self-control is carried out at least every three years; the next one is due
    three years after the last. -/
def nextSelfControlDue (last : Date) : Date := last.addMonths 36

/-- Art. 20(1) and (3): the share of costs a producer's contributions must cover. -/
inductive CostShare where
  /-- Art. 20(1)(a) to (d): all the listed costs. -/
  | full
  /-- Art. 20(1), second subparagraph: a significant part of the costs. -/
  | significantPart
  /-- Art. 20(3): only collection and depollution costs. -/
  | collectionAndDepollution
  deriving DecidableEq, Repr

/-- Art. 20(1) and (3): the share for a vehicle. `withinDirectiveScope` says whether the vehicle
    was within Directive 2000/53/EC; `msUsedSignificantPart` whether the Member State used Art.
    5(4), second subparagraph, of that Directive. -/
def costShare (v : Vehicle) (madeAvailable : Date) (withinDirectiveScope msUsedSignificantPart :
    Bool) : CostShare :=
  if v.isSpv then .collectionAndDepollution
  else if withinDirectiveScope && decide (madeAvailable < legacyCutoff) && msUsedSignificantPart
  then .significantPart
  else .full

/-- Art. 20(2): a producer's contribution to the costs of orphan vehicles, in proportion to its
    market share in basis points (rounded down). -/
def orphanContribution (orphanCostCents marketShareBp : Nat) : Nat :=
  orphanCostCents * marketShareBp / 10000

/-- Art. 20(2): a producer's orphan share never exceeds the orphan costs. -/
theorem orphanContribution_le (c s : Nat) (h : s ≤ 10000) : orphanContribution c s ≤ c := by
  unfold orphanContribution
  have : c * s ≤ c * 10000 := Nat.mul_le_mul_left c h
  calc c * s / 10000 ≤ c * 10000 / 10000 := Nat.div_le_div_right this
    _ = c := Nat.mul_div_cancel c (by decide)

/-- Art. 20(5): a manufacturer of a later stage owes pro rata contributions to the producer of
    the base vehicle unless it is a microenterprise. -/
def multiStageContributionDue (microenterprise : Bool) : Bool := !microenterprise

/-! ## Collection, delivery and certificate of destruction (Arts. 23 to 26, 28) -/

/-- Art. 23(5)(c): a collection point transfers each end-of-life vehicle to an authorised
    treatment facility within two months of receipt. -/
def transferDeadline (hol : List Date) (receipt : Date) : Date :=
  periodEndDate hol receipt (.months 2)

/-- Art. 23(5)(c): the transfer was in time. -/
def transferredInTime (hol : List Date) (receipt transfer : Date) : Bool :=
  decide (transfer ≤ transferDeadline hol receipt)

/-- Art. 24(1): the owner must deliver an end-of-life vehicle, except a motor caravan still used
    for housing. -/
def mustDeliver (isElv motorCaravanUsedForHousing : Bool) : Bool :=
  isElv && !motorCaravanUsedForHousing

/-- Art. 24(3): essential parts. -/
inductive EssentialPart where
  /-- Art. 24(3)(a). -/
  | eDriveMotor
  /-- Art. 24(3)(b). -/
  | evBattery
  /-- Art. 24(3)(c). -/
  | engine
  /-- Art. 24(3)(d): multiple large pieces of bodywork. -/
  | bodywork
  /-- Art. 24(3) ("in particular"): another essential part. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 24(2) to (5): the facts of a delivery. -/
structure Delivery where
  /-- Art. 24(2): essential parts missing. -/
  missing : List EssentialPart := []
  /-- Art. 24(2): waste added to the vehicle. -/
  wasteAdded : Bool := false
  /-- Art. 24(4): documentation that the missing battery was handled by a professional operator
      under Regulation (EU) 2023/1542. -/
  batteryDocumented : Bool := false
  /-- Art. 24(5): declared a technical total loss by an insurance company. -/
  technicalTotalLoss : Bool := false
  deriving DecidableEq, Repr

/-- Art. 24(4): the missing parts that count, a documented battery being disregarded. -/
def Delivery.chargeableMissing (d : Delivery) : List EssentialPart :=
  d.missing.filter (fun p => !(p == .evBattery && d.batteryDocumented))

/-- Art. 24(2), (4), (5): delivery is free of charge for the last owner. -/
def Delivery.freeOfCharge (d : Delivery) : Bool :=
  !d.wasteAdded && (d.technicalTotalLoss || d.chargeableMissing.isEmpty)

/-- Art. 24(2): added waste always allows a charge. -/
theorem wasteAdded_not_free (d : Delivery) (h : d.wasteAdded = true) :
    d.freeOfCharge = false := by
  simp [Delivery.freeOfCharge, h]

/-- Art. 24(2): a complete vehicle without added waste is delivered free of charge. -/
theorem complete_free (d : Delivery) (h1 : d.missing = []) (h2 : d.wasteAdded = false) :
    d.freeOfCharge = true := by
  simp [Delivery.freeOfCharge, Delivery.chargeableMissing, h1, h2]

/-- Art. 25(1) and Art. 15(3): who issues certificates of destruction. -/
inductive Issuer where
  /-- Art. 3(16): an authorised treatment facility. -/
  | authorisedTreatmentFacility
  /-- Art. 3(38): a collection point, which only issues a receipt (Art. 23(6)). -/
  | collectionPoint
  /-- Anyone else, such as a dealer or producer. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 25(1) and Art. 15(3): a certificate is validly issued only by an authorised treatment
    facility whose permit indicates the competence or whose Member State provides it by law. -/
def mayIssueCertificate (i : Issuer) (permitCompetence nationalLawCompetence : Bool) : Bool :=
  i == .authorisedTreatmentFacility && (permitCompetence || nationalLawCompetence)

/-- Art. 25(1) compared with Art. 5(3) of Directive 2000/53/EC: under the Directive a registered
    collector guaranteeing transfer could issue a certificate on behalf of a treatment facility;
    under the Regulation a collection point never can. -/
theorem collector_loses_certificate :
    EuLaw.Environment.EndOfLifeVehicles.Certificate.validlyIssued
        ⟨.collector, true, true, true⟩ = true ∧
      mayIssueCertificate .collectionPoint true true = false := by
  decide

/-- Art. 25(4): the registration of an end-of-life vehicle is cancelled only after the
    certificate of destruction is received. -/
def mayCancelRegistration (certificateReceived : Bool) : Bool := certificateReceived

/-- Art. 25(5): a validly issued certificate is recognised in all other Member States. -/
def recognisedElsewhere (validlyIssued : Bool) : Bool := validlyIssued

/-- Art. 26(2)(f): treatment within 12 months of delivery. -/
def treatmentDeadline (hol : List Date) (delivered : Date) : Date :=
  periodEndDate hol delivered (.months 12)

/-- Art. 28(1): depollution within 30 days of delivery, before further treatment. -/
def depollutionDeadline (hol : List Date) (delivered : Date) : Date :=
  periodEndDate hol delivered (.days 30)

/-! ## Targets and shipments (Arts. 33 to 35) -/

/-- Art. 33(1)(a): reuse and recovery, percent of average weight per vehicle (without batteries)
    and year. -/
def reuseRecoveryPct : Nat := 95

/-- Art. 33(1)(b): reuse and recycling. -/
def reuseRecyclingPct : Nat := 85

/-- Art. 33(2): plastic recycling. -/
def plasticRecyclingPct : Nat := 30

/-- Art. 33(1): the targets apply from 1 January 2030, per calendar year. -/
def targetsApplyInYear (y : Nat) : Bool := decide (2030 ≤ y)

/-- Art. 33(2): the plastic target applies from 1 January 2032. -/
def plasticTargetInYear (y : Nat) : Bool := decide (2032 ≤ y)

/-- Art. 33: compliance for a year. `data` excludes batteries; the plastic weights exclude what
    Art. 33(2), second subparagraph, excludes. -/
def meetsArt33 (y : Nat) (data : EuLaw.Environment.EndOfLifeVehicles.YearData)
    (plasticTotalKg plasticRecycledKg : Nat) : Bool :=
  (!targetsApplyInYear y ||
      (EuLaw.Environment.EndOfLifeVehicles.meetsRecovery reuseRecoveryPct data &&
        EuLaw.Environment.EndOfLifeVehicles.meetsRecycling reuseRecyclingPct data)) &&
    (!plasticTargetInYear y || decide (plasticRecyclingPct * plasticTotalKg ≤
      100 * plasticRecycledKg))

/-- Art. 33(1) and Art. 57(1)(d): in 2030 both Art. 7(2)(b) of Directive 2000/53/EC and Art. 33
    of the Regulation apply, with the same figures, so the overlap year raises no conflict. -/
theorem overlap_2030 :
    EuLaw.Environment.EndOfLifeVehicles.targetsForYear 2030 = some .from2015 ∧
      targetsApplyInYear 2030 = true ∧
      EuLaw.Environment.EndOfLifeVehicles.recoveryTargetPct .from2015 = reuseRecoveryPct ∧
      EuLaw.Environment.EndOfLifeVehicles.recyclingTargetPct .from2015 = reuseRecyclingPct := by
  decide

/-- Art. 35(2): treatment of a shipped end-of-life vehicle counts towards the targets if done in
    the Union, or outside it with documentary evidence approved by the competent authority of
    destination. -/
def countsTowardsTargets (treatedInUnion approvedEvidence : Bool) : Bool :=
  treatedInUnion || approvedEvidence

/-! ## Used vehicle or end-of-life vehicle (Art. 3(2), (33), Annex I, Arts. 36, 37) -/

/-- Annex I, Part A: criteria of irreparability. -/
structure PartA where
  /-- Point (a): cut into pieces or dismantled for reuse of parts. -/
  cut : Bool := false
  /-- Point (b): burnt until the engine or passenger compartment is completely destroyed. -/
  burnt : Bool := false
  /-- Point (c): submerged above the dashboard. -/
  submergedAboveDashboard : Bool := false
  /-- Point (d): a listed component can neither be repaired nor replaced. -/
  irreparableComponent : Bool := false
  /-- Point (e): irreversible defects of structural and safety components. -/
  irreversibleDefects : Bool := false
  /-- Point (f): handed over for treatment to a collection point or treatment facility. -/
  handedOverForTreatment : Bool := false
  /-- Point (g): declared a total technical loss by an insurance company. -/
  totalTechnicalLoss : Bool := false
  deriving DecidableEq, Repr

/-- Annex I, Part A: one criterion is met. -/
def PartA.any (a : PartA) : Bool :=
  a.cut || a.burnt || a.submergedAboveDashboard || a.irreparableComponent ||
    a.irreversibleDefects || a.handedOverForTreatment || a.totalTechnicalLoss

/-- Art. 3(2) and Annex I: the facts about a vehicle's condition. -/
structure Condition where
  /-- Annex I, Part A. -/
  partA : PartA := {}
  /-- Annex I, Part B: one or more indicative criteria (a) to (i) met. -/
  partB : Bool := false
  /-- Art. 3(2): waste under Directive 2008/98/EC (the holder discards it). -/
  discarded : Bool := false
  /-- Annex I: date of the technical assessment after a Part B finding. -/
  assessment : Option Date := none
  /-- Annex I: a roadworthiness certificate was obtained after the assessment. -/
  roadworthinessObtained : Bool := false
  /-- Annex I, last paragraph: exempted by the Member State of registration as subject to
      repair. -/
  exempted : Bool := false
  /-- Art. 3(33): registered in a Member State or a third country. -/
  registered : Bool := true
  deriving DecidableEq, Repr

/-- Annex I: the outcome of the assessment. -/
inductive Status where
  /-- Art. 3(2): an end-of-life vehicle. -/
  | elv
  /-- Not an end-of-life vehicle. -/
  | notElv
  /-- Annex I: a Part B criterion is met and the technical assessment is still to be made. -/
  | needsAssessment
  deriving DecidableEq, Repr

/-- Annex I: end of the five years after the technical assessment. -/
def assessmentExpiry (hol : List Date) (assessed : Date) : Date :=
  periodEndDate hol assessed (.years 5)

/-- Art. 3(2) and Annex I: the status of a vehicle on a date. -/
def status (hol : List Date) (c : Condition) (asOf : Date) : Status :=
  if c.discarded then .elv
  else if c.exempted then .notElv
  else if c.partA.any then .elv
  else if c.partB then
    match c.assessment with
    | none => .needsAssessment
    | some a =>
        if c.roadworthinessObtained || decide (asOf ≤ assessmentExpiry hol a) then .notElv
        else .elv
  else .notElv

/-- Art. 3(33): a used vehicle is a registered vehicle that is not an end-of-life vehicle. -/
def isUsedVehicle (hol : List Date) (c : Condition) (asOf : Date) : Bool :=
  c.registered && status hol c asOf == .notElv

/-- Annex I, Part A(f): a vehicle handed over to a treatment facility is an end-of-life vehicle
    unless the Member State has exempted it. -/
theorem handedOver_elv (hol : List Date) (c : Condition) (d : Date)
    (h : c.partA.handedOverForTreatment = true) (he : c.exempted = false) :
    status hol c d = .elv := by
  unfold status PartA.any
  cases c.discarded <;> simp [h, he]

/-- Art. 36: a transfer of ownership of a used vehicle within the Union. -/
structure Transfer where
  /-- Art. 36(1): the seller is an economic operator (Art. 3(35)). -/
  sellerIsEconomicOperator : Bool
  /-- Art. 36(2)(a): declared a total economic loss by an insurance company. -/
  totalEconomicLoss : Bool := false
  /-- Art. 36(2)(b): concluded entirely online without physical handover. -/
  onlineWithoutHandover : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 36(1) and 37(2): the documents accepted. -/
inductive Evidence where
  /-- A valid roadworthiness certificate (Directive 2014/45/EU). -/
  | roadworthiness
  /-- An assessment under Annex I by an independent automotive expert. -/
  | annexIAssessment
  /-- No documentation. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 36(1), (2): documentation is required for the transfer. -/
def documentationRequired (t : Transfer) : Bool :=
  t.sellerIsEconomicOperator || t.totalEconomicLoss || t.onlineWithoutHandover

/-- Arts. 36 and 37(2): the transfer complies. -/
def transferCompliant (t : Transfer) (e : Evidence) : Bool :=
  !documentationRequired t || e != .none

/-- Art. 36(2): a private sale with handover of an undamaged car needs no documentation. -/
theorem private_sale_free (e : Evidence) :
    transferCompliant ⟨false, false, false⟩ e = true := by
  cases e <;> decide

/-! ## Export of used vehicles (Arts. 39, 42 to 44) -/

/-- Art. 39(1) with Art. 2: whether the export chapter governs the vehicle on a date. -/
def exportChapterApplies (v : Vehicle) (d : Date) : Bool :=
  provisionApplies v false (.art 39) d && decide (exportControlsFrom ≤ d)

/-- Art. 39(3): the export conditions. -/
def mayBeExported (st : Status) (roadworthyAtDeclaration specialCulturalInterest : Bool) :
    Bool :=
  st == .notElv && (roadworthyAtDeclaration || specialCulturalInterest)

/-- Art. 39(3)(a): an end-of-life vehicle is never exported as a used vehicle. -/
theorem elv_not_exported (r s : Bool) : mayBeExported .elv r s = false := by
  cases r <;> cases s <;> decide

/-- Art. 39(6): no entry in the declarant's records and no self-assessment. -/
def simplificationsAvailable : Bool := false

/-- Arts. 42 to 44: a suspended release for export. -/
structure Suspension where
  /-- Art. 42(1): day the release was suspended. -/
  suspendedOn : Date
  /-- Art. 43(1)(a): day the competent authority asked to maintain the suspension, if it did. -/
  maintainRequestedOn : Option Date := none
  /-- Art. 43(1)(b): the competent authority approved the release. -/
  approved : Bool := false
  /-- Art. 44(1): the competent authority concluded non-compliance. -/
  nonCompliant : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 42 to 44: the customs outcome. -/
inductive Outcome where
  /-- Art. 43(1): released (other formalities assumed fulfilled). -/
  | released
  /-- Art. 42(1): still suspended. -/
  | suspended
  /-- Art. 44(2): not released. -/
  | refused
  deriving DecidableEq, Repr

/-- Art. 43(1)(a): day number of the last of the four working days. -/
def maintainWindowEnd (hol : List Date) (s : Suspension) : Nat :=
  workingDaysPeriodEnd hol s.suspendedOn 4

/-- Arts. 42 to 44: the outcome on a day. -/
def outcome (hol : List Date) (s : Suspension) (today : Date) : Outcome :=
  if s.nonCompliant then .refused
  else if s.approved then .released
  else
    let timelyRequest := match s.maintainRequestedOn with
      | some r => decide (r.toDays ≤ maintainWindowEnd hol s)
      | none => false
    if timelyRequest then .suspended
    else if maintainWindowEnd hol s < today.toDays then .released
    else .suspended

/-- Art. 44: a finding of non-compliance always prevents release. -/
theorem nonCompliant_refused (hol : List Date) (s : Suspension) (d : Date)
    (h : s.nonCompliant = true) : outcome hol s d = .refused := by
  simp [outcome, h]

end EuLaw.Environment.VehicleCircularity2026
