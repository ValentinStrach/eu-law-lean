import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.VehicleTypeApproval

/-!
# Regulation (EU) No 167/2013: approval and market surveillance of agricultural and forestry vehicles

Source: Regulation (EU) No 167/2013 of the European Parliament and of the Council of
5 February 2013 on the approval and market surveillance of agricultural and forestry vehicles,
OJ L 60, 2.3.2013, p. 1, ELI <http://data.europa.eu/eli/reg/2013/167/oj>, CELEX 32013R0167.

Version used: the consolidated text 02013R0167-20260802, retrieved from CELLAR. Its header lists
Delegated Regulation (EU) No 1322/2014 (M1), Regulation (EU) 2016/1628 (M2: Art. 19(3), (6)),
Delegated Regulation (EU) 2016/1788 (M3, Annex I), Delegated Regulation (EU) 2018/830 (M4,
Annex I), Regulation (EU) 2019/519 (M5: Arts. 2(2), 4(2), 4(3), 12(3), 25(1)(b), 39(1) second
subparagraph, 71(2), 76(1)), Regulation (EU) 2024/1689 (M6: Art. 17(5), artificial intelligence
safety components) and Regulation (EU) 2024/2838 (M7: deletion of Arts. 74 and 75). Every
amending act recorded by CELLAR is dated before the consolidation and marked in it, so the text
used is complete. Pending proposals were not checked against their text; none is modelled.

Vehicle completion (`Completion`), the approval procedures (`Procedure`) and what is approved
(`Subject`) are reused from `InternalMarket.VehicleTypeApproval` (Regulation 2018/858), whose
constructors match Art. 3(2) to (5), (13) to (15) and Art. 20(1) of this Regulation.

## Units

Masses in kg, lengths in mm, speeds in km/h, engine power in kW, sound in dB(A), contact
pressure in kPa, fees in cents. Ratios are compared in integers: the 3,0 mass ratio of
Art. 3(9) and (10) as `laden >= 3 * unladen`, the 0,90 centre of gravity ratio of Art. 4(3) and
(6) as `100 * height > 90 * track`, the 2,5 mass ratio of Art. 4(8) as `10 * mass < 25 * unladen`.

## Checked figures and rules

* Art. 1(1): type-approval of new vehicles, systems, components and separate technical units;
  individual approvals are outside the Regulation, but Member States granting them accept EU
  type-approvals. Art. 1(2): market surveillance.
* Art. 2(1): tractors (T and C), trailers (R), interchangeable towed equipment (S); Art. 2(2):
  interchangeable equipment fully raised from the ground or unable to articulate around a vertical
  axis is excluded; Art. 2(3): approval optional for R, S, C, T4.1 and T4.2.
* Art. 3(8): tractor, at least two axles, maximum design speed not less than 6 km/h; Art. 3(9),
  (10): trailer if the ratio of technically permissible maximum laden mass to unladen mass is at
  least 3,0, interchangeable towed equipment if less; Art. 3(37), (40): new vehicle, entry into
  service as first use in the Union (relied on in C-513/15, paragraph 136).
* Art. 4: index 'a' up to 40 km/h, 'b' above, for T, R and S; T1 (track of the closest axle at
  least 1 150 mm, unladen mass over 600 kg, ground clearance at most 1 000 mm), T2 (track below
  1 150 mm, mass over 600 kg, ground clearance at most 600 mm, 30 km/h if the centre of gravity
  ratio exceeds 0,90), T3 (unladen mass at most 600 kg), T4.1 (ground clearance over 1 000 mm,
  same 30 km/h rule), T4.2 (extra-wide), T4.3 (four-wheel drive, supporting frame, power
  take-off, technically permissible mass at most 10 tonnes, ratio below 2,5, centre of gravity
  below 850 mm); C by analogy with T; R1 to R4 by the sum of the technically permissible masses
  per axle (1 500, 3 500 and 21 000 kg); S1 and S2 (3 500 kg).
* Arts. 8(4), (5), 9(3), 10(a), 12(3), 15, 16: representative of a non-Union manufacturer;
  retention 10 years for vehicles and five years for systems, components and separate technical
  units; importer or distributor treated as manufacturer; identification for five years.
* Art. 17(5): brake equivalence for vehicles over 40 km/h; contact pressure at most 0,8 MPa.
* Art. 19(3): Stage III B engines of 56 to 130 kW in T2, T4.1 and C2 are transition engines;
  Art. 19(4): 89 dB(A) above 1 500 kg unladen mass, 85 dB(A) otherwise; Art. 19(6): four-year
  postponement and 150 % flexibility, by 31 December 2016.
* Art. 20: step-by-step, single-step, mixed, plus multi-stage for whole vehicles; single-step only
  for systems, components and separate technical units; Art. 20(6): final stage.
* Art. 21: one application per type, in one Member State. Art. 22(2): information folder.
  Art. 23: certificates accompanying each procedure.
* Art. 24: grant after conformity of production and compliance; refusal of a compliant type for
  serious risk; copy within one month, list every three months, copy on request within one
  month, information package kept 10 years after the end of validity.
* Art. 26(3): no additional component approval if covered by a system approval.
* Art. 28(5): measures or withdrawal when conformity of production arrangements fail.
* Arts. 29, 30: revision (no new tests) and extension (tests, certificate information, new
  requirements), no amendment for technically irrelevant new requirements (Art. 30(4)).
* Art. 32: unlimited duration, four grounds of invalidity, information within one month.
* Art. 33: certificate of conformity free of charge, duplicate for 10 years at no more than cost,
  provisional and small series titles, sequential number between 1 and the Annex II limit.
* Art. 35: new technologies (three conditions), provisional national validity, acceptance by
  other Member States, at least 36 months, revocation six months after refusal.
* Art. 37 and Annex II: national small series, 150 units for T and 50 for C per type, Member
  State and year; acceptance decision within three months; acceptance unless reasonable grounds.
* Art. 38: certificate of conformity required, not for armed services, civil defence, fire
  services and public order forces, nor for small series; incomplete vehicles may be refused
  registration.
* Art. 39: end-of-series, 24 months (complete) or 30 months (completed), decision within three
  months, at most 10 % of the vehicles registered in the two preceding years or 20 per Member
  State, whichever is higher; only for invalidity under Art. 32(2)(a); entry on the certificate.
* Art. 40: components marked and compliant; Art. 40(2) to (4) exceptions.
* Arts. 41 to 44, 47: one-month and three-month time limits of the safeguard, non-conformity and
  recall procedures; Art. 42 outcomes.
* Arts. 45, 46: parts posing a serious risk need an authorisation unless original or type-approved;
  one application per type of part to one approval authority; copy within one month.
* Art. 53: repair and maintenance information, not for small series; proof within six months.
* Arts. 59, 60, 62(2): categories A to D of technical services; in-house services only for
  category A; assessment report reviewed at least every three years.
* Art. 71: delegation for five years from 22 March 2013, report by 22 June 2022, objection within
  two months extendable by two. Art. 72: six types of infringement; notification by
  23 March 2015. Art. 73: approvals before 1 January 2016 remain valid and extensions continue
  but do not serve for a whole-vehicle type-approval; Directive 2003/37 types, and types not
  subject to it (registration and entry into service only), until 31 December 2017. Art. 76: 24 Directives repealed from 1 January 2016. Art. 78: entry
  into force on 22 March 2013, application from 1 January 2016, early option from 22 March 2013.

## Assumptions

* Art. 4(9): "subcategories defined by analogy with category T" is read as applying the T1 to
  T4.3 criteria, including the 30 km/h restriction of T2 and T4.1, to track-laying tractors.
* Art. 4(2) and (3): the track width input is the minimum track width of the axle closest to the
  driver; the T4 sub-categories other than T4.3 are qualitative and taken as an input flag.
* Art. 3(37): "previously registered" is read as registered in a Member State, consistently with
  Art. 3(40) (entry into service as first use in the Union).
* Art. 19(3): the power range 56-130 kW is read as inclusive.
* Art. 39(2): the window ends on the day `n` months after invalidity (as in the sibling module
  for Regulation 168/2013); Art. 39(4): the registrations counted are those of the two preceding
  years in the Member State concerned, taken as an input; floor division is exact because the
  number of vehicles is an integer.
* Annex II sets no limit for categories R and S: national small series approval is treated as
  unavailable for them.
* Art. 16: the five years run from the supply.
* Art. 30(2): the three triggers of an extension apply only "when particulars recorded in the
  information package have changed"; new requirements with no changed particulars are read
  literally as needing no amendment (`noAmendment`), although Arts. 30(4) and 32(2)(a) suggest
  that new requirements may call for an update.
* Art. 4(5) to (8): a tractor declared special purpose that fails the test of its T4
  sub-category gets no category; it does not fall back to T1, T2 or T3.
* Arts. 41(6) and 43(3): the text does not say when the one month starts; it is computed from
  the notification (Art. 41(6)) and from the national measure (Art. 43(3)).
* Art. 53(8): the six months run from the date of approval, computed with `Date.addMonths`.
* The text keeps three cross-references as published, transcribed and not corrected: Art. 33(7)
  names "Article 26" for provisional approvals (granted under Art. 35(4)), Art. 35(7) names
  "paragraph 3" for the provisional approval of paragraph 4, and Art. 42(1) refers to the
  procedure of "Article 41(3) and (4)" while objections are raised under Art. 41(7).

Not modelled: Annex I (the applicability table of requirements by category, not recoverable from
the plain text) and the delegated acts; obligations of Member States and approval authorities and
market surveillance measures (Arts. 5, 6, 7); obligations of importers other than retention and of
distributors (Arts. 11, 13, 14); tests and virtual testing (Art. 27); issue and notification of
amendments (Art. 31); occupational safety subjects (Art. 18) and the lists of Art. 17(2); information duties of users and component manufacturers (Arts. 51, 52); fees, forum
and several holders for repair information (Arts. 54 to 56); requirements for technical services
other than their categories (Arts. 57, 58, 61, 63 to 67); committee and implementing acts
(Arts. 68 to 70); amendment of Directive 2006/42 (Art. 77). Art. 59 is modelled only for its
paragraph 1.
-/

namespace EuLaw.Transport.Tractors

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.InternalMarket.VehicleTypeApproval (Completion Procedure Subject)

/-! ## Dates (Arts. 71, 72, 73, 76, 78) -/

/-- Art. 78(1): publication in OJ L 60 of 2 March 2013. -/
def publication : Date := ⟨2013, 3, 2⟩

/-- Art. 78(1): entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 78(1): the Regulation entered into force on 22 March 2013. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2013, 3, 22⟩ := by decide

/-- Art. 78(2) second subparagraph: from 22 March 2013 compliant vehicles may not be refused on
    the manufacturer's request. -/
def earlyOptionDate : Date := ⟨2013, 3, 22⟩

/-- Art. 78(2): the early option starts on the day of entry into force. -/
theorem earlyOption_eq_entryIntoForce : earlyOptionDate = entryIntoForceDate := by decide

/-- Art. 78(2): the Regulation applies from 1 January 2016. -/
def applicationDate : Date := ⟨2016, 1, 1⟩

/-- Art. 78(2) second subparagraph: whether a national authority may refuse approval or
    registration of a vehicle complying with this Regulation, on the manufacturer's request,
    on date `d`. -/
def mayRefuseCompliant (d : Date) (manufacturerRequests : Bool) : Bool :=
  !(manufacturerRequests && earlyOptionDate ≤ d)

/-- Art. 76(1): the Directives repealed with effect from 1 January 2016. -/
def repealedDirectives : List String :=
  ["76/432/EEC", "76/763/EEC", "77/537/EEC", "78/764/EEC", "80/720/EEC", "86/297/EEC",
   "86/298/EEC", "86/415/EEC", "87/402/EEC", "2000/25/EC", "2003/37/EC", "2008/2/EC",
   "2009/57/EC", "2009/58/EC", "2009/59/EC", "2009/60/EC", "2009/61/EC", "2009/63/EC",
   "2009/64/EC", "2009/66/EC", "2009/68/EC", "2009/75/EC", "2009/76/EC", "2009/144/EC"]

/-- Art. 76(1): 24 Directives are repealed, among them Directive 2003/37/EC. -/
theorem repealedDirectives_count :
    repealedDirectives.length = 24 ∧ "2003/37/EC" ∈ repealedDirectives := by decide

/-- Art. 76(1): date of repeal. -/
def repealDate : Date := ⟨2016, 1, 1⟩

/-- Art. 76(1) and Art. 78(2): repeal and application coincide. -/
theorem repeal_eq_application : repealDate = applicationDate := rfl

/-- Art. 73(1): EU type-approvals granted before this date are not invalidated. -/
def legacyApprovalCutoff : Date := ⟨2016, 1, 1⟩

/-- Art. 73(1): whether an approval granted on `granted` is preserved by the transitional rule. -/
def legacyApprovalPreserved (granted : Date) : Bool := granted < legacyApprovalCutoff

/-- Art. 73(3): last day for registering vehicles of types approved under Directive 2003/37/EC. -/
def legacyRegistrationEnd : Date := ⟨2017, 12, 31⟩

/-- Art. 73(3): the position of a vehicle type under Directive 2003/37/EC. -/
inductive LegacyStatus where
  /-- Art. 73(3) first sentence: whole-vehicle type-approval under Directive 2003/37/EC. -/
  | approvedUnder2003_37
  /-- Art. 73(3) second sentence: a type not subject to type-approval under that Directive. -/
  | notSubjectTo2003_37
  /-- Any other type: no derogation. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 73(3): whether a new vehicle may still, by way of derogation, be registered or enter
    into service on `d` (and, for approved types, be placed on the market): approved types under
    Directive 2003/37/EC, and types not subject to it under national law, until
    31 December 2017. The second sentence covers registration and entry into service only. -/
def legacyMayRegister (s : LegacyStatus) (placingOnMarket : Bool) (d : Date) : Bool :=
  d ≤ legacyRegistrationEnd &&
    match s with
    | .approvedUnder2003_37 => true
    | .notSubjectTo2003_37 => !placingOnMarket
    | .other => false

/-- Art. 73(2): extensions of approvals preserved by Art. 73(1) continue to be granted under
    Directive 2003/37/EC and the Directives of Art. 76(1). -/
def legacyExtensionAvailable (granted : Date) : Bool := legacyApprovalPreserved granted

/-- Art. 73(2): such extended approvals may not be used to obtain a whole-vehicle type-approval
    under this Regulation. -/
def usableForWholeVehicleApproval (legacyExtension : Bool) : Bool := !legacyExtension

/-- Art. 73(3): the derogation ends after the Regulation started to apply. -/
theorem legacy_after_application : applicationDate < legacyRegistrationEnd := by decide

/-- Art. 72(1): Member States notify their penalty provisions by 23 March 2015. -/
def penaltyNotificationDeadline : Date := ⟨2015, 3, 23⟩

/-- Art. 71(2): the delegation runs for five years from 22 March 2013. -/
def delegationStart : Date := ⟨2013, 3, 22⟩

/-- Art. 71(2): length of each period of delegation, tacitly extended, in years. -/
def delegationPeriodYears : Nat := 5

/-- Art. 71(2): end of the `k`-th five-year period of delegation (`k = 1` is the first). -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (12 * delegationPeriodYears * k)

/-- Art. 71(2): the Commission report on the delegation is due by 22 June 2022. -/
def delegationReportDeadline : Date := ⟨2022, 6, 22⟩

/-- Art. 71(2): the report falls nine months before the end of the second period
    (22 March 2023). -/
theorem delegationReport_nine_months :
    delegationPeriodEnd 2 = ⟨2023, 3, 22⟩ ∧ delegationReportDeadline.addMonths 9 = ⟨2023, 3, 22⟩ := by
  decide

/-- Art. 71(5): objection period in months, and its extension. -/
def objectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-! ## Scope (Arts. 1 and 2) -/

/-- Art. 1(1): the approvals that may be granted for a vehicle. -/
inductive ApprovalKind where
  /-- Art. 3(7): EU type-approval. -/
  | euType
  /-- Art. 37: national type-approval of small series. -/
  | nationalSmallSeries
  /-- Art. 1(1) second subparagraph: individual approval under national law. -/
  | individual
  deriving DecidableEq, Repr

/-- Art. 1(1): whether this Regulation lays down the requirements for the approval; individual
    approvals are outside it. -/
def governedByRegulation : ApprovalKind → Bool
  | .individual => false
  | _ => true

/-- Art. 1(1) second subparagraph: a Member State granting individual approvals accepts any EU
    type-approval in place of national provisions. -/
def individualAcceptsEuApproval (euTypeApproved : Bool) : Bool := euTypeApproved

/-- Art. 2(1) and Art. 3(8) to (10): the three kinds of agricultural and forestry vehicle. -/
inductive Kind where
  /-- Art. 3(8): tractor (categories T and C). -/
  | tractor
  /-- Art. 3(9): trailer (category R). -/
  | trailer
  /-- Art. 3(10): interchangeable towed equipment (category S). -/
  | towedEquipment
  deriving DecidableEq, Repr

/-- Art. 3(8): a motorised wheeled or tracked vehicle with at least two axles, a maximum design
    speed not below 6 km/h and tractive power as main function. -/
def isTractor (motorised mainlyTractive : Bool) (axles designSpeedKmh : Nat) : Bool :=
  motorised && mainlyTractive && decide (2 ≤ axles) && decide (6 ≤ designSpeedKmh)

/-- Art. 3(9), (10): a towed vehicle is a trailer if the ratio of its technically permissible
    maximum laden mass to its unladen mass is at least 3,0, otherwise interchangeable towed
    equipment. -/
def towedKind (ladenKg unladenKg : Nat) : Kind :=
  if 3 * unladenKg ≤ ladenKg then .trailer else .towedEquipment

/-- Art. 3(9), (10): the ratio 3,0 itself makes a trailer. -/
theorem towedKind_trailer_iff (l u : Nat) : towedKind l u = .trailer ↔ 3 * u ≤ l := by
  unfold towedKind; split <;> simp_all

/-- Art. 2(2): interchangeable equipment fully raised from the ground or unable to articulate
    around a vertical axis on the road is excluded. -/
def equipmentExcluded (fullyRaised articulatesVertically : Bool) : Bool :=
  fullyRaised || !articulatesVertically

/-- Art. 3(37), (38), (40): a vehicle is new if it was never registered in a Member State nor
    entered into service, entry into service being the first use in the Union. Use outside the
    Union does not count (C-513/15, paragraph 136, on second-hand tractors imported from a third
    country). -/
def isNewVehicle (registeredInUnion enteredServiceInUnion _usedOutsideUnion : Bool) : Bool :=
  !registeredInUnion && !enteredServiceInUnion

/-- Art. 3(37), (40): a second-hand tractor imported from a third country, never used in the
    Union, is a new vehicle. -/
theorem imported_used_is_new : isNewVehicle false false true = true := rfl

/-! ## Vehicle categories (Art. 4) -/

/-- Art. 4(1), (10), (15): the design speed index. -/
inductive SpeedIndex where
  /-- Maximum design speed at most 40 km/h. -/
  | a
  /-- Maximum design speed above 40 km/h. -/
  | b
  deriving DecidableEq, Repr

/-- Art. 4(1)(a), (b): index 'a' up to and including 40 km/h, 'b' above. -/
def speedIndex (kmh : Nat) : SpeedIndex := if kmh ≤ 40 then .a else .b

/-- Art. 4(1): exactly 40 km/h is index 'a'. -/
theorem speedIndex_a_iff (k : Nat) : speedIndex k = .a ↔ k ≤ 40 := by
  unfold speedIndex; split <;> simp_all

/-- Art. 4(2) to (9): the tractor sub-categories, shared by T and, by analogy, C. -/
inductive TractorClass where
  /-- Art. 4(2): T1. -/
  | one
  /-- Art. 4(3): T2. -/
  | two
  /-- Art. 4(4): T3. -/
  | three
  /-- Art. 4(6): T4.1, high-clearance. -/
  | fourOne
  /-- Art. 4(7): T4.2, extra-wide. -/
  | fourTwo
  /-- Art. 4(8): T4.3, low-clearance. -/
  | fourThree
  deriving DecidableEq, Repr

/-- Art. 4(11) to (14): trailer sub-categories. -/
inductive TrailerClass where
  /-- Art. 4(11): R1. -/
  | R1
  /-- Art. 4(12): R2. -/
  | R2
  /-- Art. 4(13): R3. -/
  | R3
  /-- Art. 4(14): R4. -/
  | R4
  deriving DecidableEq, Repr

/-- Art. 4(16), (17): interchangeable towed equipment sub-categories. -/
inductive TowedClass where
  /-- Art. 4(16): S1. -/
  | S1
  /-- Art. 4(17): S2. -/
  | S2
  deriving DecidableEq, Repr

/-- Art. 4: the vehicle categories with their design speed index. -/
inductive Category where
  /-- Art. 4(1) to (8): wheeled tractors. -/
  | T (c : TractorClass) (i : SpeedIndex)
  /-- Art. 4(9): track-laying tractors. -/
  | C (c : TractorClass) (i : SpeedIndex)
  /-- Art. 4(10) to (14): trailers. -/
  | R (c : TrailerClass) (i : SpeedIndex)
  /-- Art. 4(15) to (17): interchangeable towed equipment. -/
  | S (c : TowedClass) (i : SpeedIndex)
  deriving DecidableEq, Repr

/-- Art. 4(5) to (8): the special purpose (T4) kind declared for a tractor. -/
inductive SpecialPurpose where
  /-- Art. 4(6): high-clearance tractor for high-growing crops such as vines. -/
  | highClearance
  /-- Art. 4(7): extra-wide tractor for large areas of farmland. -/
  | extraWide
  /-- Art. 4(8): low-clearance tractor with a supporting frame. -/
  | lowClearance
  deriving DecidableEq, Repr

/-- Art. 4(1) to (9): the features of a tractor used for its category. -/
structure Tractor where
  /-- Art. 4(9): propelled by endless tracks, alone or with wheels. -/
  tracked : Bool := false
  /-- Art. 4(5): special purpose kind, if any. -/
  special : Option SpecialPurpose := none
  /-- Art. 4(2), (3): minimum track width of the axle closest to the driver, mm. -/
  trackWidthMm : Nat := 1500
  /-- Art. 4(2) to (4): unladen mass in running order, kg. -/
  unladenMassKg : Nat := 4000
  /-- Art. 4(2), (3), (6): ground clearance, mm. -/
  groundClearanceMm : Nat := 450
  /-- Art. 4(1): maximum design speed, km/h. -/
  designSpeedKmh : Nat := 40
  /-- Art. 4(3), (6), (8): height of the centre of gravity above the ground, mm. -/
  cogHeightMm : Nat := 900
  /-- Art. 4(3), (6): average minimum track of the axles, mm. -/
  avgMinTrackMm : Nat := 1500
  /-- Art. 4(8): four-wheel drive. -/
  fourWheelDrive : Bool := true
  /-- Art. 4(8): supporting frame. -/
  supportingFrame : Bool := false
  /-- Art. 4(8): number of power take-offs. -/
  powerTakeOffs : Nat := 1
  /-- Art. 4(8): technically permissible mass, kg. -/
  permissibleMassKg : Nat := 7000
  /-- Art. 4(8): maximum unladen mass in running order, kg. -/
  maxUnladenMassKg : Nat := 4000
  deriving DecidableEq, Repr

/-- Art. 4(2): T1 criteria. -/
def Tractor.isT1 (t : Tractor) : Bool :=
  decide (1150 ≤ t.trackWidthMm) && decide (600 < t.unladenMassKg)
    && decide (t.groundClearanceMm ≤ 1000)

/-- Art. 4(3): T2 criteria. -/
def Tractor.isT2 (t : Tractor) : Bool :=
  decide (t.trackWidthMm < 1150) && decide (600 < t.unladenMassKg)
    && decide (t.groundClearanceMm ≤ 600)

/-- Art. 4(4): T3 criterion. -/
def Tractor.isT3 (t : Tractor) : Bool := decide (t.unladenMassKg ≤ 600)

/-- Art. 4(6): T4.1, ground clearance in working position over 1 000 mm. -/
def Tractor.isT41 (t : Tractor) : Bool :=
  t.special == some .highClearance && decide (1000 < t.groundClearanceMm)

/-- Art. 4(7): T4.2, qualitative criteria taken from the declared kind. -/
def Tractor.isT42 (t : Tractor) : Bool := t.special == some .extraWide

/-- Art. 4(8): T4.3, four-wheel drive, supporting frame, at least one power take-off,
    technically permissible mass at most 10 tonnes, ratio to the maximum unladen mass below 2,5,
    centre of gravity below 850 mm. -/
def Tractor.isT43 (t : Tractor) : Bool :=
  t.special == some .lowClearance && t.fourWheelDrive && t.supportingFrame
    && decide (1 ≤ t.powerTakeOffs) && decide (t.permissibleMassKg ≤ 10000)
    && decide (10 * t.permissibleMassKg < 25 * t.maxUnladenMassKg)
    && decide (t.cogHeightMm < 850)

/-- Art. 4(2) to (9): the tractor sub-category, if the criteria of one are met. -/
def Tractor.tractorClass (t : Tractor) : Option TractorClass :=
  match t.special with
  | some _ =>
    if t.isT41 then some .fourOne
    else if t.isT42 then some .fourTwo
    else if t.isT43 then some .fourThree
    else none
  | none =>
    if t.isT3 then some .three
    else if t.isT1 then some .one
    else if t.isT2 then some .two
    else none

/-- Art. 4: the full category of a tractor, T or C with its speed index. -/
def Tractor.category (t : Tractor) : Option Category :=
  (t.tractorClass).map fun c =>
    if t.tracked then .C c (speedIndex t.designSpeedKmh) else .T c (speedIndex t.designSpeedKmh)

/-- Art. 4(2), (3): T1 and T2 are exclusive (track width). -/
theorem t1_t2_exclusive (t : Tractor) : ¬ (t.isT1 = true ∧ t.isT2 = true) := by
  intro h
  simp only [Tractor.isT1, Tractor.isT2, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 4(2), (4): T1 and T3 are exclusive (unladen mass). -/
theorem t1_t3_exclusive (t : Tractor) : ¬ (t.isT1 = true ∧ t.isT3 = true) := by
  intro h
  simp only [Tractor.isT1, Tractor.isT3, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 4(3), (4): T2 and T3 are exclusive (unladen mass). -/
theorem t2_t3_exclusive (t : Tractor) : ¬ (t.isT2 = true ∧ t.isT3 = true) := by
  intro h
  simp only [Tractor.isT2, Tractor.isT3, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 4(2) to (4): counterexample to exhaustiveness. A narrow tractor (1 000 mm) of
    2 000 kg with a ground clearance of 700 mm meets neither T1, T2 nor T3. -/
def gapTractor : Tractor := { trackWidthMm := 1000, unladenMassKg := 2000, groundClearanceMm := 700 }

/-- Art. 4(2) to (4): T1, T2 and T3 do not cover every ordinary wheeled tractor. -/
theorem gap_unclassified : gapTractor.tractorClass = none := by decide

/-- Art. 4(3), (6): whether the 30 km/h restriction applies: T2 or T4.1 with a ratio of the
    centre of gravity height to the average minimum track above 0,90. -/
def Tractor.speedRestricted (t : Tractor) : Bool :=
  (t.tractorClass == some .two || t.tractorClass == some .fourOne)
    && decide (90 * t.avgMinTrackMm < 100 * t.cogHeightMm)

/-- Art. 4(3), (6): the maximum design speed respects the restriction. -/
def Tractor.speedOk (t : Tractor) : Bool :=
  !t.speedRestricted || decide (t.designSpeedKmh ≤ 30)

/-- Art. 4(1), (3), (6): a restricted tractor that respects the restriction has index 'a'. -/
theorem restricted_index_a (t : Tractor) (hr : t.speedRestricted = true) (hok : t.speedOk = true) :
    speedIndex t.designSpeedKmh = .a := by
  simp only [Tractor.speedOk, hr, Bool.not_true, Bool.false_or, decide_eq_true_eq] at hok
  rw [speedIndex_a_iff]
  omega

/-- Art. 4(11) to (14): trailer sub-category by the sum of the technically permissible masses
    per axle. -/
def trailerClass (sumAxleKg : Nat) : TrailerClass :=
  if sumAxleKg ≤ 1500 then .R1
  else if sumAxleKg ≤ 3500 then .R2
  else if sumAxleKg ≤ 21000 then .R3
  else .R4

/-- Art. 4(11) to (14): order of the trailer sub-categories. -/
def TrailerClass.rank : TrailerClass → Nat
  | .R1 => 0
  | .R2 => 1
  | .R3 => 2
  | .R4 => 3

/-- Art. 4(11) to (14): a heavier trailer never falls in a lower sub-category. -/
theorem trailerClass_mono {a b : Nat} (h : a ≤ b) :
    (trailerClass a).rank ≤ (trailerClass b).rank := by
  unfold trailerClass
  repeat' split
  all_goals simp only [TrailerClass.rank]
  all_goals omega

/-- Art. 4(16), (17): interchangeable towed equipment sub-category. -/
def towedClass (sumAxleKg : Nat) : TowedClass := if sumAxleKg ≤ 3500 then .S1 else .S2

/-- Art. 4(10) to (17): category of a towed vehicle from its masses and design speed. -/
def towedCategory (ladenKg unladenKg sumAxleKg designSpeedKmh : Nat) : Category :=
  match towedKind ladenKg unladenKg with
  | .trailer => .R (trailerClass sumAxleKg) (speedIndex designSpeedKmh)
  | _ => .S (towedClass sumAxleKg) (speedIndex designSpeedKmh)

/-- Art. 2(3): approval under this Regulation is optional for R, S, C, T4.1 and T4.2. -/
def approvalOptional : Category → Bool
  | .R _ _ | .S _ _ | .C _ _ => true
  | .T .fourOne _ | .T .fourTwo _ => true
  | .T _ _ => false

/-- Art. 2(3): EU approval is mandatory exactly for T1, T2, T3 and T4.3. -/
theorem mandatory_wheeled (c : TractorClass) (i : SpeedIndex) :
    approvalOptional (.T c i) = false ↔
      (c = .one ∨ c = .two ∨ c = .three ∨ c = .fourThree) := by
  cases c <;> simp [approvalOptional]

/-! ## Economic operators (Arts. 8, 9, 10, 12, 15, 16) -/

/-- Art. 8(4), (5): a manufacturer established outside the Union appoints a single
    representative in the Union. -/
def representativeRequired (establishedInUnion : Bool) : Bool := !establishedInUnion

/-- Art. 9(3), Art. 10(a), Art. 12(3): retention period in years after placing on the market:
    10 for vehicles, five for systems, components and separate technical units. -/
def retentionYears (isVehicle : Bool) : Nat := if isVehicle then 10 else 5

/-- Art. 9(3), Art. 12(3): last day of the retention period. -/
def retentionEnd (isVehicle : Bool) (placed : Date) : Date :=
  placed.addMonths (12 * retentionYears isVehicle)

/-- Art. 15: an importer or distributor is treated as manufacturer if it markets under its own
    name or trade mark or modifies the product so that compliance may be affected. -/
def treatedAsManufacturer (ownNameOrMark modifiesAffectingCompliance : Bool) : Bool :=
  ownNameOrMark || modifiesAffectingCompliance

/-- Art. 16: identification of suppliers and customers, for five years (from the supply). -/
def identificationEnd (supplied : Date) : Date := supplied.addMonths 60

/-! ## Substantive requirements (Arts. 17 and 19) -/

/-- Art. 17(5)(a): vehicles over 40 km/h need brake performance equivalent to motor vehicles. -/
def brakeEquivalenceRequired (designSpeedKmh : Nat) : Bool := decide (40 < designSpeedKmh)

/-- Art. 17(5)(a), Art. 4(1): brake equivalence applies exactly to index 'b'. -/
theorem brakeEquivalence_iff_b (k : Nat) :
    brakeEquivalenceRequired k = true ↔ speedIndex k = .b := by
  unfold brakeEquivalenceRequired speedIndex
  split <;> simp_all <;> omega

/-- Art. 17(5)(b): maximum contact pressure on hard road surface, 0,8 MPa, in kPa. -/
def maxContactPressureKPa : Nat := 800

/-- Art. 17(5)(b): whether a tyre or track contact pressure is acceptable. -/
def contactPressureOk (kPa : Nat) : Bool := decide (kPa ≤ maxContactPressureKPa)

/-- Art. 19(4): external sound limit in dB(A): 89 above 1 500 kg unladen mass, 85 otherwise. -/
def soundLimitDbA (unladenMassKg : Nat) : Nat := if 1500 < unladenMassKg then 89 else 85

/-- Art. 19(4): a heavier tractor never has a stricter limit. -/
theorem soundLimit_mono {a b : Nat} (h : a ≤ b) : soundLimitDbA a ≤ soundLimitDbA b := by
  unfold soundLimitDbA
  split <;> split <;> omega

/-- Art. 19(3) second subparagraph: a Stage III B engine of 56 to 130 kW in a T2, T4.1 or C2
    tractor is a transition engine. -/
def transitionEngine (c : Category) (powerKw : Nat) (stageIIIB : Bool) : Bool :=
  let eligible := match c with
    | .T .two _ | .T .fourOne _ | .C .two _ => true
    | _ => false
  eligible && stageIIIB && decide (56 ≤ powerKw) && decide (powerKw ≤ 130)

/-- Art. 19(6) third subparagraph: postponement period for T2, T4.1 and C2, in years. -/
def postponementYears : Nat := 4

/-- Art. 19(6) third subparagraph: increased flexibility for T2, T4.1 and C2, in percent. -/
def flexibilityPercent : Nat := 150

/-- Art. 19(6) third subparagraph: deadline for amending Delegated Regulation 2015/96. -/
def flexibilityAmendmentDeadline : Date := ⟨2016, 12, 31⟩

/-! ## EU type-approval procedures (Arts. 20 to 23) -/

/-- Art. 20(1): step-by-step, single-step and mixed, plus multi-stage, for whole vehicles;
    systems, components and separate technical units only by single-step. -/
def procedureAvailable (s : Subject) (p : Procedure) : Bool :=
  match s, p with
  | .wholeVehicle, _ => true
  | _, .singleStep => true
  | _, _ => false

/-- Art. 20(1) third subparagraph: only single-step for systems, components and separate
    technical units. -/
theorem non_vehicle_single_step (s : Subject) (p : Procedure) (hs : s ≠ .wholeVehicle)
    (h : procedureAvailable s p = true) : p = .singleStep := by
  cases s <;> cases p <;> simp_all [procedureAvailable]

/-- Art. 20(6): the final stage approval is granted only after verifying all requirements
    applicable at that time, including a documentary check of the incomplete vehicle approvals. -/
def finalStageGrantable (allRequirementsMetNow documentaryCheckDone : Bool) : Bool :=
  allRequirementsMetNow && documentaryCheckDone

/-- Art. 21(2), (3): an application is admissible only if no other application was made for the
    same type, in any Member State. -/
def applicationAdmissible (otherApplicationsForType : Nat) : Bool := otherApplicationsForType == 0

/-- Art. 22(2): contents of the information folder. -/
structure InformationFolder where
  /-- Art. 22(2)(a): information document. -/
  informationDocument : Bool := true
  /-- Art. 22(2)(b): data, drawings, photographs and other information. -/
  data : Bool := true
  /-- Art. 22(2)(c): for vehicles, the procedure chosen. -/
  procedureIndicated : Bool := true
  /-- Art. 22(2)(d): additional information was requested by the approval authority. -/
  additionalRequested : Bool := false
  /-- Art. 22(2)(d): the requested additional information was supplied. -/
  additionalSupplied : Bool := false
  deriving DecidableEq, Repr

/-- Art. 22(2): whether the folder is complete. -/
def InformationFolder.complete (f : InformationFolder) (isVehicle : Bool) : Bool :=
  f.informationDocument && f.data && (!isVehicle || f.procedureIndicated)
    && (!f.additionalRequested || f.additionalSupplied)

/-- Art. 23(1) to (4): whether the certificates presented with the folder fit the procedure:
    the complete set for step-by-step, none needed for single-step, at least one and at most the
    applicable ones for mixed, those relevant to the stage for multi-stage. -/
def certificatesFit (p : Procedure) (applicableActs presented : Nat) : Bool :=
  match p with
  | .stepByStep => presented == applicableActs
  | .singleStep => true
  | .mixed => decide (1 ≤ presented) && decide (presented ≤ applicableActs)
  | .multiStage => decide (presented ≤ applicableActs)

/-! ## Conduct of EU type-approval (Arts. 24, 25, 26, 28) -/

/-- Art. 24(1): an EU type-approval is granted only after verifying the conformity of production
    arrangements and compliance; Art. 24(3): a compliant type presenting a serious risk may be
    refused. -/
def mayGrant (copVerified compliant seriousRiskRefusal : Bool) : Bool :=
  copVerified && compliant && !seriousRiskRefusal

/-- Art. 24(1), (3): no grant without verified conformity of production. -/
theorem no_grant_without_cop (c r : Bool) : mayGrant false c r = false := by
  simp [mayGrant]

/-- Art. 24(5): last day to send a copy of the vehicle certificate to the other approval
    authorities, one month after issue (Reg. 1182/71). -/
def copyDeadline (hol : List Date) (issued : Date) : Nat := periodEnd hol issued (.months 1)

/-- Art. 24(7): interval of the lists of system, component and separate technical unit
    approvals, in months. -/
def listIntervalMonths : Nat := 3

/-- Art. 24(8): last day to answer a request from another approval authority, one month. -/
def requestDeadline (hol : List Date) (request : Date) : Nat := periodEnd hol request (.months 1)

/-- Art. 24(10): the information package is kept 10 years after the end of validity. -/
def packageRetentionEnd (validityEnd : Date) : Date := validityEnd.addMonths 120

/-- Art. 25(1): the attachments to the EU type-approval certificate; the specimen certificate of
    conformity only for whole-vehicle approvals. -/
def certificateAttachments (wholeVehicle : Bool) : Nat := if wholeVehicle then 4 else 3

/-- Art. 26(3): an additional component or separate technical unit approval is needed only if
    not covered by a system approval or if the Annex I act requires it. -/
def additionalComponentApproval (coveredBySystemApproval requiredByAct : Bool) : Bool :=
  !coveredBySystemApproval || requiredByAct

/-- Art. 28(5): outcome when conformity of production arrangements fail. -/
inductive CopOutcome where
  /-- Art. 28(5): arrangements adequate; nothing to do. -/
  | noAction
  /-- Art. 28(5): measures to ensure the procedure is followed correctly. -/
  | measures
  /-- Art. 28(5): withdrawal of the type-approval. -/
  | withdrawal
  deriving DecidableEq, Repr

/-- Art. 28(5): the authority takes measures or withdraws the approval when arrangements are not
    applied, deviate significantly, have ceased or are inadequate. -/
def copOutcome (arrangementsAdequate correctableByMeasures : Bool) : CopOutcome :=
  if arrangementsAdequate then .noAction
  else if correctableByMeasures then .measures
  else .withdrawal

/-! ## Amendments (Arts. 29, 30) -/

/-- Arts. 29, 30: the facts of a change. -/
structure Change where
  /-- Art. 30(1), (2): particulars in the information package changed. -/
  particularsChanged : Bool := true
  /-- Art. 30(2)(a): further inspections or tests are required. -/
  testsRequired : Bool := false
  /-- Art. 30(2)(b): information on the certificate (not its attachments) changed. -/
  certificateInfoChanged : Bool := false
  /-- Art. 30(2)(c): new requirements of an Annex I act become applicable. -/
  newRequirements : Bool := false
  /-- Art. 30(4): those requirements are technically irrelevant or concern other categories. -/
  technicallyIrrelevant : Bool := false
  deriving DecidableEq, Repr

/-- Art. 30: the kind of amendment. -/
inductive Amendment where
  /-- No amendment needed. -/
  | noAmendment
  /-- Art. 30(1): revision. -/
  | revision
  /-- Art. 30(2): extension. -/
  | extension
  deriving DecidableEq, Repr

/-- Art. 30(1), (2), (4): revision without new tests, extension otherwise; no amendment for
    technically irrelevant new requirements. -/
def amendmentKind (c : Change) : Amendment :=
  if !c.particularsChanged then .noAmendment
  else if c.testsRequired || c.certificateInfoChanged
      || (c.newRequirements && !c.technicallyIrrelevant) then .extension
  else .revision

/-- Art. 30(1): a revision never requires tests. -/
theorem revision_no_tests (c : Change) (h : amendmentKind c = .revision) :
    c.testsRequired = false := by
  cases hp : c.particularsChanged <;> cases ht : c.testsRequired <;> simp_all [amendmentKind]

/-- Art. 30(2): the extension number after `granted` previous extensions. -/
def extensionNumber (granted : Nat) : Nat := granted + 1

/-! ## Validity (Art. 32) -/

/-- Art. 32(2): grounds of invalidity of an EU vehicle type-approval (Art. 32(1): otherwise
    unlimited duration). -/
inductive InvalidityGround where
  /-- Art. 32(2)(a): new mandatory requirements and no update possible. -/
  | newRequirements
  /-- Art. 32(2)(b): production voluntarily and definitively discontinued. -/
  | discontinued
  /-- Art. 32(2)(c): expiry under a restriction of Art. 35(6). -/
  | restriction
  /-- Art. 32(2)(d): withdrawal under Art. 28(5), 44(1) or 47(4). -/
  | withdrawn
  deriving DecidableEq, Repr

/-- Art. 32(1), (2): whether the approval is still valid, given the ground of invalidity that has
    occurred, if any. -/
def approvalValid (ground : Option InvalidityGround) : Bool := ground.isNone

/-- Art. 32(4): last day for the granting authority to inform the others of a discontinuation,
    one month after the manufacturer's notification. -/
def discontinuationInfoDeadline (hol : List Date) (notice : Date) : Nat :=
  periodEnd hol notice (.months 1)

/-! ## Certificate of conformity and markings (Arts. 33, 34) -/

/-- Art. 33(1): the certificate of conformity is free of charge. -/
def cocFeeLawful (feeCents : Nat) : Bool := feeCents == 0

/-- Art. 33(1) third subparagraph: duplicates may be requested for 10 years after production. -/
def duplicateWindowEnd (production : Date) : Date := production.addMonths 120

/-- Art. 33(1) third subparagraph: a duplicate is due at a fee not exceeding the cost. -/
def duplicateDue (production request : Date) (feeCents costCents : Nat) : Bool :=
  decide (request.toDays ≤ (duplicateWindowEnd production).toDays) && decide (feeCents ≤ costCents)

/-- Arts. 33(7), (8), 39(5): the special titles and entries on the certificate. -/
inductive CocMention where
  /-- Ordinary EU type-approval. -/
  | standard
  /-- Art. 33(7), Art. 35(4): provisional approval for new technologies. -/
  | provisional
  /-- Art. 33(8): small series. -/
  | smallSeries
  /-- Art. 39(5): end-of-series. -/
  | endOfSeries
  deriving DecidableEq, Repr

/-- Art. 34(2) second subparagraph: if no type-approval mark is required, at least the trade name
    or mark and the type or identification number. -/
def minimalMarkingOk (tradeNameOrMark typeOrIdNumber : Bool) : Bool :=
  tradeNameOrMark && typeOrIdNumber

/-! ## New technologies (Arts. 35, 36) -/

/-- Art. 35(2): the application for an exemption. -/
structure NewTechApplication where
  /-- Art. 35(2)(a): reasons for incompatibility with Annex I acts. -/
  reasonsStated : Bool := true
  /-- Art. 35(2)(b): safety and environmental implications and equivalent-level measures. -/
  equivalentLevelMeasures : Bool := true
  /-- Art. 35(2)(c): test descriptions and results proving point (b). -/
  testsProve : Bool := true
  deriving DecidableEq, Repr

/-- Art. 35(2): the three conditions for granting. -/
def NewTechApplication.grantable (a : NewTechApplication) : Bool :=
  a.reasonsStated && a.equivalentLevelMeasures && a.testsProve

/-- Art. 35(4), (5): a provisional approval is valid in the granting Member State and in those
    that accepted it in writing. -/
def provisionalValidIn (grantingState otherState : String) (acceptedInWriting : Bool) : Bool :=
  grantingState == otherState || acceptedInWriting

/-- Art. 35(6): minimum validity of an authorised exemption, in months. -/
def exemptionMinMonths : Nat := 36

/-- Art. 35(7): the provisional approval is revoked six months after the Commission's refusal. -/
def revocationDate (refusal : Date) : Date := refusal.addMonths 6

/-- Art. 35(7): revocation never precedes the refusal. -/
theorem refusal_le_revocation {d : Date} (hd : d.Valid) : d ≤ revocationDate d :=
  Date.toDays_le_addMonths hd 6

/-- Art. 36(2): once the acts are amended, restrictions of the authorisation are lifted. -/
def restrictionsLifted (actsAmended : Bool) : Bool := actsAmended

/-! ## Small series (Art. 37, Annex II) -/

/-- Annex II: units per type, per Member State and per year; no limit is set for R and S. -/
def smallSeriesLimit : Category → Option Nat
  | .T _ _ => some 150
  | .C _ _ => some 50
  | _ => none

/-- Art. 37(1), Annex II: whether the units of a type in a Member State in a year are within the
    limit. -/
def withinSmallSeries (c : Category) (units : Nat) : Bool :=
  match smallSeriesLimit c with
  | some l => decide (units ≤ l)
  | none => false

/-- Annex II: the C limit is lower than the T limit. -/
theorem smallSeries_C_lt_T (a b : TractorClass) (i j : SpeedIndex) :
    smallSeriesLimit (.C a i) = some 50 ∧ smallSeriesLimit (.T b j) = some 150 := ⟨rfl, rfl⟩

/-- Art. 33(8): the sequential number lies between 1 and the Annex II limit. -/
def sequentialNumberOk (c : Category) (n : Nat) : Bool :=
  match smallSeriesLimit c with
  | some l => decide (1 ≤ n) && decide (n ≤ l)
  | none => false

/-- Art. 37(7): last day for a designated Member State to decide on acceptance, three months
    after receipt. -/
def acceptanceDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 3)

/-- Art. 37(8): acceptance is due unless there are reasonable grounds to believe the national
    requirements are not equivalent. -/
def mustAccept (reasonableGroundsNotEquivalent : Bool) : Bool := !reasonableGroundsNotEquivalent

/-- Art. 37(7): a later receipt never brings the deadline forward. -/
theorem acceptanceDeadline_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b)
    (hol : List Date) : acceptanceDeadline hol a ≤ acceptanceDeadline hol b :=
  periodEnd_mono ha hb h hol _

/-! ## Making available on the market (Arts. 38 to 40) -/

/-- Art. 38: the facts relevant to the making available of a vehicle. -/
structure MarketCase where
  /-- Art. 38(1): EU whole-vehicle type-approval is mandatory or was obtained. -/
  euApprovalApplies : Bool := true
  /-- Art. 38(1): accompanied by a valid certificate of conformity. -/
  validCoc : Bool := true
  /-- Art. 38(2): for armed services, civil defence, fire services or public order forces. -/
  exemptUser : Bool := false
  /-- Art. 38(2): approved as national small series under Art. 37. -/
  smallSeries : Bool := false
  deriving DecidableEq, Repr

/-- Art. 38(1), (2): whether the vehicle may be made available, registered or enter into
    service. -/
def MarketCase.permitted (m : MarketCase) : Bool :=
  !m.euApprovalApplies || m.exemptUser || m.smallSeries || m.validCoc

/-- Art. 38(2): vehicles of the armed services need no certificate of conformity. -/
theorem exempt_user_permitted (m : MarketCase) (h : m.exemptUser = true) : m.permitted = true := by
  simp [MarketCase.permitted, h]

/-- Art. 38(1) second subparagraph: registration may be refused for incomplete vehicles. -/
def registrationMayBeRefused (c : Completion) : Bool := c == .incomplete

/-- Art. 39(2): end-of-series window in months: 24 for complete, 30 for completed vehicles. -/
def eosMonths : Completion → Option Nat
  | .complete => some 24
  | .completed => some 30
  | .incomplete => none

/-- Art. 39(2): the completed window is six months longer. -/
theorem eos_completed_longer : eosMonths .complete = some 24 ∧ eosMonths .completed = some 30 :=
  ⟨rfl, rfl⟩

/-- Art. 39(1): facts of an end-of-series vehicle. -/
structure EosVehicle where
  /-- Art. 3(13) to (15). -/
  completion : Completion := .complete
  /-- Art. 39(1) second subparagraph: within the territory of the Union. -/
  inUnion : Bool := true
  /-- Art. 39(1) second subparagraph: covered by a valid EU type-approval when produced. -/
  validApprovalAtProduction : Bool := true
  /-- Art. 39(1) second subparagraph: registered or entered into service before invalidity. -/
  registeredBeforeInvalidity : Bool := false
  /-- Art. 39(7): ground on which the approval became invalid. -/
  ground : InvalidityGround := .newRequirements
  deriving DecidableEq, Repr

/-- Art. 39(1), (2), (7): whether the vehicle may be registered on `reg`, the approval having
    become invalid on `invalid`. -/
def eosEligible (v : EosVehicle) (invalid reg : Date) : Bool :=
  if v.ground ≠ .newRequirements then false
  else
    match eosMonths v.completion with
    | none => false
    | some n => v.inUnion && v.validApprovalAtProduction && !v.registeredBeforeInvalidity
        && invalid ≤ reg && decide (reg.toDays ≤ (invalid.addMonths n).toDays)

/-- Art. 39(7): only discontinuation under Art. 32(2)(a) qualifies. -/
theorem eosEligible_ground (v : EosVehicle) (a b : Date) (h : eosEligible v a b = true) :
    v.ground = .newRequirements := by
  unfold eosEligible at h
  by_cases hg : v.ground = .newRequirements
  · exact hg
  · simp [hg] at h

/-- Art. 39(3): last day for the national authority to decide, three months after receipt. -/
def eosDecisionDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 3)

/-- Art. 39(4): at most 10 % of the vehicles registered in the two preceding years or 20 per
    Member State, whichever is higher. -/
def eosQuota (registeredTwoPrecedingYears : Nat) : Nat := max (registeredTwoPrecedingYears / 10) 20

/-- Art. 39(4): the quota is at least 20 vehicles. -/
theorem eosQuota_ge (n : Nat) : 20 ≤ eosQuota n := Nat.le_max_right _ _

/-- Art. 39(4): the quota grows with past registrations. -/
theorem eosQuota_mono {a b : Nat} (h : a ≤ b) : eosQuota a ≤ eosQuota b := by
  simp only [eosQuota, Nat.max_def]
  split <;> split <;> omega

/-- Art. 39(4): above 200 registrations, the floor of 10 % is exact: `n` vehicles fit the quota
    exactly when ten times `n` does not exceed the registrations. -/
theorem eosQuota_exact (n N : Nat) (hN : 200 ≤ N) : n ≤ eosQuota N ↔ 10 * n ≤ N := by
  simp only [eosQuota, Nat.max_def]
  split <;> omega

/-- Art. 40(1) to (4): whether a component or separate technical unit may be made available. -/
def componentPermitted (compliantAndMarked forNonCoveredNewVehicles exemptedOrSmallSeriesPermitted
    forUnapprovedOldVehiclesPermitted : Bool) : Bool :=
  compliantAndMarked || forNonCoveredNewVehicles || exemptedOrSmallSeriesPermitted
    || forUnapprovedOldVehiclesPermitted

/-! ## Safeguard, non-conformity and recall (Arts. 41 to 48) -/

/-- Art. 41(6): last day for the other Member States to inform of measures and objections, one
    month after the notification. -/
def informDeadline (hol : List Date) (notified : Date) : Nat := periodEnd hol notified (.months 1)

/-- Art. 41(7): an objection raised within one month of receipt of the information triggers the
    Union safeguard procedure of Art. 42. -/
def triggersUnionProcedure (hol : List Date) (receipt objection : Date) : Bool :=
  decide (objection.toDays ≤ periodEnd hol receipt (.months 1))

/-- Art. 41(4): national measures when the economic operator fails to take adequate corrective
    action within the period set. -/
def nationalMeasuresDue (hol : List Date) (start : Date) (periodMonths : Nat) (today : Date)
    (adequateActionTaken : Bool) : Bool :=
  !adequateActionTaken && decide (periodEnd hol start (.months periodMonths) < today.toDays)

/-- Art. 42(1), (2): outcome of the Commission's evaluation. -/
inductive SafeguardOutcome where
  /-- Art. 42(2): justified; all Member States withdraw the product from their market. -/
  | justified
  /-- Art. 42(2): unjustified; the Member State withdraws or adapts its measure. -/
  | unjustified
  deriving DecidableEq, Repr

/-- Art. 42(2): whether every Member State must withdraw the product. -/
def allStatesWithdraw : SafeguardOutcome → Bool
  | .justified => true
  | .unjustified => false

/-- Art. 43(3): one month to inform of measures on compliant products presenting a serious
    risk. -/
def seriousRiskInfoDeadline (hol : List Date) (measure : Date) : Nat :=
  periodEnd hol measure (.months 1)

/-- Art. 44(3), (5): the granting authority acts within three months of a request. -/
def conformityActionDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 3)

/-- Art. 44(2): deviations from the certificate or information package are non-conformity. -/
def nonConforming (deviatesFromCertificateOrPackage : Bool) : Bool := deviatesFromCertificateOrPackage

/-- Art. 47(4): after a withdrawal following an insufficient recall, notice within one month. -/
def withdrawalNoticeDeadline (hol : List Date) (withdrawal : Date) : Nat :=
  periodEnd hol withdrawal (.months 1)

/-- Art. 48(1), (2): a decision is lawful in form only if reasoned and notified with the
    remedies and time limits. -/
def decisionFormOk (reasoned notifiedWithRemedies : Bool) : Bool := reasoned && notifiedWithRemedies

/-- Art. 45(1), (3): parts or equipment posing a serious risk to essential systems need an
    authorisation, unless original or type-approved for that aspect. -/
def partNeedsAuthorisation (seriousRisk original typeApprovedForAspect : Bool) : Bool :=
  seriousRisk && !original && !typeApprovedForAspect

/-- Art. 45(1): whether the part may be placed on the market. -/
def partPermitted (seriousRisk original typeApprovedForAspect authorised : Bool) : Bool :=
  !partNeedsAuthorisation seriousRisk original typeApprovedForAspect || authorised

/-- Art. 45(3): original parts never need an authorisation. -/
theorem original_parts_free (r t a : Bool) : partPermitted r true t a = true := by
  simp [partPermitted, partNeedsAuthorisation]

/-- Art. 46(1): one application per type of part, to one approval authority. -/
def partApplicationAdmissible (otherApplicationsForPartType : Nat) : Bool :=
  otherApplicationsForPartType == 0

/-- Art. 46(1) second subparagraph: copy of the authorisation within one month of a request. -/
def partCopyDeadline (hol : List Date) (request : Date) : Nat := periodEnd hol request (.months 1)

/-! ## International regulations (Arts. 49, 50) -/

/-- Art. 49(2), Art. 50(1): a UNECE approval or a complete approved OECD test report is
    accepted in place of the corresponding requirement. -/
def alternativeAccepted (uneceApproval oecdReportApproved : Bool) : Bool :=
  uneceApproval || oecdReportApproved

/-! ## Repair and maintenance information (Art. 53) -/

/-- Art. 53(1): access to repair and maintenance information, except for small series. -/
def rmiRequired (smallSeries : Bool) : Bool := !smallSeries

/-- Art. 53(8): proof of compliance within six months from the date of approval if not
    available at application. -/
def rmiProofDeadline (approval : Date) : Date := approval.addMonths 6

/-- Art. 53(11): independent repairers access the central records free of charge. -/
def recordsAccessFeeLawful (feeCents : Nat) : Bool := feeCents == 0

/-! ## Technical services (Arts. 59, 60, 62) -/

/-- Art. 59(1): categories of activities of technical services. -/
inductive ServiceCategory where
  /-- Art. 59(1)(a): tests in their own facilities. -/
  | A
  /-- Art. 59(1)(b): supervision of tests at the manufacturer or a third party. -/
  | B
  /-- Art. 59(1)(c): assessment of conformity of production procedures. -/
  | C
  /-- Art. 59(1)(d): tests or inspections for surveillance of conformity of production. -/
  | D
  deriving DecidableEq, Repr

/-- Art. 60(1): an accredited in-house technical service may be designated only for category A
    activities where self-testing is allowed. -/
def inHouseDesignable (c : ServiceCategory) (selfTestingAllowed : Bool) : Bool :=
  c == .A && selfTestingAllowed

/-- Art. 60(1): an in-house service is never designated for category B, C or D. -/
theorem inHouse_only_A (c : ServiceCategory) (s : Bool) (h : inHouseDesignable c s = true) :
    c = .A := by
  cases c <;> simp_all [inHouseDesignable]

/-- Art. 62(2): the assessment report is reviewed at least every three years. -/
def assessmentReviewDue (lastReview : Date) : Date := lastReview.addMonths 36

/-! ## Penalties (Art. 72) -/

/-- Art. 72(2): types of infringement subject to penalties. -/
inductive Infringement where
  /-- Art. 72(2)(a): false declarations in approval or recall procedures. -/
  | falseDeclarations
  /-- Art. 72(2)(b): falsifying test results. -/
  | falsifiedTests
  /-- Art. 72(2)(c): withholding data or specifications. -/
  | withholdingData
  /-- Art. 72(2)(d): defeat devices. -/
  | defeatDevices
  /-- Art. 72(2)(e): refusal to provide access to information. -/
  | refusingAccess
  /-- Art. 72(2)(f): making available without approval, or falsifying documents or markings. -/
  | unapprovedOrFalsified
  deriving DecidableEq, Repr

/-- Art. 72(2): the six listed infringements. -/
def infringements : List Infringement :=
  [.falseDeclarations, .falsifiedTests, .withholdingData, .defeatDevices, .refusingAccess,
   .unapprovedOrFalsified]

/-- Art. 72(2): the list is complete. -/
theorem infringements_complete (i : Infringement) : i ∈ infringements := by
  cases i <;> decide

end EuLaw.Transport.Tractors
