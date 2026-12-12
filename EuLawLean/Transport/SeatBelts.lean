import EuLawLean.Time.Calendar
import EuLawLean.InternalMarket.VehicleTypeApproval

/-!
# Directive 91/671/EEC: compulsory use of safety belts and child-restraint systems

Source: Council Directive 91/671/EEC of 16 December 1991 relating to the compulsory use of safety
belts and child-restraint systems in vehicles, OJ L 373, 31.12.1991, p. 26,
ELI <http://data.europa.eu/eli/dir/1991/671/oj>, CELEX 31991L0671.

Version used: the consolidated text 01991L0671-20140320, retrieved from CELLAR, which includes
Directive 2003/20/EC (M1, OJ L 115, 9.5.2003, p. 63) and Commission Implementing Directive
2014/37/EU (M2, OJ L 59, 28.2.2014, p. 32), which rewrote Art. 2(1)(a)(i) and Art. 2(1)(c) to
admit UNECE Regulation 129. CELLAR records no amending act after Implementing Directive 2014/37,
so the consolidated text is complete. Art. 4 is shown as deleted in the consolidated text.
Pending proposals were not checked against their text; none is modelled. CELLAR links no
judgment of the Court of Justice to this Directive; none is cited.

## Units

Heights in centimetres, masses of children in grams (the mass groups of Art. 1(3) overlap and
are bounded in kilograms), ages in completed years.

## Checked figures and rules

* Art. 1(1): motor vehicles of categories M1, M2, M3, N1, N2 and N3, intended for use on the
  road, with at least four wheels and a maximum design speed exceeding 25 km/h.
  Art. 1(2): definitions of Directive 77/541 and "rearward-facing". Art. 1(3): the five mass
  groups 0 (less than 10 kg), 0+ (less than 13 kg), I (9 to 18 kg), II (15 to 25 kg) and III
  (22 to 36 kg). Art. 1(4): integral and non-integral classes.
* Art. 2(1)(a)(i): in M1, N1, N2 and N3 vehicles all occupants use the safety systems provided;
  children less than 150 cm in vehicles fitted with safety systems are restrained by a child
  restraint suited to them, by mass group for restraints approved under point (c)(i) and by the
  manufacturer's size range and maximum occupant mass for restraints approved under point
  (c)(ii); in vehicles not fitted, children under three may not be transported and children of
  three and over and less than 150 cm sit elsewhere than in a front seat.
* Art. 2(1)(a)(ii): Member States may let children of at least 135 cm and less than 150 cm use an
  adult belt. Art. 2(1)(a)(iii): Member States may waive child restraints in taxis; in taxis not
  fitted with restraint systems children sit elsewhere than in a front seat.
* Art. 2(1)(b): no rearward-facing child restraint in a passenger seat protected by a front air
  bag unless the air bag has been deactivated.
* Art. 2(1)(c): approval under UNECE Regulation 44/03 or Directive 77/541 (point (i)) or UNECE
  Regulation 129 (point (ii)); installation according to the manufacturer's fitting information.
  Art. 2(1)(d): national standards may be permitted until 9 May 2008.
* Art. 2(2)(a): in M2 and M3 vehicles occupants aged three and over use the safety systems
  provided while seated; child restraints approved under paragraph (1)(c) and (d).
  Art. 2(2)(b): passengers informed by at least one of four means; signs or the Annex pictogram
  displayed at every seating position (white figure on a blue background).
* Art. 3: vehicles registered in a third country are covered.
* Art. 5: exemption certificate for serious medical reasons, valid in every Member State,
  stating its period of validity and bearing the symbol.
* Art. 6: six grounds of exemption granted with the Commission's agreement; the fourth (third
  child in the rear of M1 or N1) and fifth (occasional short-distance transport) are transcribed
  condition by condition.
* Art. 6a: temporary exemptions for M2 and M3 local transport, with the Commission's agreement,
  for at most five years from 9 May 2003. Art. 6b: temporary exemptions for the rear seats of M1
  and N1, for at most six years from 9 May 2003, without the Commission's agreement.
* Art. 7: Commission report by 1 August 1994. Art. 7a(1): Articles 2 and 6 adaptable by the
  committee procedure. Art. 7b(2): Articles 5 and 7 of Decision 1999/468, with the period of
  Art. 5(6) of that Decision set at three months.
* Art. 8(1): transposition before 1 January 1993. Art. 9: addressed to the Member States.

## Assumptions

* Categories: Art. 1(1) refers to Annex II to Directive 70/156; the category names are reused
  from `InternalMarket.VehicleTypeApproval`, assuming they carry the same meaning.
* "Fitted with safety systems" (Art. 2(1)(a)(i), second and third subparagraphs) is a property
  of the vehicle; "the safety systems provided" (first subparagraph, Art. 2(2)(a)) is read seat
  by seat. In a vehicle fitted with safety systems the child rules apply whatever the seat.
* Art. 2(1)(a)(iii) lifts only the child-restraint requirement: in a taxi fitted with restraint
  systems a child still uses the adult belt provided at the seat; the ban on carrying children
  under three in vehicles not fitted with safety systems still applies in taxis.
* "Without prejudice to point (ii)" in Art. 2(1)(a)(i) is read as letting a child of at least
  135 cm, where the Member State uses point (ii), sit in a front seat of a vehicle not fitted with
  safety systems; in a taxi using point (iii) the second sentence of point (iii) prevails and the
  child sits in the rear. The taxi option can therefore be stricter (`taxi_option_not_monotone`).
* Art. 2(1)(b): carriage is allowed only if the air bag is deactivated, whether manually or
  automatically; the input `frontAirbagActive` is true when the seat is protected by an air bag
  that is not deactivated.
* Art. 1(3): "from 9 kg to 18 kg" and the like are inclusive at both ends.
* Art. 2(1)(d): "until 9 May 2008" is inclusive, judged on the date of use. National approvals
  are suited by mass group, like approvals under point (c)(i).
* Suitability under Art. 2(1)(a)(i): an R129 restraint suits a child whose height is within the
  manufacturer's size range and whose mass does not exceed the maximum occupant mass.
* Art. 6, fourth indent: "two child restraints are fitted" is read as exactly two; the fifth
  indent has no height limit and covers M1 and N1 only. The other four grounds are open-textured
  and taken as Boolean inputs. An exemption under Art. 5 or a granted Art. 6 exemption whose
  conditions are met lifts the Art. 2 duties for the situation it covers; the fourth and fifth
  indents are judged on the actual occupant, seat and restraint. In a bus the seat is treated as
  a front seat for Art. 6, which only matters for the fourth and fifth indents, closed to M2 and
  M3 anyway.
* Art. 2(1)(a)(iii): in a taxi a child restraint that is used must still meet point (i).
* Art. 7 "by 1 August 1994" is inclusive; Art. 8(1) "before 1 January 1993" is strict.
-/

namespace EuLaw.Transport.SeatBelts

open EuLaw.Time
open EuLaw.InternalMarket.VehicleTypeApproval (Category)

/-! ## Art. 1 and Art. 3: scope -/

/-- Art. 3: where the vehicle is registered; third-country vehicles are also covered. -/
inductive Registration where
  /-- Art. 3: registered in a Member State. -/
  | memberState
  /-- Art. 3: registered in a third country. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 1(1): the features of a vehicle that decide the scope. -/
structure Vehicle where
  /-- Art. 1(1): the category of Annex II to Directive 70/156. -/
  category : Category
  /-- Art. 1(1): number of wheels. -/
  wheels : Nat
  /-- Art. 1(1): maximum design speed in km/h. -/
  maxDesignSpeedKmh : Nat
  /-- Art. 1(1): intended for use on the road. -/
  roadUse : Bool
  /-- Art. 3: State of registration. -/
  registration : Registration
  deriving DecidableEq, Repr

/-- Art. 1(1): the six categories covered (M1, M2, M3, N1, N2, N3). -/
def coveredCategory : Category → Bool
  | .M1 | .M2 | .M3 | .N1 | .N2 | .N3 => true
  | _ => false

/-- Art. 1(1): the Directive applies to the vehicle. -/
def inScope (v : Vehicle) : Bool :=
  coveredCategory v.category && v.roadUse && decide (4 ≤ v.wheels) &&
    decide (25 < v.maxDesignSpeedKmh)

/-- Art. 2(1): the categories of paragraph 1 (M1, N1, N2, N3). -/
def para1Category : Category → Bool
  | .M1 | .N1 | .N2 | .N3 => true
  | _ => false

/-- Art. 2(2): the categories of paragraph 2 (M2, M3). -/
def para2Category : Category → Bool
  | .M2 | .M3 => true
  | _ => false

/-- Art. 6, fourth and fifth indents, and Art. 6b: M1 and N1 vehicles. -/
def isM1orN1 : Category → Bool
  | .M1 | .N1 => true
  | _ => false

/-- Art. 3: scope does not depend on the State of registration. -/
theorem art3_registration_irrelevant (v : Vehicle) (r : Registration) :
    inScope { v with registration := r } = inScope v := rfl

/-- Art. 1(1) and Art. 2: every covered category falls under exactly one of paragraphs 1 and 2. -/
theorem para1_xor_para2 (c : Category) (h : coveredCategory c = true) :
    para1Category c ≠ para2Category c := by
  cases c <;> simp_all [coveredCategory, para1Category, para2Category]

/-! ## Art. 1(3) and (4): mass groups and classes of child restraints -/

/-- Art. 1(3): the five mass groups. -/
inductive MassGroup where
  /-- Art. 1(3)(a): less than 10 kg. -/
  | g0
  /-- Art. 1(3)(b): less than 13 kg. -/
  | g0plus
  /-- Art. 1(3)(c): 9 kg to 18 kg. -/
  | gI
  /-- Art. 1(3)(d): 15 kg to 25 kg. -/
  | gII
  /-- Art. 1(3)(e): 22 kg to 36 kg. -/
  | gIII
  deriving DecidableEq, Repr

/-- Art. 1(3): a child of the given mass (grams) belongs to the group. -/
def MassGroup.fits : MassGroup → Nat → Bool
  | .g0, m => decide (m < 10000)
  | .g0plus, m => decide (m < 13000)
  | .gI, m => decide (9000 ≤ m ∧ m ≤ 18000)
  | .gII, m => decide (15000 ≤ m ∧ m ≤ 25000)
  | .gIII, m => decide (22000 ≤ m ∧ m ≤ 36000)

/-- Art. 1(3): every child up to 36 kg belongs to at least one group. -/
theorem exists_group (m : Nat) (h : m ≤ 36000) : ∃ g : MassGroup, g.fits m = true := by
  by_cases h1 : m < 10000
  · exact ⟨.g0, by simp [MassGroup.fits, h1]⟩
  by_cases h2 : m ≤ 18000
  · exact ⟨.gI, by simp [MassGroup.fits]; omega⟩
  by_cases h3 : m ≤ 25000
  · exact ⟨.gII, by simp [MassGroup.fits]; omega⟩
  · exact ⟨.gIII, by simp [MassGroup.fits]; omega⟩

/-- Art. 1(3): no group covers a child above 36 kg. -/
theorem no_group_above (m : Nat) (h : 36000 < m) (g : MassGroup) : g.fits m = false := by
  cases g <;> simp [MassGroup.fits] <;> omega

/-- Art. 1(3): the groups are not exclusive; a 9,5 kg child is in groups 0, 0+ and I. -/
theorem groups_overlap :
    MassGroup.g0.fits 9500 = true ∧ MassGroup.g0plus.fits 9500 = true ∧
      MassGroup.gI.fits 9500 = true := by decide

/-- Art. 1(4): the two classes of child restraints. -/
inductive RestraintClass where
  /-- Art. 1(4)(a): integral class. -/
  | integral
  /-- Art. 1(4)(b): non-integral class, completed by an adult belt. -/
  | nonIntegral
  deriving DecidableEq, Repr

/-! ## Art. 2(1)(c) and (d): approval of child restraints -/

/-- Art. 2(1)(c) and (d): the approval standard of a child restraint. -/
inductive Approval where
  /-- Art. 2(1)(c)(i): UNECE Regulation 44/03. -/
  | unR44_03
  /-- Art. 2(1)(c)(i): Directive 77/541/EEC. -/
  | dir77_541
  /-- Art. 2(1)(c)(ii): UNECE Regulation 129. -/
  | unR129
  /-- Art. 2(1)(d): national standards, or national standards equivalent to Regulation 44/03 or
  Directive "75/541/EEC" (as the text reads). -/
  | national
  /-- Art. 2(1)(c): no recognised approval. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 2(1)(d): last day on which national standards may be permitted. -/
def nationalStandardsEnd : Date := ⟨2008, 5, 9⟩

/-- Art. 2(1)(c) and (d): the approval is accepted on the date of use; national standards only
where the Member State permits them, until 9 May 2008. -/
def approvalAccepted (msNational : Bool) (d : Date) : Approval → Bool
  | .unR44_03 | .dir77_541 | .unR129 => true
  | .national => msNational && decide (d ≤ nationalStandardsEnd)
  | .none => false

/-- Art. 2(1)(d): national standards are never accepted after 9 May 2008. -/
theorem national_not_after (b : Bool) (d : Date) (h : nationalStandardsEnd < d) :
    approvalAccepted b d .national = false := by
  have h' : ¬ d ≤ nationalStandardsEnd := by
    show ¬ (d.toDays ≤ nationalStandardsEnd.toDays)
    have : nationalStandardsEnd.toDays < d.toDays := h
    omega
  simp [approvalAccepted, h']

/-- Art. 2(1)(c): the harmonised approvals are accepted on every date. -/
theorem harmonised_always (b : Bool) (d : Date) :
    approvalAccepted b d .unR44_03 = true ∧ approvalAccepted b d .dir77_541 = true ∧
      approvalAccepted b d .unR129 = true := ⟨rfl, rfl, rfl⟩

/-- Art. 1(4), Art. 2(1)(a)(i), (b), (c): a child restraint and the information on it. -/
structure ChildRestraint where
  /-- Art. 1(4): integral or non-integral. -/
  cls : RestraintClass
  /-- Art. 2(1)(c), (d): approval standard. -/
  approval : Approval
  /-- Art. 1(3), Art. 2(1)(a)(i): mass groups of a restraint approved under (c)(i) or (d). -/
  massGroups : List MassGroup
  /-- Art. 2(1)(a)(i): lower end of the manufacturer's size range (cm), for (c)(ii). -/
  minHeightCm : Nat
  /-- Art. 2(1)(a)(i): upper end of the manufacturer's size range (cm), for (c)(ii). -/
  maxHeightCm : Nat
  /-- Art. 2(1)(a)(i): maximum occupant mass (grams), for (c)(ii). -/
  maxOccupantMassG : Nat
  /-- Art. 1(2), Art. 2(1)(b): rearward-facing. -/
  rearwardFacing : Bool
  /-- Art. 2(1)(c), second subparagraph: installed according to the fitting information. -/
  installedPerFittingInfo : Bool
  deriving DecidableEq, Repr

/-! ## Occupants, seats and Member State options -/

/-- Art. 2: an occupant. -/
structure Occupant where
  /-- Art. 2(1)(a)(i), Art. 2(2)(a): age in completed years. -/
  ageYears : Nat
  /-- Art. 2(1)(a)(i), (ii): height in cm. -/
  heightCm : Nat
  /-- Art. 1(3): mass in grams. -/
  massG : Nat
  deriving DecidableEq, Repr

/-- Art. 2(1)(a)(i), (b): the seat occupied. -/
structure Seat where
  /-- Art. 2(1)(a)(i), (iii): a front seat. -/
  front : Bool
  /-- Art. 2(1)(a)(i): a safety system is provided at this seat. -/
  systemProvided : Bool
  /-- Art. 2(1)(b): passenger seat protected by a front air bag that is not deactivated. -/
  frontAirbagActive : Bool
  deriving DecidableEq, Repr

/-- Art. 2: how the occupant is restrained. -/
inductive Restraint where
  /-- No restraint. -/
  | nothing
  /-- Art. 2(1)(a)(ii): an adult safety belt. -/
  | adultBelt
  /-- Art. 2(1)(a)(i): a child-restraint system. -/
  | childRestraint (r : ChildRestraint)
  deriving DecidableEq, Repr

/-- Art. 2(1)(a)(ii), (iii) and (d): the options each Member State may take up. -/
structure Options where
  /-- Art. 2(1)(a)(ii): adult belt from 135 cm. -/
  adultBelt135 : Bool
  /-- Art. 2(1)(a)(iii): no child restraint in taxis. -/
  taxi : Bool
  /-- Art. 2(1)(d): national standards until 9 May 2008. -/
  nationalStandards : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1): the journey in an M1, N1, N2 or N3 vehicle. -/
structure Journey where
  /-- Art. 2(1)(a)(i): the vehicle is fitted with safety systems. -/
  vehicleFitted : Bool
  /-- Art. 2(1)(a)(iii): the vehicle is a taxi. -/
  taxi : Bool
  /-- Date of use. -/
  date : Date
  deriving DecidableEq, Repr

/-! ## Art. 2(1): M1, N1, N2 and N3 vehicles -/

/-- Art. 2(1)(a)(i), first subparagraph: an occupant of 150 cm or more uses the safety system
provided at the seat. -/
def usesProvided (seat : Seat) : Restraint → Bool
  | .nothing => !seat.systemProvided
  | _ => true

/-- Art. 2(1)(a)(i), second subparagraph: the child restraint suits the child, by mass group for
approvals under (c)(i) and (d), by size range and maximum occupant mass for (c)(ii). -/
def suitable (r : ChildRestraint) (p : Occupant) : Bool :=
  match r.approval with
  | .unR129 => decide (r.minHeightCm ≤ p.heightCm ∧ p.heightCm ≤ r.maxHeightCm ∧
      p.massG ≤ r.maxOccupantMassG)
  | .none => false
  | _ => r.massGroups.any (fun g => g.fits p.massG)

/-- Art. 2(1)(a)(i), second subparagraph: the child is restrained by a suitable child restraint. -/
def childRestrained (p : Occupant) : Restraint → Bool
  | .childRestraint r => suitable r p
  | _ => false

/-- Art. 2(1)(a)(ii): a child of at least 135 cm uses an adult belt where the Member State allows. -/
def art2_1a_ii (o : Options) (p : Occupant) : Restraint → Bool
  | .adultBelt => o.adultBelt135 && decide (135 ≤ p.heightCm)
  | _ => false

/-- Art. 2(1)(a)(iii), first sentence: in a taxi fitted with restraint systems, where the Member
State allows, no child restraint is needed, but the adult belt provided is used; a child
restraint that is used is judged under point (i). -/
def art2_1a_iii (o : Options) (j : Journey) (seat : Seat) (r : Restraint) : Bool :=
  o.taxi && j.taxi &&
    match r with
    | .adultBelt => true
    | .nothing => !seat.systemProvided
    | .childRestraint _ => false

/-- Art. 2(1)(a)(i), third subparagraph, and (iii), second sentence: seating of a child in a
vehicle not fitted with safety systems. -/
def unfittedSeating (o : Options) (j : Journey) (seat : Seat) (p : Occupant) : Bool :=
  decide (3 ≤ p.ageYears) &&
    (!seat.front || (!(o.taxi && j.taxi) && o.adultBelt135 && decide (135 ≤ p.heightCm)))

/-- Art. 2(1)(a): the rule for the occupant, by height and fitting of the vehicle. -/
def art2_1aOk (o : Options) (j : Journey) (seat : Seat) (p : Occupant) (r : Restraint) : Bool :=
  if p.heightCm < 150 then
    if j.vehicleFitted then
      childRestrained p r || art2_1a_ii o p r || art2_1a_iii o j seat r
    else unfittedSeating o j seat p
  else usesProvided seat r

/-- Art. 2(1)(b): no rearward-facing child restraint in front of an active front air bag. -/
def art2_1bOk (seat : Seat) : Restraint → Bool
  | .childRestraint r => !(r.rearwardFacing && seat.frontAirbagActive)
  | _ => true

/-- Art. 2(1)(c) first subparagraph, (d), Art. 2(2)(a): a child restraint used is approved. -/
def crsApproved (o : Options) (d : Date) : Restraint → Bool
  | .childRestraint r => approvalAccepted o.nationalStandards d r.approval
  | _ => true

/-- Art. 2(1)(c), second subparagraph: a child restraint used is installed according to the
manufacturer's fitting information. -/
def crsInstalled : Restraint → Bool
  | .childRestraint r => r.installedPerFittingInfo
  | _ => true

/-- Art. 2(1): compliance of an occupant of an M1, N1, N2 or N3 vehicle, points (a) to (d). -/
def art2_1Compliant (o : Options) (j : Journey) (seat : Seat) (p : Occupant) (r : Restraint) :
    Bool :=
  art2_1aOk o j seat p r && art2_1bOk seat r && crsApproved o j.date r && crsInstalled r

/-! ## Art. 2(2): M2 and M3 vehicles -/

/-- Art. 2(2)(a): the restraint is a safety system. -/
def usesSystem : Restraint → Bool
  | .nothing => false
  | _ => true

/-- Art. 2(2)(a): occupants aged three and over use the safety systems provided while seated;
child restraints are approved under paragraph (1)(c) and (d). -/
def art2_2aOk (o : Options) (d : Date) (p : Occupant) (seated systemProvided : Bool)
    (r : Restraint) : Bool :=
  (!(decide (3 ≤ p.ageYears) && seated && systemProvided) || usesSystem r) && crsApproved o d r

/-- Art. 2(2)(b), fourth indent, and the Annex: signs or the pictogram. -/
structure Signs where
  /-- Art. 2(2)(b): prominently displayed at every seating position. -/
  atEverySeat : Bool
  /-- Annex: the Community pictogram is used. -/
  pictogram : Bool
  /-- Annex: white figure on a blue background. -/
  whiteOnBlue : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2)(b), fourth indent, and the Annex: the signs meet the requirements. -/
def Signs.ok (s : Signs) : Bool := s.atEverySeat && (!s.pictogram || s.whiteOnBlue)

/-- Art. 2(2)(b): the four means of informing passengers. -/
inductive InfoMeans where
  /-- Art. 2(2)(b), first indent: by the driver. -/
  | driver
  /-- Art. 2(2)(b), second indent: by the conductor, courier or group leader. -/
  | conductor
  /-- Art. 2(2)(b), third indent: by audio-visual means. -/
  | audioVisual
  /-- Art. 2(2)(b), fourth indent: by signs or the pictogram. -/
  | signs (s : Signs)
  deriving DecidableEq, Repr

/-- Art. 2(2)(b): passengers are informed in at least one of the ways listed. -/
def informed (means : List InfoMeans) : Bool :=
  means.any fun
    | .signs s => s.ok
    | _ => true

/-- Art. 2(2)(a): a child under three in an M2 or M3 vehicle has no duty to use a system. -/
theorem bus_under_three_no_duty (o : Options) (d : Date) (p : Occupant) (seated prov : Bool)
    (h : p.ageYears < 3) : art2_2aOk o d p seated prov .nothing = true := by
  have : ¬ 3 ≤ p.ageYears := by omega
  simp [art2_2aOk, crsApproved, this]

/-- Art. 2(2)(a): a standing passenger has no duty to use a system. -/
theorem bus_standing_no_duty (o : Options) (d : Date) (p : Occupant) (prov : Bool) :
    art2_2aOk o d p false prov .nothing = true := by
  simp [art2_2aOk, crsApproved]

/-! ## Art. 5: medical exemption -/

/-- Art. 5: an exemption certificate for serious medical reasons. -/
structure MedicalCertificate where
  /-- Art. 5: the issuing Member State; the certificate is valid in all. -/
  issuingMemberState : String
  /-- Art. 5: issued by the competent authorities. -/
  byCompetentAuthority : Bool
  /-- Art. 5: for serious medical reasons. -/
  seriousMedicalReasons : Bool
  /-- Art. 5: start of the period of validity. -/
  validFrom : Date
  /-- Art. 5: end of the period of validity, which must be indicated. -/
  validUntil : Option Date
  /-- Art. 5: bears the symbol. -/
  bearsSymbol : Bool
  deriving DecidableEq, Repr

/-- Art. 5: the certificate exempts its holder from Art. 2 on the date. -/
def medicalExempt (c : MedicalCertificate) (d : Date) : Bool :=
  c.byCompetentAuthority && c.seriousMedicalReasons && c.bearsSymbol &&
    match c.validUntil with
    | some u => decide (c.validFrom ≤ d) && decide (d ≤ u)
    | none => false

/-- Art. 5: a certificate is valid in every Member State, whichever issued it. -/
theorem medical_mutual_recognition (c : MedicalCertificate) (s : String) (d : Date) :
    medicalExempt { c with issuingMemberState := s } d = medicalExempt c d := rfl

/-- Art. 5: a certificate that does not indicate its period of validity exempts no one. -/
theorem medical_needs_validity (c : MedicalCertificate) (d : Date) (h : c.validUntil = none) :
    medicalExempt c d = false := by
  simp [medicalExempt, h]

/-! ## Art. 6: exemptions with the Commission's agreement -/

/-- Art. 6: the six grounds of exemption. -/
inductive Art6Ground where
  /-- Art. 6, first indent: specific physical conditions or circumstances of limited duration. -/
  | physicalOrTemporary
  /-- Art. 6, second indent: certain types of occupation. -/
  | occupation
  /-- Art. 6, third indent: police, security or emergency services. -/
  | emergencyServices
  /-- Art. 6, fourth indent: a third child in the rear of an M1 or N1 vehicle. -/
  | thirdChild
  /-- Art. 6, fifth indent: occasional transport over a short distance. -/
  | occasionalShortDistance
  /-- Art. 6, sixth indent: M2 and M3 local urban transport or standing passengers. -/
  | busLocalOrStanding
  deriving DecidableEq, Repr

/-- Art. 6: the facts, other than the vehicle, occupant, seat and restraint, of the situation an
exemption is meant to cover. -/
structure Art6Facts where
  /-- Art. 6, fourth indent: child restraints fitted in the rear. -/
  restraintsInRear : Nat
  /-- Art. 6, fourth indent: lack of space prevents fitting a third. -/
  noSpaceForThird : Bool
  /-- Art. 6, fifth indent: occasional transport over a short distance. -/
  occasionalShort : Bool
  /-- Art. 6, fifth indent: no or not enough child restraints in the vehicle. -/
  restraintsLacking : Bool
  /-- Art. 6, sixth indent: local urban transport or standing allowed. -/
  urbanOrStanding : Bool
  /-- Art. 6, first to third indents: the open-textured ground is made out. -/
  qualitativeGround : Bool
  deriving DecidableEq, Repr

/-- Art. 6, fourth and fifth indents: the child uses an adult safety belt. -/
def isAdultBelt : Restraint → Bool
  | .adultBelt => true
  | _ => false

/-- Art. 6: the conditions of each ground, judged on the actual vehicle category, occupant,
seat (front or not) and restraint. -/
def Art6Ground.conditions (g : Art6Ground) (cat : Category) (p : Occupant) (front : Bool)
    (r : Restraint) (c : Art6Facts) : Bool :=
  match g with
  | .thirdChild => isM1orN1 cat && !front && isAdultBelt r &&
      decide (c.restraintsInRear = 2) && c.noSpaceForThird && decide (3 ≤ p.ageYears) &&
      decide (p.heightCm < 150)
  | .occasionalShortDistance => isM1orN1 cat && !front && isAdultBelt r &&
      decide (3 ≤ p.ageYears) && c.occasionalShort && c.restraintsLacking
  | .busLocalOrStanding => para2Category cat && c.urbanOrStanding
  | _ => c.qualitativeGround

/-- Art. 6: an exemption granted by a Member State for transport in its territory. -/
structure Art6Exemption where
  /-- Art. 6: the ground relied on. -/
  ground : Art6Ground
  /-- Art. 6: granted with the Commission's agreement. -/
  commissionAgreement : Bool
  /-- Art. 6: the facts of the situation. -/
  facts : Art6Facts
  deriving DecidableEq, Repr

/-- Art. 6: the exemption covers the occupant in the vehicle, seat and restraint. -/
def art6Covers (e : Art6Exemption) (cat : Category) (p : Occupant) (front : Bool)
    (r : Restraint) : Bool :=
  e.commissionAgreement && e.ground.conditions cat p front r e.facts

/-- Art. 6: without the Commission's agreement no exemption covers anything. -/
theorem art6_needs_agreement (e : Art6Exemption) (cat : Category) (p : Occupant)
    (front : Bool) (r : Restraint) (h : e.commissionAgreement = false) :
    art6Covers e cat p front r = false := by
  simp [art6Covers, h]

/-- Art. 6, fourth and fifth indents: never a child under three. -/
theorem child_grounds_from_three (g : Art6Ground)
    (hg : g = .thirdChild ∨ g = .occasionalShortDistance) (cat : Category) (p : Occupant)
    (front : Bool) (r : Restraint) (c : Art6Facts) (h : p.ageYears < 3) :
    g.conditions cat p front r c = false := by
  have : ¬ 3 ≤ p.ageYears := by omega
  rcases hg with rfl | rfl <;> simp [Art6Ground.conditions, this]

/-- Art. 6, fourth and fifth indents: only the adult belt, in a seat other than a front seat. -/
theorem child_grounds_adult_belt_rear (g : Art6Ground)
    (hg : g = .thirdChild ∨ g = .occasionalShortDistance) (cat : Category) (p : Occupant)
    (front : Bool) (r : Restraint) (c : Art6Facts)
    (h : g.conditions cat p front r c = true) : r = .adultBelt ∧ front = false := by
  cases r <;> rcases hg with rfl | rfl <;> cases front <;>
    simp_all [Art6Ground.conditions, isAdultBelt]

/-- Art. 6, fourth and fifth indents: never in an M2 or M3 vehicle. -/
theorem child_grounds_not_bus (g : Art6Ground)
    (hg : g = .thirdChild ∨ g = .occasionalShortDistance) (cat : Category) (p : Occupant)
    (front : Bool) (r : Restraint) (c : Art6Facts) (hc : para2Category cat = true) :
    g.conditions cat p front r c = false := by
  cases cat <;> rcases hg with rfl | rfl <;>
    simp_all [Art6Ground.conditions, isM1orN1, para2Category]

/-! ## Art. 6a and 6b: temporary exemptions -/

/-- Art. 6a and 6b: the date from which the periods run. -/
def tempExemptionBase : Date := ⟨2003, 5, 9⟩

/-- Art. 6a: latest end of an exemption, five years from 9 May 2003. -/
def art6aLimit : Date := tempExemptionBase.addMonths 60

/-- Art. 6b: latest end of an exemption, six years from 9 May 2003. -/
def art6bLimit : Date := tempExemptionBase.addMonths 72

/-- Art. 6a: the limit is 9 May 2008. -/
theorem art6aLimit_eq : art6aLimit = ⟨2008, 5, 9⟩ := by decide

/-- Art. 6b: the limit is 9 May 2009. -/
theorem art6bLimit_eq : art6bLimit = ⟨2009, 5, 9⟩ := by decide

/-- Art. 6a and 6b: the M2 and M3 limit ends before the M1 and N1 limit. -/
theorem art6a_before_art6b : art6aLimit < art6bLimit := by decide

/-- Art. 6a and 6b: a temporary exemption granted by a Member State. -/
structure TempExemption where
  /-- Art. 6a, 6b: the vehicle category. -/
  category : Category
  /-- Art. 6a: local transport operations, particularly school buses, for seated children. -/
  localChildTransport : Bool
  /-- Art. 6b: seats other than the front seats only. -/
  rearSeatsOnly : Bool
  /-- Art. 6a: the Commission's agreement. -/
  commissionAgreement : Bool
  /-- Art. 6a, 6b: end of the period of validity set by the Member State. -/
  validUntil : Date
  deriving DecidableEq, Repr

/-- Art. 6a: a lawful exemption for M2 and M3 local transport of seated children. -/
def art6aLawful (e : TempExemption) : Bool :=
  para2Category e.category && e.localChildTransport && e.commissionAgreement &&
    decide (e.validUntil ≤ art6aLimit)

/-- Art. 6b: a lawful exemption for the rear seats of M1 and N1 vehicles; no Commission
agreement is required. -/
def art6bLawful (e : TempExemption) : Bool :=
  isM1orN1 e.category && e.rearSeatsOnly && decide (e.validUntil ≤ art6bLimit)

/-- Art. 6a and 6b: a lawful exemption is in force on the date. -/
def tempActive (lawful : Bool) (e : TempExemption) (d : Date) : Bool :=
  lawful && decide (d ≤ e.validUntil)

/-- Art. 6a: no lawful exemption is in force after 9 May 2008. -/
theorem art6a_expired (e : TempExemption) (d : Date) (hd : art6aLimit < d) :
    tempActive (art6aLawful e) e d = false := by
  have hl : art6aLimit.toDays < d.toDays := hd
  simp only [tempActive, art6aLawful, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  by_cases hv : e.validUntil ≤ art6aLimit
  · right
    intro h'
    have h1 : e.validUntil.toDays ≤ art6aLimit.toDays := hv
    have h2 : d.toDays ≤ e.validUntil.toDays := h'
    omega
  · left; right; exact hv

/-- Art. 6b: no lawful exemption is in force after 9 May 2009. -/
theorem art6b_expired (e : TempExemption) (d : Date) (hd : art6bLimit < d) :
    tempActive (art6bLawful e) e d = false := by
  have hl : art6bLimit.toDays < d.toDays := hd
  simp only [tempActive, art6bLawful, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  by_cases hv : e.validUntil ≤ art6bLimit
  · right
    intro h'
    have h1 : e.validUntil.toDays ≤ art6bLimit.toDays := hv
    have h2 : d.toDays ≤ e.validUntil.toDays := h'
    omega
  · left; right; exact hv

/-! ## Combined compliance -/

/-- Art. 2(1), 5 and 6: an occupant of an M1, N1, N2 or N3 vehicle complies, or is exempt. -/
def occupantCompliant (o : Options) (cat : Category) (j : Journey) (seat : Seat)
    (p : Occupant) (r : Restraint) (cert : Option MedicalCertificate)
    (art6 : Option Art6Exemption) : Bool :=
  (match cert with
    | some c => medicalExempt c j.date
    | none => false) ||
  (match art6 with
    | some e => art6Covers e cat p seat.front r
    | none => false) ||
  art2_1Compliant o j seat p r

/-- Art. 2(2), 5 and 6: an occupant of an M2 or M3 vehicle complies, or is exempt. -/
def busOccupantCompliant (o : Options) (cat : Category) (d : Date) (p : Occupant)
    (seated prov : Bool) (r : Restraint) (cert : Option MedicalCertificate)
    (art6 : Option Art6Exemption) : Bool :=
  (match cert with
    | some c => medicalExempt c d
    | none => false) ||
  (match art6 with
    | some e => art6Covers e cat p false r
    | none => false) ||
  art2_2aOk o d p seated prov r

/-! ## Properties of Art. 2(1) -/

/-- Art. 2(1)(b): a rearward-facing child restraint in front of an active air bag is never
compliant. -/
theorem rearward_airbag_never (o : Options) (j : Journey) (seat : Seat) (p : Occupant)
    (r : ChildRestraint) (hr : r.rearwardFacing = true) (hs : seat.frontAirbagActive = true) :
    art2_1Compliant o j seat p (.childRestraint r) = false := by
  simp [art2_1Compliant, art2_1bOk, hr, hs]

/-- Art. 2(1)(a)(i): a child under three in a vehicle not fitted with safety systems is never
compliant, whatever the Member State options, taxis included. -/
theorem under_three_unfitted_never (o : Options) (j : Journey) (seat : Seat) (p : Occupant)
    (r : Restraint) (hf : j.vehicleFitted = false) (ha : p.ageYears < 3)
    (hp : p.heightCm < 150) : art2_1Compliant o j seat p r = false := by
  have : ¬ 3 ≤ p.ageYears := by omega
  simp [art2_1Compliant, art2_1aOk, unfittedSeating, hf, hp, this]

/-- Art. 2(1)(a)(i): an unrestrained child in a fitted vehicle that is not a taxi never complies. -/
theorem unrestrained_child_fitted (o : Options) (j : Journey) (seat : Seat) (p : Occupant)
    (hf : j.vehicleFitted = true) (ht : j.taxi = false) (hp : p.heightCm < 150) :
    art2_1Compliant o j seat p .nothing = false := by
  simp [art2_1Compliant, art2_1aOk, childRestrained, art2_1a_ii, art2_1a_iii, hf, ht, hp]

/-- Art. 2(1)(a)(ii): the 135 cm option never helps a child under 135 cm. -/
theorem option135_irrelevant_below (o : Options) (j : Journey) (seat : Seat) (p : Occupant)
    (r : Restraint) (h : p.heightCm < 135) :
    art2_1Compliant { o with adultBelt135 := true } j seat p r =
      art2_1Compliant { o with adultBelt135 := false } j seat p r := by
  have h1 : ¬ 135 ≤ p.heightCm := by omega
  cases r <;> simp [art2_1Compliant, art2_1aOk, art2_1a_ii, unfittedSeating, art2_1a_iii,
    crsApproved, h1]

/-- Art. 2(1)(a)(ii): taking up the 135 cm option only relaxes compliance. -/
theorem option135_monotone (o : Options) (j : Journey) (seat : Seat) (p : Occupant)
    (r : Restraint) (h : art2_1Compliant { o with adultBelt135 := false } j seat p r = true) :
    art2_1Compliant { o with adultBelt135 := true } j seat p r = true := by
  revert h
  simp only [art2_1Compliant, art2_1aOk]
  by_cases h1 : p.heightCm < 150
  · simp only [h1, ↓reduceIte]
    cases r <;> cases j.vehicleFitted <;> simp_all [art2_1a_ii, unfittedSeating, art2_1a_iii,
      childRestrained, art2_1bOk, crsInstalled, crsApproved]
  · simp only [h1, ↓reduceIte]
    cases r <;> simp_all [usesProvided, art2_1bOk, crsInstalled, crsApproved]

/-- Art. 2(1)(d): permitting national standards only relaxes compliance. -/
theorem national_monotone (o : Options) (j : Journey) (seat : Seat) (p : Occupant)
    (r : Restraint)
    (h : art2_1Compliant { o with nationalStandards := false } j seat p r = true) :
    art2_1Compliant { o with nationalStandards := true } j seat p r = true := by
  revert h
  cases r with
  | childRestraint c =>
    cases ha : c.approval <;>
      simp_all [art2_1Compliant, art2_1aOk, art2_1a_ii, unfittedSeating, art2_1a_iii,
        crsApproved, approvalAccepted]
  | _ => simp [art2_1Compliant, art2_1aOk, art2_1a_ii, unfittedSeating, art2_1a_iii,
      crsApproved]

/-- Art. 2(1)(a)(iii): under the reading of "without prejudice to point (ii)" in Assumptions,
the taxi option is not monotone; in a taxi not fitted with restraint systems a 140 cm child may
not sit in front, though point (ii) alone would allow it. -/
theorem taxi_option_not_monotone :
    let j : Journey := ⟨false, true, ⟨2026, 6, 1⟩⟩
    let seat : Seat := ⟨true, false, false⟩
    let p : Occupant := ⟨10, 140, 32000⟩
    art2_1Compliant ⟨true, false, false⟩ j seat p .nothing = true ∧
      art2_1Compliant ⟨true, true, false⟩ j seat p .nothing = false := by decide

/-- Art. 2(1): non-vacuity; a 4-year-old in a suitable R129 seat complies, an unrestrained one
does not. -/
theorem nonvacuity :
    let j : Journey := ⟨true, false, ⟨2026, 6, 1⟩⟩
    let seat : Seat := ⟨false, true, false⟩
    let p : Occupant := ⟨4, 105, 17000⟩
    let r : ChildRestraint := ⟨.integral, .unR129, [], 100, 150, 36000, false, true⟩
    art2_1Compliant ⟨false, false, false⟩ j seat p (.childRestraint r) = true ∧
      art2_1Compliant ⟨false, false, false⟩ j seat p .nothing = false := by decide

/-! ## Art. 7 to 9: reports, committee, transposition -/

/-- Art. 7: the Commission's report is due by 1 August 1994. -/
def art7ReportDeadline : Date := ⟨1994, 8, 1⟩

/-- Art. 7: the report is in time. -/
def art7Timely (d : Date) : Bool := decide (d ≤ art7ReportDeadline)

/-- Art. 7a(1): the Articles that may be adapted to technical progress by the committee
procedure. -/
def art7aAdaptable : List String := ["2", "6"]

/-- Art. 7b(2): the period of Art. 5(6) of Decision 1999/468, in months. -/
def art7bCouncilPeriodMonths : Nat := 3

/-- Art. 7b(2): end of the Council's period, counted from the referral. -/
def art7bCouncilPeriodEnd (referral : Date) : Date := referral.addMonths art7bCouncilPeriodMonths

/-- Art. 8(1): the transposition measures had to be in force before this date. -/
def transpositionDeadline : Date := ⟨1993, 1, 1⟩

/-- Art. 8(1): the measures were brought into force in time. -/
def transposedInTime (d : Date) : Bool := decide (d < transpositionDeadline)

/-- Art. 9: the addressees. -/
inductive Addressee where
  /-- Art. 9: the Member States. -/
  | memberStates
  deriving DecidableEq, Repr

/-- Art. 9: the Directive is addressed to the Member States only. -/
def addressees : List Addressee := [.memberStates]

/-- Art. 8(1) and Art. 7: transposition was due before the Commission's report. -/
theorem transposition_before_report : transpositionDeadline < art7ReportDeadline := by decide

end EuLaw.Transport.SeatBelts
