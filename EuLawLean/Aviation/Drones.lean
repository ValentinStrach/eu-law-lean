import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Transport.EASA

/-!
# Implementing Regulation (EU) 2019/947: operation of unmanned aircraft systems

Source: Commission Implementing Regulation (EU) 2019/947 of 24 May 2019 on the rules and
procedures for the operation of unmanned aircraft systems, OJ L 152, 11.6.2019, p. 45, ELI
<http://data.europa.eu/eli/reg_impl/2019/947/oj>, CELEX 32019R0947.

Version used: the CELLAR consolidated version 02019R0947-20250501, which incorporates
Implementing Regulations (EU) 2020/639 (standard scenarios STS-01 and STS-02), 2020/746 and
2021/1166 (postponed dates), 2022/425 (transition of national declarations), the corrigendum
Regulation 2022/525 (other language versions) and Implementing Regulation (EU) 2024/1110
(certified unmanned aircraft in the 'specific' category, Arts. 7(2a) and 12(2)(b), UAS.SPEC.100).
CELLAR records no amending act after 2024/1110 of 10 April 2024, so the consolidated text is the
law applicable in December 2026. Pending proposals were not checked against their text; none is
modelled. CELLAR links no judgment of the Court of Justice to this Regulation and none is cited.

The module reuses `EuLaw.Time` (dates, `addMonths`), `entryIntoForce` of the Official Journal
module and the unmanned aircraft part of the EASA Basic Regulation 2018/1139
(`EuLaw.Transport.EASA`): this Regulation is the implementing act of its Art. 57, and Art. 14(5)
is compared with Annex IX point 4.2 (`EASA.operatorRegistrationRequired`). The classes C0 to C6
are defined by Delegated Regulation (EU) 2019/945, not modelled in the library: the class mark,
its compliance, and the certification of a UAS under Art. 40 of 2019/945 are inputs.

Units: masses in grams, distances and heights in metres, speeds in decimetres per second,
energy in joules, characteristic dimensions in centimetres.

## Checked figures and rules

* Art. 2: definitions used (VLOS, follow-me mode, privately built UAS, MTOM, controlled ground
  area, unmanned sailplane, uninvolved persons, assemblies of people, dangerous goods).
* Art. 3: open (no prior authorisation or declaration), specific (operational authorisation under
  Art. 12, an Art. 16 authorisation, or a declaration under Art. 5(5)), certified (certification
  of the UAS and of the operator, licensing of the pilot where applicable).
* Art. 4(1): (a) a class of 2019/945, privately built, or Art. 20; (b) MTOM below 25 kg;
  (c) safe distance from people, never over assemblies of people; (d) VLOS except follow-me mode
  or an unmanned aircraft observer; (e) within 120 m of the closest point of the surface of the
  earth, except over an obstacle (UAS.OPEN.010(3): within 50 m of an artificial obstacle taller
  than 105 m, up to 15 m above it at the request of its responsible entity; UAS.OPEN.010(4):
  sailplanes below 10 kg at most 120 m above the remote pilot); (f) no dangerous goods, no
  dropping of material. Art. 4(2): three subcategories.
* Annex, UAS.OPEN.020 (A1): aircraft (5)(a) privately built below 250 g and below 19 m/s, (b)
  Art. 20(a), (c) class C0, (d) class C1 with active direct remote identification and
  geo-awareness; no overflight of assemblies; with a C1, the pilot reasonably expects no
  uninvolved person to be overflown; follow-me up to 50 m; C1 pilots pass the online examination
  of 40 questions with at least 75 %.
* UAS.OPEN.030 (A2): no overflight of uninvolved persons, at least 30 m horizontally, down to
  5 m with an active low-speed mode after evaluating weather, performance and segregation; a
  certificate of remote pilot competency obtained in order (online examination, self-practical
  training, additional examination of at least 30 questions with at least 75 %); class C2 with
  remote identification and geo-awareness.
* UAS.OPEN.040 (A3): no uninvolved person endangered, at least 150 m from residential,
  commercial, industrial or recreational areas, online examination; privately built below 25 kg,
  Art. 20(b), C2 or C3 with remote identification and geo-awareness, or C4.
* UAS.OPEN.060(2)(g): green flashing light at night (from 1 July 2022, Art. 23(3)).
* UAS.OPEN.070: online competency and A2 certificate valid five years; revalidation within
  validity by demonstration or refresher training, after expiry only by demonstration.
* Art. 5(1): any unmet requirement of Art. 4 or Part A leads to the specific category and an
  operational authorisation from the Member State of registration; Art. 5(2), (3): risk
  assessment, authorisation when risks are adequately mitigated; Art. 5(4): single operation or
  LUC; Art. 5(5): declaration under a standard scenario (applies from 1 January 2024,
  Art. 23(2)), procedure of Art. 12(5); Art. 5(6): no authorisation or declaration for LUC
  holders with the privilege (UAS.LUC.060) and for Art. 16 model clubs.
* Art. 6(1): certified UAS (Art. 40(1)(a) to (c) of 2019/945) and over assemblies of people,
  transport of people, or dangerous goods with high risk for third parties; Art. 6(2): the
  authority considers certification necessary on the Art. 11 risk assessment.
* Art. 7(2a) and Art. 12(2)(b) (2024/1110): certificate of airworthiness or restricted
  certificate, noise certificate where 21.B.85 applies, or approved flight conditions.
* Art. 9: minimum age 16 in the open and specific categories; none for A1 with a C0 toy, for
  privately built UAS below 250 g, or under direct supervision; national lowering by up to 4
  years (open) or 2 years (specific), valid only in that Member State (Art. 9(4)); a different age
  for model clubs (Art. 9(5)).
* Art. 10: airworthiness rules of the delegated acts except for privately built UAS, Art. 16
  operations and Art. 20 UAS.
* Art. 12(2), (3), (5): grant conditions, refusal with reasons, confirmation of receipt and
  completeness of a declaration (UAS.SPEC.020(2) to (4)); UAS.SPEC.040(1).
* Art. 13: cross-border operations: application and confirmation (authorisation), copies
  (declaration), terms of approval and locations (LUC).
* Art. 14(5): registration in the open category for MTOM of 250 g or more, or kinetic energy
  above 80 J, or a sensor able to capture personal data unless a toy (Directive 2009/48/EC);
  always in the specific category. Art. 14(6): one Member State (residence or principal place of
  business). Art. 14(8): display of the registration number.
* Art. 15(1), (2): geographical zones (prohibition, conditions, prior flight authorisation,
  classes, remote identification, geo-awareness; exemptions from open requirements).
* Art. 16(3): model club authorisations limited to the territory of the issuing Member State.
* Art. 20: UAS types not complying with 2019/945, not privately built, placed on the market before
  1 January 2024: A1 below 250 g, A3 below 25 kg.
* Art. 21: national authorisations, certificates and declarations valid until 1 January 2022;
  model clubs under national rules until 1 January 2023.
* Art. 22: until 31 December 2023, non-class UAS in the open category: below 500 g within
  UAS.OPEN.020(1), below 2 kg at 50 m horizontally from people, below 25 kg within
  UAS.OPEN.040(1) and (2).
* Art. 23: entry into force on the twentieth day after publication (1 July 2019), application
  from 31 December 2020, Art. 5(5) from 1 January 2024, UAS.OPEN.060(2)(g) and
  UAS.SPEC.050(1)(l)(i) from 1 July 2022, UAS.SPEC.050(1)(l)(ii) from 1 January 2024, national
  scenario declarations accepted until 31 December 2023 and invalid from 1 January 2026,
  Art. 15(3) from 1 January 2022.
* Annex Part B: UAS.SPEC.020(1) envelope of declarable operations (characteristic dimension up to
  3 m or 1 m, VLOS or BVLOS, below 120 m, airspace), UAS.SPEC.070 (no transfer), UAS.SPEC.080
  (validity while compliant), UAS.SPEC.085 (declaration: 2 years, loss of completeness).
* Annex Part C: UAS.LUC.060 privileges, UAS.LUC.075 transfer only on an approved change of
  ownership, UAS.LUC.080 unlimited duration.
* Appendix 1: STS-01 (VLOS, controlled ground area, contingency area at least 10 m, ground risk
  buffer table 10/20 m up to 30 m height, 15/30 m up to 60 m, 20/45 m up to 90 m, 25/60 m up to
  120 m for MTOM up to or above 10 kg; tethered: tether length plus 5 m; ground speed below
  5 m/s; class C5 with remote identification); STS-02 (sparsely populated controlled ground area,
  flight visibility above 5 km, at most 1 km from the pilot without airspace observers, 2 km with
  them, observers within 1 km of the aircraft and of the pilot, class C6 with flight geography
  containment and remote identification); operational volume at most 30 m above the height
  limit; certificate of theoretical knowledge valid five years.

## Assumptions

1. The class mark and compliance with the class (2019/945) are one input (`Provenance`); a C3
   with the accessories kit of STS-01 is not modelled (only C5).
2. "Within 120 metres", "within a horizontal distance of 50 metres", "up to a distance of 50
   metres": inclusive bounds; "less than", "below": strict; "at least": inclusive.
3. Classification follows Art. 5(1) literally: a failed requirement of Art. 4 or of
   UAS.OPEN.010 to UAS.OPEN.040 (including pilot competency) means the specific category; the
   duties of UAS.OPEN.050 and UAS.OPEN.060 and the minimum age of Art. 9 are obligations, not
   classifiers.
4. Art. 6(1) is checked before the open category; Art. 6(2) (risk assessment of Art. 11) only for
   an operation outside the open category. An uncertified UAS over an assembly of people falls in
   the specific category.
5. Art. 4(1)(d) allows follow-me mode and unmanned aircraft observers in every subcategory;
   UAS.OPEN.020(3) caps follow-me at 50 m in A1 only.
6. Five-year (UAS.OPEN.070, STS) and two-year (UAS.SPEC.085) periods run from the issue date and
   include the anniversary day (Regulation 1182/71 style), using `Date.addMonths`.
7. "Until 1 January 2022" (Art. 21(1)) and "until 1 January 2023" (Art. 21(3)) exclude that day;
   "until 31 December 2023" (Arts. 22 and 23(4)) includes it.
8. The steps of UAS.OPEN.030(2) may happen on the same day ("in the order indicated").
9. Art. 22 uses the MTOM for the "take-off mass", and one input for the national or equivalent
   competency of each limb.
10. The STS-01 buffer table has no row above 120 m: no buffer is fixed (`none`).
11. Art. 14(5) does not mention the certified category; Art. 14(1) and (7) and the certification
    of the operator (Art. 3(c)) are read as requiring registration there too.
12. The two-year validity of a declaration runs from the confirmation of receipt and completeness.
-/

namespace EuLaw.Aviation.Drones

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Art. 23: dates -/

/-- Art. 23(1): publication in the Official Journal (OJ L 152, 11.6.2019). -/
def published : Date := ⟨2019, 6, 11⟩

/-- Art. 23(1): entry into force, the twentieth day following publication. -/
def inForce : Date := ⟨2019, 7, 1⟩

/-- Art. 23(1): the twentieth day after 11 June 2019 is 1 July 2019. -/
theorem art23_inForce : entryIntoForce published none = inForce := by decide

/-- Art. 23(1), second subparagraph: the Regulation applies from 31 December 2020. -/
def appliesFrom : Date := ⟨2020, 12, 31⟩

/-- Art. 23(2): Art. 5(5) (declarations under standard scenarios) applies from 1 January 2024. -/
def declarationsFrom : Date := ⟨2024, 1, 1⟩

/-- Art. 23(3): UAS.OPEN.060(2)(g) and UAS.SPEC.050(1)(l)(i) (green light) from 1 July 2022. -/
def greenLightFrom : Date := ⟨2022, 7, 1⟩

/-- Art. 23(3): UAS.SPEC.050(1)(l)(ii) (remote identification in the specific category) from
    1 January 2024. -/
def specificRemoteIdFrom : Date := ⟨2024, 1, 1⟩

/-- Art. 23(4): last day on which Member States may accept declarations based on national
    standard scenarios (Assumption 7). -/
def nationalScenarioLastDay : Date := ⟨2023, 12, 31⟩

/-- Art. 23(4), second subparagraph: those declarations cease to be valid from 1 January 2026. -/
def nationalDeclarationsCease : Date := ⟨2026, 1, 1⟩

/-- Art. 23(5): Art. 15(3) (publication of geographical zones) applies from 1 January 2022. -/
def zonePublicationFrom : Date := ⟨2022, 1, 1⟩

/-- Art. 20: placing on the market before this date. -/
def legacyMarketCutoff : Date := ⟨2024, 1, 1⟩

/-- Art. 22: the transitional period ends on 31 December 2023 (included). -/
def art22LastDay : Date := ⟨2023, 12, 31⟩

/-- Art. 21(1): national authorisations, certificates and declarations valid until 1 January
    2022 (excluded, Assumption 7). -/
def nationalDocumentsEnd : Date := ⟨2022, 1, 1⟩

/-- Art. 21(3): model clubs under national rules until 1 January 2023 (excluded). -/
def clubsNationalRulesEnd : Date := ⟨2023, 1, 1⟩

/-- Art. 23: the Regulation applies on a date. -/
def applies (d : Date) : Bool := decide (appliesFrom ≤ d)

/-- Art. 23(1) to (5): the dates are in chronological order. -/
theorem art23_dates_ordered :
    inForce < appliesFrom ∧ appliesFrom < zonePublicationFrom ∧
    zonePublicationFrom < greenLightFrom ∧ greenLightFrom < declarationsFrom ∧
    nationalScenarioLastDay < declarationsFrom ∧ declarationsFrom < nationalDeclarationsCease := by
  decide

/-- Art. 21(1): a national authorisation, certificate or declaration is still valid. -/
def nationalDocumentValid (d : Date) : Bool := decide (d < nationalDocumentsEnd)

/-- Art. 21(3): model club operations may continue under national rules without an Art. 16
    authorisation. -/
def clubsUnderNationalRules (d : Date) : Bool := decide (d < clubsNationalRulesEnd)

/-! ## Art. 2 and 2019/945: the unmanned aircraft -/

/-- The classes of Delegated Regulation 2019/945 referred to in Part A (C0 to C4) and
    Appendix 1 (C5, C6) of the Annex. -/
inductive UASClass where
  | c0 | c1 | c2 | c3 | c4 | c5 | c6
  deriving DecidableEq, Repr

/-- Art. 4(1)(a): how the UAS qualifies for the open category (Assumption 1). -/
inductive Provenance where
  /-- Marked with a class of 2019/945 and complying with it. -/
  | classMarked (c : UASClass)
  /-- Art. 2(16): privately built UAS. -/
  | privatelyBuilt
  /-- Art. 20: a UAS type not complying with 2019/945, not privately built, with its date of
      placing on the market. -/
  | legacy (placedOnMarket : Date)
  deriving DecidableEq, Repr

/-- An unmanned aircraft (Art. 2(1)) with the data used by Arts. 4, 9, 14 and the Annex. -/
structure Aircraft where
  /-- Art. 4(1)(a): class, privately built or Art. 20. -/
  provenance : Provenance
  /-- Art. 2(22): maximum take-off mass, grams. -/
  mtomGrams : Nat
  /-- UAS.OPEN.020(5)(a): maximum operating speed, decimetres per second. -/
  maxSpeedDmps : Nat := 0
  /-- Art. 14(5)(a)(i): kinetic energy transferable to a human on impact, joules. -/
  kineticEnergyJ : Nat := 0
  /-- Art. 14(5)(a)(ii): sensor able to capture personal data. -/
  personalDataSensor : Bool := false
  /-- Arts. 9(2)(a) and 14(5)(a)(ii): a toy within Directive 2009/48/EC. -/
  toy : Bool := false
  /-- Art. 2(13): active and updated direct remote identification. -/
  remoteId : Bool := false
  /-- Art. 2(15): active and updated geo-awareness. -/
  geoAwareness : Bool := false
  /-- UAS.OPEN.030(1): active low-speed mode. -/
  lowSpeedMode : Bool := false
  /-- Art. 2(23): unmanned sailplane. -/
  sailplane : Bool := false
  deriving Repr

/-- Annex: the aircraft is marked with class `c`. -/
def Aircraft.isClass (a : Aircraft) (c : UASClass) : Bool := a.provenance == .classMarked c

/-- Art. 2(16): the UAS is privately built. -/
def Aircraft.isPrivatelyBuilt (a : Aircraft) : Bool := a.provenance == .privatelyBuilt

/-- Art. 20: a non-class UAS type placed on the market before 1 January 2024. -/
def Aircraft.legacyBefore (a : Aircraft) : Bool :=
  match a.provenance with
  | .legacy d => decide (d < legacyMarketCutoff)
  | _ => false

/-- Art. 22: the UAS does not comply with Parts 1 to 5 of the Annex to 2019/945 (C0 to C4). -/
def Aircraft.nonClassOpen (a : Aircraft) : Bool :=
  !(a.isClass .c0 || a.isClass .c1 || a.isClass .c2 || a.isClass .c3 || a.isClass .c4)

/-- Annex, UAS.OPEN.020(5)(d), UAS.OPEN.030(3), UAS.OPEN.040(4)(c), (d): remote identification and
    geo-awareness both active and updated. -/
def Aircraft.ridGeo (a : Aircraft) : Bool := a.remoteId && a.geoAwareness

/-- Art. 10: the airworthiness rules of the delegated acts (2019/945) apply, unless the UAS is
    privately built, used in Art. 16 operations or meets Art. 20. -/
def art10Applies (a : Aircraft) (modelClub : Bool) : Bool :=
  !a.isPrivatelyBuilt && !modelClub && !a.legacyBefore

/-! ## Art. 4(1)(e) and UAS.OPEN.010: height -/

/-- Annex, UAS.OPEN.010(3): an artificial obstacle near the flight. -/
structure Obstacle where
  /-- Height of the obstacle, metres. -/
  heightM : Nat
  /-- Horizontal distance of the aircraft from the obstacle, metres. -/
  horizontalDistanceM : Nat
  /-- Request of the entity responsible for the obstacle. -/
  requested : Bool
  deriving Repr

/-- Annex, UAS.OPEN.010(3), UAS.STS-01.010(2), UAS.STS-02.010(2): within 50 m of an artificial
    obstacle taller than 105 m, at its responsible entity's request. -/
def Obstacle.raises (o : Obstacle) : Bool :=
  decide (105 < o.heightM) && decide (o.horizontalDistanceM ≤ 50) && o.requested

/-- Art. 4(1)(e), UAS.OPEN.010(2), (3), UAS.STS-01.010(1), (2): 120 m, or 15 m above a raising
    obstacle. -/
def heightLimitM : Option Obstacle → Nat
  | some o => if o.raises then o.heightM + 15 else 120
  | none => 120

/-- Art. 4(1)(e): the limit is never below 120 m. -/
theorem heightLimit_ge (o : Option Obstacle) : 120 ≤ heightLimitM o := by
  cases o with
  | none => exact Nat.le_refl _
  | some ob =>
    unfold heightLimitM
    by_cases h : ob.raises = true
    · simp only [h, ite_true]
      simp only [Obstacle.raises, Bool.and_eq_true, decide_eq_true_eq] at h
      omega
    · simp only [h]
      exact Nat.le_refl _

/-! ## The operation and the remote pilot -/

/-- A UAS operation (Art. 2) with the data used by Arts. 4 to 6 and Part A of the Annex. -/
structure Operation where
  /-- The unmanned aircraft. -/
  aircraft : Aircraft
  /-- Art. 4(1)(c), Art. 6(1)(b)(i): flown over assemblies of people (Art. 2(3)). -/
  overAssembly : Bool := false
  /-- Art. 4(1)(c): kept at a safe distance from people. -/
  safeDistanceFromPeople : Bool := true
  /-- Art. 4(1)(d), Art. 2(7): visual line of sight. -/
  vlos : Bool := true
  /-- Art. 4(1)(d), Art. 2(14): follow-me mode active. -/
  followMe : Bool := false
  /-- UAS.OPEN.020(3): distance from the remote pilot in follow-me mode, metres. -/
  followMeDistanceM : Nat := 0
  /-- Art. 4(1)(d), Art. 2(24): an unmanned aircraft observer assists. -/
  uaObserver : Bool := false
  /-- Art. 4(1)(e): maximum height from the closest point of the surface of the earth, metres. -/
  heightM : Nat
  /-- UAS.OPEN.010(4): maximum height above the remote pilot (sailplanes), metres. -/
  heightAbovePilotM : Nat := 0
  /-- UAS.OPEN.010(3): an artificial obstacle nearby. -/
  obstacle : Option Obstacle := none
  /-- Art. 4(1)(f), Art. 2(11): dangerous goods carried. -/
  dangerousGoods : Bool := false
  /-- Art. 6(1)(b)(iii): dangerous goods that may result in high risk for third parties. -/
  dangerousGoodsHighRisk : Bool := false
  /-- Art. 4(1)(f): material dropped. -/
  dropsMaterial : Bool := false
  /-- Art. 6(1)(b)(ii): transport of people. -/
  transportsPeople : Bool := false
  /-- UAS.OPEN.020(1), UAS.OPEN.030(1): uninvolved persons (Art. 2(18)) are overflown. -/
  overfliesUninvolved : Bool := false
  /-- UAS.OPEN.020(1): the pilot reasonably expects no uninvolved person to be overflown. -/
  expectsNoUninvolvedOverflown : Bool := true
  /-- UAS.OPEN.030(1), Art. 22(b): horizontal distance from uninvolved persons, metres. -/
  distanceUninvolvedM : Nat := 0
  /-- UAS.OPEN.030(1)(a) to (c): the pilot evaluated weather, performance and segregation. -/
  lowSpeedEvaluation : Bool := false
  /-- UAS.OPEN.040(1): no uninvolved person endangered within the range. -/
  noUninvolvedEndangered : Bool := false
  /-- UAS.OPEN.040(2): horizontal distance from residential, commercial, industrial or
      recreational areas, metres. -/
  distanceAreasM : Nat := 0
  deriving Repr

/-- Annex, A remote pilot, with the dates on which competencies were obtained. -/
structure Pilot where
  /-- Art. 9: age in completed years. -/
  ageYears : Nat
  /-- UAS.OPEN.020(4)(a), 030(2), 040(3): familiar with the manufacturer's instructions. -/
  familiar : Bool := true
  /-- UAS.OPEN.020(4)(b): online training and examination passed (date). -/
  onlineCompetency : Option Date := none
  /-- UAS.OPEN.030(2): certificate of remote pilot competency (date). -/
  a2Certificate : Option Date := none
  /-- Art. 22: competency set by the Member State or equivalent, for the transitional limbs. -/
  transitionalCompetency : Bool := false
  /-- Art. 9(2)(c): direct supervision by a remote pilot complying with Arts. 8 and 9(1). -/
  directSupervision : Bool := false
  deriving Repr

/-- Annex, UAS.OPEN.070(1), UAS.STS-01.020(3): a competency issued on `issued` is valid on
    `d` for five years, the anniversary included (Assumption 6). -/
def validFiveYears (issued : Option Date) (d : Date) : Bool :=
  match issued with
  | some i => decide (i ≤ d) && decide (d ≤ i.addMonths 60)
  | none => false

/-- Annex, UAS.OPEN.070: nothing is valid before it is issued. -/
theorem validFiveYears_before (i d : Date) (h : d < i) : validFiveYears (some i) d = false := by
  have : ¬ i ≤ d := Nat.not_le.mpr h
  simp [validFiveYears, this]

/-- Annex, UAS.OPEN.070(2) and (3): the means of revalidation. -/
inductive Revalidation where
  /-- Demonstration of competencies (an examination). -/
  | demonstration
  /-- Refresher training. -/
  | refresher
  deriving DecidableEq, Repr

/-- Annex, UAS.OPEN.070(2), (3): within validity, demonstration or refresher; after expiry, only
    demonstration. -/
def revalidationAccepted (issued d : Date) (r : Revalidation) : Bool :=
  if validFiveYears (some issued) d then true else r == .demonstration

/-- Annex, UAS.OPEN.070(3): after expiry, refresher training is not enough. -/
theorem refresher_after_expiry (i d : Date) (h : validFiveYears (some i) d = false) :
    revalidationAccepted i d .refresher = false := by
  simp [revalidationAccepted, h]

/-! ## Examinations (UAS.OPEN.020(4)(b), UAS.OPEN.030(2)(c)) -/

/-- Annex, UAS.OPEN.020(4)(b), 030(2)(c): at least 75 % of the overall marks. -/
def passMark (correct questions : Nat) : Bool :=
  decide (correct ≤ questions) && decide (75 * questions ≤ 100 * correct)

/-- Annex, UAS.OPEN.020(4)(b): the online examination has 40 multiple-choice questions. -/
def onlineExamPassed (correct questions : Nat) : Bool :=
  questions == 40 && passMark correct questions

/-- Annex, UAS.OPEN.030(2)(c): the additional A2 examination has at least 30 questions. -/
def a2ExamPassed (correct questions : Nat) : Bool :=
  decide (30 ≤ questions) && passMark correct questions

/-- Annex, UAS.OPEN.020(4)(b): 30 correct answers out of 40 is the pass mark. -/
theorem onlineExam_iff (c : Nat) : onlineExamPassed c 40 = true ↔ 30 ≤ c ∧ c ≤ 40 := by
  simp only [onlineExamPassed, passMark, Bool.and_eq_true, beq_self_eq_true, true_and,
    decide_eq_true_eq]
  omega

/-- Annex, UAS.OPEN.030(2): the steps towards the A2 certificate. -/
structure A2Path where
  /-- (a): online training and examination. -/
  onlineExam : Date
  /-- (b): self-practical training under A3 conditions. -/
  selfPractical : Date
  /-- (c): declaration of completion and additional examination. -/
  additionalExam : Date
  /-- (c): correct answers. -/
  correct : Nat
  /-- (c): questions. -/
  questions : Nat
  deriving Repr

/-- Annex, UAS.OPEN.030(2): the certificate is obtained after the steps, in the order indicated
    (Assumption 8). -/
def A2Path.obtainable (p : A2Path) : Bool :=
  decide (p.onlineExam ≤ p.selfPractical) && decide (p.selfPractical ≤ p.additionalExam) &&
  a2ExamPassed p.correct p.questions

/-! ## Part A: subcategories A1, A2, A3 -/

/-- Art. 4(2), UAS.OPEN.010(1): the three subcategories. -/
inductive Subcategory where
  | A1 | A2 | A3
  deriving DecidableEq, Repr

/-- Annex, UAS.OPEN.020(5): aircraft allowed in A1. -/
def a1Aircraft (a : Aircraft) : Bool :=
  (a.isPrivatelyBuilt && decide (a.mtomGrams < 250) && decide (a.maxSpeedDmps < 190)) ||
  (a.legacyBefore && decide (a.mtomGrams < 250)) ||
  a.isClass .c0 ||
  (a.isClass .c1 && a.ridGeo)

/-- Annex, UAS.OPEN.020(1) to (3): operational conditions of A1. -/
def a1Ops (o : Operation) : Bool :=
  !o.overAssembly &&
  (!o.aircraft.isClass .c1 || o.expectsNoUninvolvedOverflown) &&
  (!o.followMe || decide (o.followMeDistanceM ≤ 50))

/-- Annex, UAS.OPEN.020(4), UAS.OPEN.060(1)(a): A1 pilot; the online competency only for a C1. -/
def a1Pilot (a : Aircraft) (p : Pilot) (d : Date) : Bool :=
  p.familiar && (!a.isClass .c1 || validFiveYears p.onlineCompetency d)

/-- Annex, UAS.OPEN.030(1): 30 m, or 5 m with an active low-speed mode after evaluation. -/
def a2DistanceOk (lowSpeed evaluated : Bool) (dist : Nat) : Bool :=
  decide (30 ≤ dist) || (lowSpeed && evaluated && decide (5 ≤ dist))

/-- Annex, UAS.OPEN.030(1): operational conditions of A2. -/
def a2Ops (o : Operation) : Bool :=
  !o.overfliesUninvolved &&
  a2DistanceOk o.aircraft.lowSpeedMode o.lowSpeedEvaluation o.distanceUninvolvedM

/-- Annex, UAS.OPEN.030(3): aircraft allowed in A2. -/
def a2Aircraft (a : Aircraft) : Bool := a.isClass .c2 && a.ridGeo

/-- Annex, UAS.OPEN.030(2): A2 pilot. -/
def a2Pilot (p : Pilot) (d : Date) : Bool := p.familiar && validFiveYears p.a2Certificate d

/-- Annex, UAS.OPEN.040(4): aircraft allowed in A3 (no C0 or C1, see `c1_not_a3`). -/
def a3Aircraft (a : Aircraft) : Bool :=
  (a.isPrivatelyBuilt && decide (a.mtomGrams < 25000)) ||
  (a.legacyBefore && decide (a.mtomGrams < 25000)) ||
  (a.isClass .c2 && a.ridGeo) ||
  (a.isClass .c3 && a.ridGeo) ||
  a.isClass .c4

/-- Annex, UAS.OPEN.040(1), (2): operational conditions of A3. -/
def a3Ops (o : Operation) : Bool :=
  o.noUninvolvedEndangered && decide (150 ≤ o.distanceAreasM)

/-- Annex, UAS.OPEN.040(3): A3 pilot. -/
def a3Pilot (p : Pilot) (d : Date) : Bool := p.familiar && validFiveYears p.onlineCompetency d

/-- Annex, UAS.OPEN.020 to 040: the operation meets every condition of the subcategory. -/
def meets (s : Subcategory) (o : Operation) (p : Pilot) (d : Date) : Bool :=
  match s with
  | .A1 => a1Aircraft o.aircraft && a1Ops o && a1Pilot o.aircraft p d
  | .A2 => a2Aircraft o.aircraft && a2Ops o && a2Pilot p d
  | .A3 => a3Aircraft o.aircraft && a3Ops o && a3Pilot p d

/-- Art. 4(2): the subcategories whose conditions are met (they may overlap: a C2 qualifies for
    A2 and A3). -/
def subcategories (o : Operation) (p : Pilot) (d : Date) : List Subcategory :=
  [Subcategory.A1, .A2, .A3].filter (fun s => meets s o p d)

/-! ## Art. 4(1): the open category -/

/-- Art. 4(1)(a): class, privately built, or Art. 20 (placed on the market before 2024). -/
def art4_1a (a : Aircraft) : Bool :=
  match a.provenance with
  | .classMarked _ => true
  | .privatelyBuilt => true
  | .legacy d => decide (d < legacyMarketCutoff)

/-- Art. 4(1)(e), UAS.OPEN.010(2) to (4): height. -/
def heightOk (o : Operation) : Bool :=
  decide (o.heightM ≤ heightLimitM o.obstacle) ||
  (o.aircraft.sailplane && decide (o.aircraft.mtomGrams < 10000) &&
    decide (o.heightAbovePilotM ≤ 120))

/-- Art. 4(1)(b) to (f). -/
def art4_1rest (o : Operation) : Bool :=
  decide (o.aircraft.mtomGrams < 25000) &&
  o.safeDistanceFromPeople && !o.overAssembly &&
  (o.vlos || o.followMe || o.uaObserver) &&
  heightOk o &&
  !o.dangerousGoods && !o.dropsMaterial

/-- Art. 22: transitional use, until 31 December 2023, of non-class UAS in the open category:
    (a) below 500 g within UAS.OPEN.020(1); (b) below 2 kg at 50 m from people; (c) below 25 kg
    within UAS.OPEN.040(1) and (2) (Assumption 9). -/
def art22Path (o : Operation) (p : Pilot) (d : Date) : Bool :=
  decide (d ≤ art22LastDay) && o.aircraft.nonClassOpen && p.transitionalCompetency &&
  ((decide (o.aircraft.mtomGrams < 500) && !o.overAssembly && o.expectsNoUninvolvedOverflown) ||
   (decide (o.aircraft.mtomGrams < 2000) && decide (50 ≤ o.distanceUninvolvedM)) ||
   (decide (o.aircraft.mtomGrams < 25000) && a3Ops o))

/-- Art. 4(1) and Part A (with Arts. 20 and 22): the operation is in the open category. -/
def isOpen (o : Operation) (p : Pilot) (d : Date) : Bool :=
  art4_1rest o &&
  ((art4_1a o.aircraft && (meets .A1 o p d || meets .A2 o p d || meets .A3 o p d)) ||
   art22Path o p d)

/-- Art. 4(1)(b): every open operation is below 25 kg MTOM. -/
theorem open_below25kg (o : Operation) (p : Pilot) (d : Date) (h : isOpen o p d = true) :
    o.aircraft.mtomGrams < 25000 := by
  simp only [isOpen, art4_1rest, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.1.1.1.1.1

/-- Art. 4(1)(c) and (f): no open operation is over assemblies of people or carries dangerous
    goods. -/
theorem open_no_assembly_no_dg (o : Operation) (p : Pilot) (d : Date)
    (h : isOpen o p d = true) : o.overAssembly = false ∧ o.dangerousGoods = false := by
  simp only [isOpen, art4_1rest, Bool.and_eq_true, Bool.not_eq_true'] at h
  exact ⟨h.1.1.1.1.1.2, h.1.1.2⟩

/-- Art. 20: a non-class UAS placed on the market on or after 1 January 2024 is never in the
    open category once the Art. 22 period is over. -/
theorem legacy_late_not_open (o : Operation) (p : Pilot) (d placed : Date)
    (hp : o.aircraft.provenance = .legacy placed) (hc : legacyMarketCutoff ≤ placed)
    (hd : art22LastDay < d) : isOpen o p d = false := by
  have h1 : ¬ placed < legacyMarketCutoff := Nat.not_lt.mpr hc
  have h2 : ¬ d ≤ art22LastDay := Nat.not_le.mpr hd
  simp [isOpen, art4_1a, art22Path, hp, h1, h2]

/-- Annex, UAS.OPEN.040(4), counterexample: "any aircraft below 25 kg may fly in A3" fails; a C1
    is not listed (nor a C0). -/
theorem c1_not_a3 (a : Aircraft) (h : a.provenance = .classMarked .c1) : a3Aircraft a = false := by
  simp [a3Aircraft, Aircraft.isClass, Aircraft.isPrivatelyBuilt, Aircraft.legacyBefore, h]

/-- Annex, UAS.OPEN.030(1): at 30 m or more the A2 distance is always met. -/
theorem a2Distance_30 (l e : Bool) (dist : Nat) (h : 30 ≤ dist) : a2DistanceOk l e dist = true := by
  simp [a2DistanceOk, h]

/-- Annex, UAS.OPEN.030(1): never closer than 5 m. -/
theorem a2Distance_below5 (l e : Bool) (dist : Nat) (h : dist < 5) :
    a2DistanceOk l e dist = false := by
  have h1 : ¬ 30 ≤ dist := by omega
  have h2 : ¬ 5 ≤ dist := by omega
  simp [a2DistanceOk, h1, h2]

/-- Annex, UAS.OPEN.030(1): a greater distance never breaks the A2 rule. -/
theorem a2Distance_mono (l e : Bool) {x y : Nat} (hxy : x ≤ y) (h : a2DistanceOk l e x = true) :
    a2DistanceOk l e y = true := by
  simp only [a2DistanceOk, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  rcases h with h | ⟨⟨hl, he⟩, h5⟩
  · exact Or.inl (by omega)
  · exact Or.inr ⟨⟨hl, he⟩, by omega⟩

/-- Annex, UAS.OPEN.040(2): a greater distance from built-up areas never breaks the A3 rule. -/
theorem a3Ops_mono (o : Operation) (x : Nat) (hx : o.distanceAreasM ≤ x) (h : a3Ops o = true) :
    a3Ops { o with distanceAreasM := x } = true := by
  simp only [a3Ops, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, by omega⟩

/-- UAS.OPEN.060(2)(g), Art. 23(3): a green flashing light is required at night from 1 July
    2022; UAS.SPEC.050(1)(l)(i) likewise in the specific category. -/
def greenLightRequired (night : Bool) (d : Date) : Bool := night && decide (greenLightFrom ≤ d)

/-- UAS.SPEC.050(1)(l)(ii), Art. 23(3): remote identification on every aircraft in the specific
    category from 1 January 2024. -/
def specificRemoteIdRequired (d : Date) : Bool := decide (specificRemoteIdFrom ≤ d)

/-! ## Arts. 3, 5 and 6: categories -/

/-- Art. 3: the three categories of UAS operations. -/
inductive Category where
  | openCat | specific | certified
  deriving DecidableEq, Repr

/-- Art. 3: what is needed before operating. -/
inductive Prerequisite where
  /-- Art. 3(a): no prior authorisation or declaration. -/
  | none
  /-- Art. 3(b): operational authorisation, Art. 16 authorisation, or declaration. -/
  | authorisationOrDeclaration
  /-- Art. 3(c): certification of the UAS and the operator, pilot licence where applicable. -/
  | certification
  deriving DecidableEq, Repr

/-- Art. 3: the prerequisite of each category. -/
def Category.prerequisite : Category → Prerequisite
  | .openCat => .none
  | .specific => .authorisationOrDeclaration
  | .certified => .certification

/-- Art. 6(1): certified UAS (Art. 40(1)(a) to (c) of 2019/945, an input) and over assemblies of
    people, transport of people, or high-risk dangerous goods. -/
def art6_1 (o : Operation) (uasCertified : Bool) : Bool :=
  uasCertified && (o.overAssembly || o.transportsPeople || o.dangerousGoodsHighRisk)

/-- Arts. 4 to 6: the category (Assumptions 3 and 4). `authorityRequiresCertification` is the
    Art. 6(2) conclusion on the Art. 11 risk assessment. -/
def category (o : Operation) (p : Pilot) (d : Date) (uasCertified
    authorityRequiresCertification : Bool) : Category :=
  if art6_1 o uasCertified then .certified
  else if isOpen o p d then .openCat
  else if authorityRequiresCertification then .certified
  else .specific

/-- Art. 3(a): an open operation needs no authorisation or declaration. -/
theorem open_no_prerequisite : Category.openCat.prerequisite = .none := rfl

/-- Art. 6(1): conjunctive; without a certified UAS an operation over an assembly of people is in
    the specific category unless Art. 6(2) applies (Assumption 4). -/
theorem assembly_uncertified_specific (o : Operation) (p : Pilot) (d : Date)
    (ha : o.overAssembly = true) :
    category o p d false false = .specific := by
  have : isOpen o p d = false := by
    cases h : isOpen o p d
    · rfl
    · have := (open_no_assembly_no_dg o p d h).1
      rw [ha] at this
      exact absurd this (by decide)
  simp [category, art6_1, this]

/-- Arts. 4 and 6: an open operation is never caught by Art. 6(1)(b)(i) or (iii) when it does not
    transport people: Art. 4(1)(c) and (f) exclude assemblies and dangerous goods. -/
theorem open_not_art6_1 (o : Operation) (p : Pilot) (d : Date) (u : Bool)
    (h : isOpen o p d = true) (ht : o.transportsPeople = false)
    (hdg : o.dangerousGoods = false → o.dangerousGoodsHighRisk = false) :
    art6_1 o u = false := by
  have h1 := open_no_assembly_no_dg o p d h
  simp [art6_1, h1.1, ht, hdg h1.2]

/-- Arts. 4 to 6: an open operation without transport of people is classified as open. -/
theorem category_open (o : Operation) (p : Pilot) (d : Date) (u r : Bool)
    (h : isOpen o p d = true) (ht : o.transportsPeople = false)
    (hdg : o.dangerousGoods = false → o.dangerousGoodsHighRisk = false) :
    category o p d u r = .openCat := by
  simp [category, open_not_art6_1 o p d u h ht hdg, h]

/-- Art. 5(1): a heavy operation (25 kg or more) is never open. -/
theorem heavy_not_open (o : Operation) (p : Pilot) (d : Date) (u r : Bool)
    (hm : 25000 ≤ o.aircraft.mtomGrams) : category o p d u r ≠ .openCat := by
  have : isOpen o p d = false := by
    cases h : isOpen o p d
    · rfl
    · have := open_below25kg o p d h; omega
  by_cases h6 : art6_1 o u = true <;> by_cases hr : r = true <;> simp [category, h6, hr, this]

/-! ## Art. 5 and Part B: routes in the specific category -/

/-- Annex, Appendix 1: the standard scenarios. -/
inductive StandardScenario where
  /-- STS-01: VLOS over a controlled ground area in a populated environment. -/
  | sts01
  /-- STS-02: BVLOS with airspace observers over a controlled ground area in a sparsely
      populated environment. -/
  | sts02
  deriving DecidableEq, Repr

/-- Art. 5: the situation of the operator in the specific category. -/
structure SpecificInputs where
  /-- Art. 5(6)(a), UAS.LUC.060(2): LUC with the privilege to authorise its own operations. -/
  lucWithPrivilege : Bool := false
  /-- Art. 5(6)(b), Art. 16: operation in a model club holding an authorisation. -/
  modelClubAuthorised : Bool := false
  /-- Art. 5(5): the operation complies with a standard scenario. -/
  standardScenario : Option StandardScenario := none
  /-- Art. 23(4): a declaration under a national scenario accepted on this date. -/
  nationalDeclaration : Option Date := none
  deriving Repr

/-- Art. 5: how a specific operation is allowed. -/
inductive SpecificRoute where
  /-- Art. 5(6)(a): LUC holder, no authorisation or declaration. -/
  | luc
  /-- Art. 5(6)(b): model club authorisation (Art. 16). -/
  | modelClub
  /-- Art. 5(5): declaration under a standard scenario. -/
  | declaration
  /-- Art. 23(4): declaration under a national scenario. -/
  | nationalDeclaration
  /-- Arts. 5(1) to (4) and 12: operational authorisation. -/
  | authorisation
  deriving DecidableEq, Repr

/-- Art. 23(4): the national declaration was accepted by 31 December 2023 and the date is before
    1 January 2026. -/
def nationalDeclarationValid (accepted : Date) (d : Date) : Bool :=
  decide (accepted ≤ nationalScenarioLastDay) && decide (d < nationalDeclarationsCease)

/-- Arts. 5(1) to (6), 23(2) and 23(4): the route of a specific operation on a date. -/
def specificRoute (s : SpecificInputs) (d : Date) : SpecificRoute :=
  if s.lucWithPrivilege then .luc
  else if s.modelClubAuthorised then .modelClub
  else if s.standardScenario.isSome && decide (declarationsFrom ≤ d) then .declaration
  else match s.nationalDeclaration with
    | some a => if nationalDeclarationValid a d then .nationalDeclaration else .authorisation
    | none => .authorisation

/-- Art. 23(2): no declaration under Art. 5(5) before 1 January 2024. -/
theorem no_declaration_before_2024 (s : SpecificInputs) (d : Date) (h : d < declarationsFrom) :
    specificRoute s d ≠ .declaration := by
  have h1 : ¬ declarationsFrom ≤ d := Nat.not_le.mpr h
  unfold specificRoute
  split
  · simp
  · split
    · simp
    · simp only [h1, decide_false, Bool.and_false, Bool.false_eq_true, ite_false]
      split
      · split <;> simp
      · simp

/-- Art. 23(4): no national scenario declaration from 1 January 2026. -/
theorem no_national_declaration_2026 (s : SpecificInputs) (d : Date)
    (h : nationalDeclarationsCease ≤ d) : specificRoute s d ≠ .nationalDeclaration := by
  have h1 : ¬ d < nationalDeclarationsCease := Nat.not_lt.mpr h
  unfold specificRoute
  split
  · simp
  · split
    · simp
    · split
      · simp
      · split
        · simp [nationalDeclarationValid, h1]
        · simp

/-- Art. 5(6): an LUC holder with the privilege never needs an authorisation or a declaration. -/
theorem luc_first (s : SpecificInputs) (d : Date) (h : s.lucWithPrivilege = true) :
    specificRoute s d = .luc := by
  simp [specificRoute, h]

/-- Annex, UAS.SPEC.020(1): the envelope of operations that can be declared. -/
def spec020Envelope (dimCm : Nat) (vlos controlledGround overAssembly sparse : Bool)
    (heightM : Nat) (airspaceOk : Bool) : Bool :=
  ((vlos && controlledGround && !overAssembly && decide (dimCm ≤ 300)) ||
   (vlos && !overAssembly && decide (dimCm ≤ 100)) ||
   (!vlos && sparse && decide (dimCm ≤ 100)) ||
   (!vlos && controlledGround && decide (dimCm ≤ 300))) &&
  decide (heightM < 120) && airspaceOk

/-- Annex, UAS.SPEC.020(2): the content of a declaration. -/
structure Declaration where
  /-- (a): administrative information. -/
  adminInfo : Bool
  /-- (b): statement of compliance with point (1) and a standard scenario. -/
  statement : Bool
  /-- (c): commitment to the mitigation measures. -/
  commitment : Bool
  /-- (d): insurance confirmation, if required by Union or national law. -/
  insurance : Bool
  deriving Repr

/-- Art. 12(5)(a), UAS.SPEC.020(3): the authority checks that every element is present. -/
def Declaration.complete (x : Declaration) : Bool :=
  x.adminInfo && x.statement && x.commitment && x.insurance

/-- Art. 12(5)(b), UAS.SPEC.020(4): the operator may start once the confirmation of receipt and
    completeness is received. -/
def mayStartUnderDeclaration (x : Declaration) (confirmed : Bool) : Bool := x.complete && confirmed

/-- Annex, UAS.SPEC.085: the declaration lasts two years (Assumptions 6 and 12) and stops being
    complete on non-compliance found in oversight, a change of conditions, or refused access. -/
def declarationValid (confirmed d : Date) (nonCompliance changed accessRefused : Bool) : Bool :=
  decide (confirmed ≤ d) && decide (d ≤ confirmed.addMonths 24) &&
  !nonCompliance && !changed && !accessRefused

/-- Art. 12(2): the evaluation of an application for an operational authorisation. -/
structure Evaluation where
  /-- Art. 12(2)(a)(i): safety objectives take account of the risks. -/
  objectivesAccountForRisks : Bool
  /-- Art. 12(2)(a)(ii): mitigations adequate and sufficiently robust. -/
  mitigationsRobust : Bool
  /-- Art. 12(2)(b): the UAS is or will be certified under Art. 40(1)(d) of 2019/945. -/
  certifiedType : Bool := false
  /-- Art. 12(2)(b)(i), Art. 7(2a)(i): certificate of airworthiness or restricted certificate. -/
  airworthiness : Bool := false
  /-- Art. 12(2)(b)(i), Art. 7(2a)(ii): subject to point 21.B.85 of Regulation 748/2012. -/
  noiseSubject : Bool := false
  /-- Art. 12(2)(b)(i): noise certificate. -/
  noiseCertificate : Bool := false
  /-- Art. 12(2)(b)(ii): flight conditions approved under Subpart P of Part 21. -/
  flightConditions : Bool := false
  /-- Art. 12(2)(c): statement on privacy, data protection, liability, insurance, security and
      environment. -/
  complianceStatement : Bool
  /-- UAS.SPEC.040(1)(a): all information of UAS.SPEC.030(3) provided. -/
  applicationComplete : Bool := true
  /-- UAS.SPEC.040(1)(b): operation (partly) in controlled airspace. -/
  controlledAirspace : Bool := false
  /-- UAS.SPEC.040(1)(b): coordination procedure with the airspace service provider. -/
  coordination : Bool := false
  deriving Repr

/-- Art. 12(2)(b), Art. 7(2a): the certificates of a certified-type UAS. -/
def certifiedTypeOk (e : Evaluation) : Bool :=
  !e.certifiedType || (e.airworthiness && (!e.noiseSubject || e.noiseCertificate)) ||
  e.flightConditions

/-- Art. 12(2), UAS.SPEC.040(1): the authority grants the operational authorisation; otherwise
    it refuses with reasons (Art. 12(3)). -/
def grantAuthorisation (e : Evaluation) : Bool :=
  e.objectivesAccountForRisks && e.mitigationsRobust && certifiedTypeOk e &&
  e.complianceStatement && e.applicationComplete && (!e.controlledAirspace || e.coordination)

/-- Art. 12(2)(b), 2024/1110: a certified-type UAS without any certificate or flight conditions
    is refused. -/
theorem certifiedType_needs_certificate (e : Evaluation) (h1 : e.certifiedType = true)
    (h2 : e.airworthiness = false) (h3 : e.flightConditions = false) :
    grantAuthorisation e = false := by
  simp [grantAuthorisation, certifiedTypeOk, h1, h2, h3]

/-- Annex, UAS.SPEC.070: an operational authorisation is not transferable. -/
def authorisationTransferable : Bool := false

/-- Annex, UAS.SPEC.080(2): the authorisation remains valid while the operator complies. -/
def authorisationValid (withinDuration compliant revokedOrSurrendered : Bool) : Bool :=
  withinDuration && compliant && !revokedOrSurrendered

/-- Annex, UAS.LUC.080(1): an LUC has unlimited duration, valid while compliant and neither
    surrendered nor revoked. -/
def lucValid (compliant surrendered revoked : Bool) : Bool := compliant && !surrendered && !revoked

/-- Annex, UAS.LUC.075: an LUC is transferable only on an approved change of ownership
    (UAS.LUC.070). -/
def lucTransferable (ownershipChangeApproved : Bool) : Bool := ownershipChangeApproved

/-! ## Art. 13: operations outside the Member State of registration -/

/-- Art. 13: the duty towards the Member State of intended operation. -/
inductive CrossBorderDuty where
  /-- Art. 13(1), (2): application, then confirmation of the updated mitigations. -/
  | applyAndAwaitConfirmation
  /-- Art. 13(3): copies of the declaration and of the confirmation of receipt. -/
  | sendCopies
  /-- Art. 13(4): terms of approval and locations. -/
  | sendTermsAndLocations
  /-- Art. 16(3): a model club authorisation is limited to its Member State. -/
  | notAllowed
  deriving DecidableEq, Repr

/-- Arts. 13 and 16(3): the duty per route. -/
def crossBorderDuty : SpecificRoute → CrossBorderDuty
  | .authorisation => .applyAndAwaitConfirmation
  | .declaration => .sendCopies
  | .nationalDeclaration => .sendCopies
  | .luc => .sendTermsAndLocations
  | .modelClub => .notAllowed

/-- Art. 13(2): the operator may start abroad; with an authorisation only after the
    confirmation of the host authority. -/
def mayStartAbroad (r : SpecificRoute) (hostConfirmed : Bool) : Bool :=
  match crossBorderDuty r with
  | .applyAndAwaitConfirmation => hostConfirmed
  | .notAllowed => false
  | _ => true

/-! ## Appendix 1: standard scenarios STS-01 and STS-02 -/

/-- Annex, UAS.STS-01.020(1)(c)(i)(C): the minimum ground risk buffer by maximum height and MTOM
    (up to 10 kg or above), none above 120 m (Assumption 10). -/
def sts01Buffer (heightM mtomGrams : Nat) : Option Nat :=
  let heavy := decide (10000 < mtomGrams)
  if heightM ≤ 30 then some (if heavy then 20 else 10)
  else if heightM ≤ 60 then some (if heavy then 30 else 15)
  else if heightM ≤ 90 then some (if heavy then 45 else 20)
  else if heightM ≤ 120 then some (if heavy then 60 else 25)
  else none

/-- Annex, UAS.STS-01.020(1)(c)(i)(C): a heavier aircraft never needs a smaller buffer. -/
theorem sts01Buffer_mass_mono (h m₁ m₂ : Nat) (hm : m₁ ≤ m₂) (b₁ b₂ : Nat)
    (h1 : sts01Buffer h m₁ = some b₁) (h2 : sts01Buffer h m₂ = some b₂) : b₁ ≤ b₂ := by
  unfold sts01Buffer at h1 h2
  by_cases a : 10000 < m₁ <;> by_cases b : 10000 < m₂ <;>
  by_cases p : h ≤ 30 <;> by_cases q : h ≤ 60 <;> by_cases r : h ≤ 90 <;>
  by_cases t : h ≤ 120 <;> simp [a, b, p, q, r, t] at h1 h2 <;> omega

/-- Annex, UAS.STS-01.020(1)(c)(i)(C): a higher flight never needs a smaller buffer. -/
theorem sts01Buffer_height_mono (h₁ h₂ m : Nat) (hh : h₁ ≤ h₂) (b₁ b₂ : Nat)
    (h1 : sts01Buffer h₁ m = some b₁) (h2 : sts01Buffer h₂ m = some b₂) : b₁ ≤ b₂ := by
  unfold sts01Buffer at h1 h2
  by_cases a : 10000 < m <;>
  by_cases p1 : h₁ ≤ 30 <;> by_cases q1 : h₁ ≤ 60 <;> by_cases r1 : h₁ ≤ 90 <;>
  by_cases p2 : h₂ ≤ 30 <;> by_cases q2 : h₂ ≤ 60 <;> by_cases r2 : h₂ ≤ 90 <;>
  by_cases t2 : h₂ ≤ 120 <;> simp [a, p1, q1, r1, p2, q2, r2, t2] at h1 h2 <;> omega

/-- Annex, Appendix 1: an operation declared under a standard scenario. -/
structure StsOperation where
  /-- The unmanned aircraft. -/
  aircraft : Aircraft
  /-- UAS.STS-01.010(1), STS-02.010(1): maximum height, metres. -/
  heightM : Nat
  /-- UAS.STS-01.010(2), STS-02.010(2): obstacle. -/
  obstacle : Option Obstacle := none
  /-- UAS.STS-01.010(3), STS-02.010(3): maximum height of the operational volume, metres. -/
  opVolumeHeightM : Nat
  /-- UAS.STS-01.010(4), STS-02.010(4): dangerous goods. -/
  dangerousGoods : Bool := false
  /-- UAS.STS-01.020(1)(a): kept in VLOS at all times. -/
  vlos : Bool := true
  /-- UAS.STS-01.020(1)(b), STS-02.020(1): conducted under the operations manual. -/
  operationsManual : Bool := true
  /-- Art. 2(21): over a controlled ground area. -/
  controlledGroundArea : Bool := true
  /-- UAS.STS-02.020(2): entirely in a sparsely populated environment. -/
  sparselyPopulated : Bool := false
  /-- UAS.STS-01.020(1)(c)(ii): tethered aircraft. -/
  tethered : Bool := false
  /-- UAS.STS-01.020(1)(c)(ii): tether length, metres. -/
  tetherLengthM : Nat := 0
  /-- UAS.STS-01.020(1)(c)(ii): radius of the controlled ground area around the fixing point. -/
  controlledRadiusM : Nat := 0
  /-- Contingency area beyond the flight geography area, metres. -/
  contingencyM : Nat := 0
  /-- Ground risk buffer beyond the contingency area, metres. -/
  bufferM : Nat := 0
  /-- UAS.STS-02.020(2)(c): distance most likely travelled after flight termination, metres. -/
  terminationDistanceM : Nat := 0
  /-- UAS.STS-01.020(1)(d): ground speed, decimetres per second. -/
  groundSpeedDmps : Nat := 0
  /-- UAS.STS-02.020(3): minimum flight visibility, metres. -/
  visibilityM : Nat := 0
  /-- UAS.STS-02.020(4): in sight during launch and recovery. -/
  launchRecoveryInSight : Bool := true
  /-- UAS.STS-02.020(5), (6): number of airspace observers. -/
  airspaceObservers : Nat := 0
  /-- UAS.STS-02.020(5), (6)(b): distance from the remote pilot, metres. -/
  distanceFromPilotM : Nat := 0
  /-- UAS.STS-02.020(5): pre-programmed trajectory when not in VLOS. -/
  preprogrammed : Bool := false
  /-- UAS.STS-02.020(6)(c): distance from the nearest airspace observer, metres. -/
  distanceFromObserverM : Nat := 0
  /-- UAS.STS-02.020(6)(d): largest distance between an observer and the pilot, metres. -/
  observerPilotDistanceM : Nat := 0
  /-- UAS.STS-02.020(6)(a), (e): observer coverage and communication means. -/
  observerArrangements : Bool := false
  /-- UAS.STS-02.020(8)(b): active system preventing a breach of the flight geography. -/
  containment : Bool := false
  deriving Repr

/-- Annex, UAS.STS-01.020(1)(e), STS-02.020(7): the pilot holds a valid certificate of theoretical
    knowledge (five years, STS-01.020(3)) and the practical skill accreditation. -/
def stsPilotOk (certificate : Option Date) (practical : Bool) (d : Date) : Bool :=
  validFiveYears certificate d && practical

/-- Annex, UAS.STS-01.010, STS-02.010: height, operational volume (30 m above the limit),
    no dangerous goods. -/
def stsGeneral (o : StsOperation) : Bool :=
  decide (o.heightM ≤ heightLimitM o.obstacle) &&
  decide (o.opVolumeHeightM ≤ heightLimitM o.obstacle + 30) && !o.dangerousGoods

/-- Annex, UAS.STS-01.020(1)(c): controlled ground area (contingency 10 m, buffer table), or for a
    tethered aircraft the tether length plus 5 m. -/
def sts01Area (o : StsOperation) : Bool :=
  o.controlledGroundArea &&
  (if o.tethered then decide (o.tetherLengthM + 5 ≤ o.controlledRadiusM)
   else decide (10 ≤ o.contingencyM) &&
     match sts01Buffer o.heightM o.aircraft.mtomGrams with
     | some b => decide (b ≤ o.bufferM)
     | none => false)

/-- Annex, UAS.STS-01.010 and 020(1): an operation within STS-01. -/
def sts01 (o : StsOperation) (cert : Option Date) (practical : Bool) (d : Date) : Bool :=
  stsGeneral o && o.vlos && o.operationsManual && sts01Area o &&
  (o.tethered || decide (o.groundSpeedDmps < 50)) &&
  stsPilotOk cert practical d &&
  o.aircraft.isClass .c5 && o.aircraft.remoteId

/-- Annex, UAS.STS-02.020(5), (6): distance limits without and with airspace observers. -/
def sts02Distances (o : StsOperation) : Bool :=
  if o.airspaceObservers = 0 then
    decide (o.distanceFromPilotM ≤ 1000) && (o.vlos || o.preprogrammed)
  else
    decide (o.distanceFromPilotM ≤ 2000) && decide (o.distanceFromObserverM ≤ 1000) &&
    decide (o.observerPilotDistanceM ≤ 1000) && o.observerArrangements

/-- Annex, UAS.STS-02.010 and 020: an operation within STS-02. -/
def sts02 (o : StsOperation) (cert : Option Date) (practical : Bool) (d : Date) : Bool :=
  stsGeneral o && o.operationsManual && o.controlledGroundArea && o.sparselyPopulated &&
  decide (10 ≤ o.contingencyM) && decide (o.terminationDistanceM ≤ o.bufferM) &&
  decide (5000 < o.visibilityM) && o.launchRecoveryInSight && sts02Distances o &&
  stsPilotOk cert practical d &&
  o.aircraft.isClass .c6 && o.containment && o.aircraft.remoteId

/-- Annex, UAS.STS-02.020(5), (6): with observers the aircraft may go up to 2 km,
    without them 1 km. -/
theorem sts02_without_observers (o : StsOperation) (h0 : o.airspaceObservers = 0)
    (h : sts02Distances o = true) : o.distanceFromPilotM ≤ 1000 := by
  simp only [sts02Distances, h0, ite_true, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1

/-! ## Art. 9: minimum age -/

/-- Art. 9(3): the maximum national lowering per category (none for certified operations, to
    which Art. 9 does not apply). -/
def maxReduction : Category → Nat
  | .openCat => 4
  | .specific => 2
  | .certified => 0

/-- Art. 9(1), (3): the minimum age after a national lowering of `reduction` years, capped. -/
def minimumAge (c : Category) (reduction : Nat) : Nat := 16 - min reduction (maxReduction c)

/-- Art. 9(1), (3): the minimum age is between 12 and 16 in the open category. -/
theorem minimumAge_open_bounds (r : Nat) :
    12 ≤ minimumAge .openCat r ∧ minimumAge .openCat r ≤ 16 := by
  simp only [minimumAge, maxReduction]; omega

/-- Art. 9(1), (3): the minimum age is between 14 and 16 in the specific category. -/
theorem minimumAge_specific_bounds (r : Nat) :
    14 ≤ minimumAge .specific r ∧ minimumAge .specific r ≤ 16 := by
  simp only [minimumAge, maxReduction]; omega

/-- Art. 9(3): a larger national lowering never raises the minimum age. -/
theorem minimumAge_antitone (c : Category) {r s : Nat} (h : r ≤ s) :
    minimumAge c s ≤ minimumAge c r := by
  simp only [minimumAge]; omega

/-- Art. 9(2): no minimum age: (a) A1 with a C0 toy, (b) privately built below 250 g,
    (c) direct supervision. -/
def ageExempt (sub : Option Subcategory) (a : Aircraft) (p : Pilot) : Bool :=
  (sub == some .A1 && a.isClass .c0 && a.toy) ||
  (a.isPrivatelyBuilt && decide (a.mtomGrams < 250)) ||
  p.directSupervision

/-- Art. 9: national choices. -/
structure AgeRules where
  /-- Art. 9(3): national lowering in years. -/
  reduction : Nat := 0
  /-- Art. 9(4): the operation is on the territory of the lowering Member State. -/
  inLoweringState : Bool := false
  /-- Art. 9(5): minimum age set in a model club authorisation (Art. 16). -/
  clubAge : Option Nat := none
  deriving Repr

/-- Art. 9: the remote pilot is old enough. Art. 9 does not apply to the certified category. -/
def ageOk (c : Category) (sub : Option Subcategory) (a : Aircraft) (p : Pilot)
    (r : AgeRules) : Bool :=
  match c with
  | .certified => true
  | _ =>
    ageExempt sub a p ||
    match r.clubAge with
    | some age => decide (age ≤ p.ageYears)
    | none =>
      decide (16 ≤ p.ageYears) ||
      (r.inLoweringState && decide (minimumAge c r.reduction ≤ p.ageYears))

/-- Art. 9(4): outside the lowering Member State, a 14-year-old needs an exemption of Art. 9(2). -/
theorem lowering_territorial (c : Category) (sub : Option Subcategory) (a : Aircraft)
    (p : Pilot) (r : AgeRules) (hc : c ≠ .certified) (hy : p.ageYears < 16)
    (hs : r.inLoweringState = false) (hn : r.clubAge = none) (he : ageExempt sub a p = false) :
    ageOk c sub a p r = false := by
  have : ¬ 16 ≤ p.ageYears := by omega
  cases c with
  | certified => exact absurd rfl hc
  | openCat => simp [ageOk, he, hn, hs, this]
  | specific => simp [ageOk, he, hn, hs, this]

/-! ## Art. 14: registration -/

/-- Art. 14(5): the operator must register (Assumption 11 for the certified category). -/
def mustRegister (c : Category) (a : Aircraft) : Bool :=
  match c with
  | .openCat =>
    decide (250 ≤ a.mtomGrams) || decide (80 < a.kineticEnergyJ) ||
    (a.personalDataSensor && !a.toy)
  | .specific => true
  | .certified => true

/-- Art. 14(8): the registration number is displayed on every aircraft meeting Art. 14(5). -/
def mustDisplayNumber (c : Category) (a : Aircraft) : Bool := mustRegister c a

/-- Art. 14(5)(b): always in the specific category. -/
theorem specific_registers (a : Aircraft) : mustRegister .specific a = true := rfl

/-- Art. 14(5)(a)(i): a heavier aircraft never escapes registration. -/
theorem mustRegister_mass_mono (a : Aircraft) (m : Nat) (hm : a.mtomGrams ≤ m)
    (h : mustRegister .openCat a = true) :
    mustRegister .openCat { a with mtomGrams := m } = true := by
  simp only [mustRegister, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  rcases h with (h | h) | h
  · exact Or.inl (Or.inl (by omega))
  · exact Or.inl (Or.inr h)
  · exact Or.inr h

/-- Art. 14(5)(a)(i) and Regulation 2018/1139, Annex IX point 4.2(a): an aircraft that must be
    registered under the Basic Regulation's energy limb must be registered here. -/
theorem easa_energy_implies (a : Aircraft)
    (h : EuLaw.Transport.EASA.operatorRegistrationRequired
      { kineticEnergyJ := a.kineticEnergyJ } = true) :
    mustRegister .openCat a = true := by
  simp only [EuLaw.Transport.EASA.operatorRegistrationRequired, Bool.or_eq_true,
    decide_eq_true_eq, Bool.false_eq_true, or_false] at h
  simp [mustRegister, h]

/-- Art. 14(5)(a)(i): a 300 g C1 aircraft transferring 50 J on impact (counterexample data). -/
def light300 : Aircraft :=
  { provenance := .classMarked .c1, mtomGrams := 300, kineticEnergyJ := 50 }

/-- Regulation 2018/1139, Annex IX point 4.2(a): the same aircraft as a Basic Regulation
    operation (50 J, no other risk). -/
def easa50J : EuLaw.Transport.EASA.UASOperation := { kineticEnergyJ := 50 }

/-- Art. 14(5)(a)(i), counterexample: the 250 g limb goes beyond Annex IX point 4.2(a) of
    Regulation 2018/1139: a 300 g aircraft with 50 J registers here, not under the energy limb. -/
theorem mass_limb_beyond_easa :
    mustRegister .openCat light300 = true ∧
    EuLaw.Transport.EASA.operatorRegistrationRequired easa50J = false := by
  decide

/-- Art. 14(6): register in the Member State of residence (natural persons) or principal place
    of business (legal persons). -/
def registrationState {α : Type} (naturalPerson : Bool) (residence principalPlace : α) : α :=
  if naturalPerson then residence else principalPlace

/-- Art. 14(6): an operator is registered in at most one Member State at a time. -/
def registrationsLawful {α : Type} (registeredIn : List α) : Bool :=
  decide (registeredIn.length ≤ 1)

/-! ## Art. 15: geographical zones -/

/-- Art. 15(1): conditions set by a Member State for a UAS geographical zone (Art. 2(4)). -/
structure Zone where
  /-- Art. 15(1)(a): operations prohibited. -/
  prohibited : Bool := false
  /-- Art. 15(1)(a): prior flight authorisation required. -/
  needsFlightAuthorisation : Bool := false
  /-- Art. 15(1)(c): only these classes admitted (`none`: no class restriction). -/
  allowedClasses : Option (List UASClass) := none
  /-- Art. 15(1)(d): remote identification required. -/
  needsRemoteId : Bool := false
  /-- Art. 15(1)(d): geo-awareness required. -/
  needsGeoAwareness : Bool := false
  deriving Repr

/-- Art. 15(1): the zone admits the aircraft. -/
def zonePermits (z : Zone) (a : Aircraft) (flightAuthorised : Bool) : Bool :=
  !z.prohibited && (!z.needsFlightAuthorisation || flightAuthorised) &&
  (match z.allowedClasses with
   | none => true
   | some cs => match a.provenance with
     | .classMarked c => cs.contains c
     | _ => false) &&
  (!z.needsRemoteId || a.remoteId) && (!z.needsGeoAwareness || a.geoAwareness)

/-- Art. 15(1)(a): a prohibited zone admits no aircraft. -/
theorem prohibited_zone (z : Zone) (a : Aircraft) (f : Bool) (h : z.prohibited = true) :
    zonePermits z a f = false := by
  simp [zonePermits, h]

/-- Art. 15(3), Art. 23(5): zone information is published in a common unique digital format
    from 1 January 2022. -/
def zonePublicationRequired (d : Date) : Bool := decide (zonePublicationFrom ≤ d)

/-! ## Art. 2(4) and Basic Regulation: the governing law -/

/-- Regulation 2018/1139, Art. 140(5): this Regulation (adopted under Art. 57) displaces
    Regulation 216/2008 for unmanned aircraft from its entry into force. -/
theorem easa_regime_from_inForce (d : Date) (h : inForce ≤ d) :
    EuLaw.Transport.EASA.uasLaw inForce d = .reg2018_1139 := by
  have : ¬ d < inForce := Nat.not_lt.mpr h
  simp [EuLaw.Transport.EASA.uasLaw, this]

/-! ## Non-vacuity -/

/-- Annex, UAS.OPEN.020(5)(c): a 249 g class C0 aircraft flown at 100 m (witness data). -/
def witnessOp : Operation :=
  { aircraft := { provenance := .classMarked .c0, mtomGrams := 249 }, heightM := 100 }

/-- Art. 9(1): an adult pilot without any examination (witness data). -/
def witnessPilot : Pilot := { ageYears := 30 }

/-- Art. 4(1) and UAS.OPEN.020: non-vacuity, the witness is an open A1 operation in December
    2026, is not registered (no sensor, below 250 g, Art. 14(5)) and meets Art. 9. -/
theorem open_witness :
    isOpen witnessOp witnessPilot ⟨2026, 12, 11⟩ = true ∧
    subcategories witnessOp witnessPilot ⟨2026, 12, 11⟩ = [.A1] ∧
    mustRegister .openCat witnessOp.aircraft = false ∧
    ageOk .openCat (some .A1) witnessOp.aircraft witnessPilot {} = true := by
  decide

end EuLaw.Aviation.Drones
