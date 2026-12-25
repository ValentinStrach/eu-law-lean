import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.Accreditation
import EuLawLean.InternalMarket.LowVoltage
import EuLawLean.InternalMarket.ATEX

/-!
# Directive 2014/29/EU: simple pressure vessels

Directive 2014/29/EU of the European Parliament and of the Council of 26 February 2014 on the
harmonisation of the laws of the Member States relating to the making available on the market of
simple pressure vessels (recast), OJ L 96, 29.3.2014, p. 45, ELI
<http://data.europa.eu/eli/dir/2014/29/oj>, CELEX 32014L0029 (the Simple Pressure Vessels
Directive, SPVD).

## Version used

The consolidated text 02014L0029-20260530, read on EUR-Lex on 24 December 2026 (page header: "In
force", current consolidated version 30/05/2026). It includes the only amending act, Directive
(EU) 2024/2749 of 9 October 2024 (M1, OJ L, 2024/2749, 8.11.2024), which added the definitions of
Art. 2(18) and (19) and the emergency procedures of Chapter 5a (Arts. 38a to 38e) linked to the
Internal Market Emergency and Resilience Act, Regulation (EU) 2024/2747. The transposition and
application dates of Directive 2024/2749 itself are not modelled. Pending proposals were not
checked; none is modelled.

The Directive follows the New Legislative Framework, like the Low Voltage Directive 2014/35/EU.
The shared parts are reused from `EuLaw.InternalMarket.LowVoltage` (roles requalified as
manufacturer, 10-year retention and identification periods, the mandate, the actions of
operators, the national safeguard steps, the three-month deemed-justified rule, the emergency
conditions and presumptions), `EuLaw.InternalMarket.Accreditation` (roles and Art. 30 of
Regulation (EC) No 765/2008 on the CE marking) and `EuLaw.InternalMarket.ATEX` (the two-week or
two-month objection period for notified bodies, identical in Art. 25(5) of both Directives).

The feature of this Directive is the split by the product PS x V of the maximum working pressure
and the capacity: up to 50 bar.L, sound engineering practice and inscriptions only, no CE
marking; above 50 bar.L, the essential safety requirements of Annex I, EU-type examination and
one of the production modules C1, C2 or C chosen by band (50, 200, 3 000 bar.L); above
10 000 bar.L or 30 bar, the vessel is outside the Directive.

## Modelled

* Scope (Art. 1): series manufacture (Annex III, point 3.1(h)), welded, PS above 0,5 bar, air or
  nitrogen, not fired, the three materials, the two shapes, PS at most 30 bar and PS x V at most
  10 000 bar.L, the temperature limits by material; the three exclusions of Art. 1(2).
* The PS x V bands and the requirement of Art. 4: Annex I or sound engineering practice.
* Free movement (Art. 5) and national rules protecting workers (Art. 3(2)).
* Economic operators (Arts. 6 to 11): the duties that depend on PS x V (Art. 6(1), (2)), the
  retention of documents, the mandate, the checks of importers and distributors for each band,
  the actions on non-conformity, requalification as manufacturer and identification.
* Presumption of conformity from harmonised standards (Art. 12).
* Conformity assessment (Art. 13, Annex II): the two manners of EU-type examination and the
  production modules by band, with proofs that C1 is always open above 50 bar.L, that Module C
  is open only up to 200 bar.L and Module C2 only between 200 and 3 000 bar.L, and that every
  procedure involves a notified body; the Module C1 batch rules, test pressure of 1,5 times the
  design pressure, five-vessel hydrostatic test for the experimental method, batches of at most
  3 000 vessels (Annex III, point 3.1(g)), pneumatic tests subject to the Member State.
* Annex I extracts: wall thickness method by PS x V and maximum temperature, minimum thickness
  of 2 mm (steel) or 3 mm (aluminium), the 1,15 factor for non-automatic longitudinal welds, the
  experimental method at five times PS, the permissible membrane stress, the 10 % momentary
  overpressure, the -10 degree floor for material qualities, the steel and aluminium
  composition and mechanical figures, the KCV rule.
* The EU declaration (Art. 14(4)), the CE marking and inscriptions (Arts. 15, 16, Annex III,
  points 1 and 2), including the year digits and the lawfulness of a CE marking on a vessel of
  50 bar.L or less under Art. 30(2) of Regulation 765/2008.
* Notified bodies: the objection period (Art. 25(5)) and the duties on non-compliance
  (Art. 29(3) to (5)).
* Safeguard (Arts. 35 to 38): national steps, the three-month deemed-justified rule, the Union
  safeguard procedure with Art. 11 of Regulation 1025/2012, formal non-compliance with its nine
  findings.
* Emergency procedures (Arts. 38a to 38d): cumulative conditions, prioritisation, national
  authorisations with their territory, end date and the absence of CE marking and inscriptions,
  alternative standards and common specifications.
* Dates: transitional provisions (Art. 41), transposition and application (Art. 42(1)), repeal
  of Directive 2009/105/EC (Art. 43), entry into force and application (Art. 44).

Not modelled: definitions of Art. 2 other than placing on the market and the operator roles, the
series production duty and sample testing (Arts. 6(4), 8(6)), the language rules, the content of
the technical documentation and of the EU declaration (Annex II, point 1.3, Annex IV), notified
body requirements and procedures other than Arts. 25(5) and 29(3) to (5) (Arts. 17 to 24, 26 to
28, 30 to 33), market surveillance by reference to Regulation 765/2008 (Art. 34), Art. 38e,
committee (Art. 39), penalties (Art. 40), addressees (Art. 45), the essential safety requirements
of Annex I other than the figures listed, Annexes V and VI. No judgment of the Court of Justice
is relied on.

## Checked figures and rules

* Art. 1(1)(a): internal gauge pressure greater than 0,5 bar, air or nitrogen, not fired; (b)
  non-alloy quality steel, non-alloy aluminium or non-age hardening aluminium alloys; (c) a
  cylindrical part closed by dished or flat ends, or two dished ends; (d) PS not above 30 bar and
  PS x V not above 10 000 bar.L; (e) minimum temperature not below -50 degrees, maximum not above
  300 degrees (steel) or 100 degrees (aluminium). Art. 1(2): nuclear use, ships and aircraft,
  fire extinguishers.
* Art. 4(1): Annex I above 50 bar.L; Art. 4(2): sound engineering practice at 50 bar.L or less.
* Arts. 6(3), 7(2)(a), 8(8), Annex II, points 1.9, 2.4.2, 3.4.2, 4.3.2: 10 years after placing
  on the market. Art. 11: 10 years after being supplied and after supplying.
* Art. 13(1): Module B design type only for vessels made in accordance with harmonised
  standards; production type otherwise. Art. 13(2): above 3 000 bar.L, C1; above 200 and up to
  3 000 bar.L, C1 or C2; above 50 and up to 200 bar.L, C1 or C.
* Art. 16(1) to (3): visibly, legibly, indelibly, on the vessel or its data plate; before placing
  on the market; followed by the number of the notified body involved in the production control
  phase.
* Art. 25(5): two weeks with an accreditation certificate, two months without.
* Art. 35(7): three months from receipt. Art. 38(1)(a) to (i): nine findings.
* Art. 38c(4): valid in the authorising Member State and those recognising it; Art. 38c(6)(c):
  end date not beyond the last day of the emergency mode; Art. 38c(7): no CE marking and no
  inscriptions of point 1 of Annex III, Art. 5 does not apply; Art. 38a(3): Art. 38c(7) also
  after the mode.
* Art. 41: vessels under Directive 2009/105/EC placed on the market before 20 April 2016. Art. 42:
  transposition by 19 April 2016, application from 20 April 2016. Art. 43: repeal with effect
  from 20 April 2016. Art. 44: entry into force on the twentieth day after publication (29 March
  2014, so 18 April 2014); Arts. 1, 3, 4, 5 and Annexes I and III apply from 20 April 2016.
* Annex I, point 1.1.1: carbon below 0,25 %, sulphur and phosphorus each below 0,05 %, Rm,max
  below 580 N/mm2, elongation 22 % / 17 % (parallel) and 20 % / 15 % (perpendicular) for
  thickness of at least 3 mm / below 3 mm, KCV average at least 35 J/cm2 with at most one value
  below 35 and none below 25. Point 1.1.2: aluminium at least 99,5 %, Rm,max at most
  350 N/mm2, elongation 16 % parallel and 14 % perpendicular. Point 2(a): qualities at
  -10 degrees if a higher minimum temperature is selected. Point 2(c)(ii): momentarily up to
  10 % above PS. Point 2.1: calculation method required above 3 000 bar.L or above 100 degrees;
  2 mm steel, 3 mm aluminium. Point 2.1.1(b): lower of 0,6 ReT and 0,3 Rm; factor 1,15. Point
  2.1.2: five times PS, at most 1 % permanent deformation.
* Annex II, point 2.3.1(b): Ph equal to 1,5 times the design pressure; (d) five vessels per batch;
  (e) vessels that failed the pressure test are excluded. Annex III, point 1.1: the last two
  digits of the year; point 1.2: six particulars; point 2(a): the particulars of point 1.2 except
  the serial or batch identification; point 3.1(g): at most 3 000 vessels per batch.

## Assumptions

* Pressures are in millibar and capacities in millilitres (natural numbers), so PS x V is counted
  in millionths of a bar.L (`barL`). Temperatures are whole degrees Celsius (integers);
  thicknesses in tenths of a millimetre; percentages of composition in hundredths of a percent;
  stresses in N/mm2; energies in J/cm2.
* Art. 1(1)(a): "intended to be subjected to an internal gauge pressure greater than 0,5 bar" is
  read as PS greater than 0,5 bar.
* Art. 1(1)(b), (e): a vessel of other materials is outside; for the temperature limit, the
  aluminium limit applies to non-alloy aluminium and to the non-age hardening alloys.
* Arts. 6(3), 8(8): documents are kept only for vessels above 50 bar.L, since for the others no
  technical documentation or declaration is drawn up (Art. 6(2)).
* Arts. 8(2), 9(2): the hold-back duty of the second subparagraphs is stated only for vessels
  above 50 bar.L; for the others, only the general rule of Art. 8(1) (place only compliant
  vessels) and the check of sound engineering practice apply.
* Art. 13: every procedure involves a notified body: Module B always, and in Module C the
  notified body which issued the certificate examines the documents before manufacture (Annex II,
  point 4.2). Art. 38b therefore reaches every listed vessel above 50 bar.L.
* Annex II, point 2.3.1(b): Ph is computed as 3 P / 2 in millibar, rounded down; it is exact for
  even values. Annex I, point 2.1.1: the thickness increased by 1,15 is rounded up to the next
  tenth of a millimetre.
* Art. 35(7): the three months are counted under Regulation 1182/71 from receipt, as for
  Art. 19(7) of Directive 2014/35/EU (reused).
* Art. 34 refers to provisions of Regulation 765/2008 that Regulation 2019/1020 replaced; the
  replacement references are not modelled.
* Art. 38c(4): recognition by another Member State is a list of Member State numbers; a Union
  implementing act under Art. 38c(2) or (3) extends validity to every Member State.
-/

namespace EuLaw.InternalMarket.SimplePressureVessels

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.InternalMarket.Accreditation (Role)

/-! ## Dates (Arts. 41 to 44) -/

/-- Art. 44: publication in the Official Journal, OJ L 96, 29.3.2014. -/
def published : Date := ⟨2014, 3, 29⟩

/-- Art. 44 first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 44: the Directive entered into force on 18 April 2014. -/
theorem inForce_eq : inForce = ⟨2014, 4, 18⟩ := by decide

/-- Art. 42(1) first subparagraph: transposition deadline. -/
def transposition : Date := ⟨2016, 4, 19⟩

/-- Art. 42(1) second subparagraph and Art. 44 second paragraph: application of the transposing
    measures and of Arts. 1, 3, 4, 5 and Annexes I and III. -/
def application : Date := ⟨2016, 4, 20⟩

/-- Art. 43: repeal of Directive 2009/105/EC. -/
def repealOf2009_105 : Date := ⟨2016, 4, 20⟩

/-- Arts. 42 to 44: the dates are in order, and the repeal coincides with application. -/
theorem dates_ordered :
    published < inForce ∧ inForce < transposition ∧ transposition < application ∧
      repealOf2009_105 = application := by decide

/-- Art. 41 first paragraph: a vessel may be made available or put into service if it complies
    with this Directive, or if it complies with Directive 2009/105/EC and was placed on the market
    before 20 April 2016. -/
def mayBeMadeAvailable (placed : Date) (complies2014 complies2009 : Bool) : Bool :=
  complies2014 || (complies2009 && decide (placed < application))

/-- Art. 41: a vessel placed on 20 April 2016 under Directive 2009/105/EC only is not protected;
    one placed the day before is. -/
theorem art41_cutoff :
    mayBeMadeAvailable application false true = false ∧
      mayBeMadeAvailable ⟨2016, 4, 19⟩ false true = true := by decide

/-- Art. 41 second paragraph: certificates of approved inspection bodies under Directive
    2009/105/EC remain valid. -/
def oldCertificateValid (issuedUnder2009_105 : Bool) : Bool := issuedUnder2009_105

/-! ## Scope (Art. 1) -/

/-- Art. 1(1)(d): `n` bar.L in the unit of `Vessel.psv` (millibar times millilitres). -/
def barL (n : Nat) : Nat := n * 1000000

/-- Art. 1(1)(b): the material of the parts contributing to the strength under pressure. -/
inductive Material where
  /-- Non-alloy quality steel. -/
  | nonAlloySteel
  /-- Non-alloy aluminium. -/
  | nonAlloyAluminium
  /-- Non-age hardening aluminium alloy. -/
  | aluminiumAlloy
  /-- Any other material (outside Art. 1(1)(b)). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(1)(e), Annex I, point 2.1: aluminium or aluminium alloy. -/
def Material.isAluminium : Material → Bool
  | .nonAlloyAluminium | .aluminiumAlloy => true
  | _ => false

/-- Art. 1(1)(c): the shape of the vessel. -/
inductive Shape where
  /-- Point (c)(i): a cylindrical part of circular cross-section closed by outwardly dished or
      flat ends revolving around the same axis. -/
  | cylindrical
  /-- Point (c)(ii): two dished ends revolving around the same axis. -/
  | twoDishedEnds
  /-- Any other shape. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(1)(a): the contents. -/
inductive Fluid where
  /-- Air. -/
  | air
  /-- Nitrogen. -/
  | nitrogen
  /-- Any other fluid. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(2)(a) to (c): the excluded vessels. -/
inductive Exclusion where
  /-- Point (a): specifically designed for nuclear use, failure of which may cause an emission
      of radioactivity. -/
  | nuclear
  /-- Point (b): specifically intended for installation in or the propulsion of ships and
      aircraft. -/
  | shipsOrAircraft
  /-- Point (c): fire extinguishers. -/
  | fireExtinguisher
  deriving DecidableEq, Repr

/-- Art. 1: the facts of a vessel. The defaults describe a 50-litre steel compressor receiver at
    10 bar (500 bar.L). -/
structure Vessel where
  /-- Art. 1(1), Annex III, point 3.1(h): manufactured in series. -/
  series : Bool := true
  /-- Art. 1(1)(a): welded. -/
  welded : Bool := true
  /-- Art. 1(1)(a), (d), Annex III, point 3.1(b): maximum working pressure PS in millibar. -/
  psMbar : Nat := 10000
  /-- Art. 1(1)(d), Annex III, point 3.2: capacity V in millilitres. -/
  capacityMl : Nat := 50000
  /-- Art. 1(1)(a): contents. -/
  fluid : Fluid := .air
  /-- Art. 1(1)(a): intended to be fired. -/
  fired : Bool := false
  /-- Art. 1(1)(b). -/
  material : Material := .nonAlloySteel
  /-- Art. 1(1)(c). -/
  shape : Shape := .cylindrical
  /-- Art. 1(1)(e): minimum working temperature Tmin in degrees Celsius. -/
  tminC : Int := -10
  /-- Art. 1(1)(e): maximum working temperature Tmax in degrees Celsius. -/
  tmaxC : Int := 100
  /-- Art. 1(2). -/
  exclusion : Option Exclusion := none
  deriving DecidableEq, Repr

/-- Art. 1(1)(d): the product PS x V, in millionths of a bar.L. -/
def Vessel.psv (v : Vessel) : Nat := v.psMbar * v.capacityMl

/-- Art. 1(1)(e): the maximum temperature limit by material, in degrees Celsius. -/
def Material.tmaxLimit (m : Material) : Int := if m.isAluminium then 100 else 300

/-- Art. 1(1)(a) to (e): the characteristics of a simple pressure vessel. -/
def Vessel.characteristics (v : Vessel) : Bool :=
  v.series && v.welded && decide (500 < v.psMbar) && v.fluid != .other && !v.fired &&
    v.material != .other && v.shape != .other && decide (v.psMbar ≤ 30000) &&
    decide (v.psv ≤ barL 10000) && decide (-50 ≤ v.tminC) &&
    decide (v.tmaxC ≤ v.material.tmaxLimit)

/-- Art. 1(1), (2): the Directive applies. -/
def inScope (v : Vessel) : Bool := v.characteristics && v.exclusion.isNone

/-- Art. 1(2): any exclusion takes the vessel out, whatever its other features. -/
theorem exclusion_overrides (v : Vessel) (e : Exclusion) (h : v.exclusion = some e) :
    inScope v = false := by
  simp [inScope, h]

/-- Art. 1(1)(d): a vessel in scope has PS at most 30 bar and PS x V at most 10 000 bar.L. -/
theorem inScope_limits (v : Vessel) (h : inScope v = true) :
    v.psMbar ≤ 30000 ∧ v.psv ≤ barL 10000 := by
  simp only [inScope, Vessel.characteristics, Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1.1.1.2, h.1.1.1.2⟩

/-- Art. 1(1)(a): 0,5 bar is outside ("greater than"), 0,6 bar is inside. -/
theorem pressure_floor :
    inScope { psMbar := 500, capacityMl := 50000 } = false ∧
      inScope { psMbar := 600, capacityMl := 50000 } = true := by decide

/-- Art. 1(1)(d): 30 bar is inside, 30,001 bar is outside; 10 000 bar.L is inside,
    10 001 bar.L is outside. -/
theorem upper_limits :
    inScope { psMbar := 30000, capacityMl := 100000 } = true ∧
      inScope { psMbar := 30001, capacityMl := 100000 } = false ∧
      inScope { psMbar := 10000, capacityMl := 1000000 } = true ∧
      inScope { psMbar := 10000, capacityMl := 1000100 } = false := by decide

/-- Art. 1(1)(e): a maximum temperature of 150 degrees is allowed for steel but not for
    aluminium; -51 degrees is below the floor. -/
theorem temperature_limits :
    inScope { tmaxC := 150 } = true ∧
      inScope { tmaxC := 150, material := .aluminiumAlloy } = false ∧
      inScope { tmaxC := 100, material := .aluminiumAlloy } = true ∧
      inScope { tminC := -51 } = false := by decide

/-- Art. 1(1)(a): fired vessels and vessels for other gases are outside; so are one-off vessels
    (Annex III, point 3.1(h)). -/
theorem characteristics_counterexamples :
    inScope { fired := true } = false ∧ inScope { fluid := .other } = false ∧
      inScope { series := false } = false := by decide

/-! ## PS x V bands and requirements (Arts. 4 and 13(2)) -/

/-- Arts. 4, 6 and 13(2): the bands of PS x V. -/
inductive Band where
  /-- Arts. 4(2), 6(1): 50 bar.L or less. -/
  | upTo50
  /-- Art. 13(2)(c): above 50 and up to 200 bar.L. -/
  | upTo200
  /-- Art. 13(2)(b): above 200 and up to 3 000 bar.L. -/
  | upTo3000
  /-- Art. 13(2)(a): above 3 000 bar.L. -/
  | above3000
  deriving DecidableEq, Repr

/-- Arts. 4, 13(2): the band of a value of PS x V (in the unit of `Vessel.psv`). -/
def band (psv : Nat) : Band :=
  if psv ≤ barL 50 then .upTo50
  else if psv ≤ barL 200 then .upTo200
  else if psv ≤ barL 3000 then .upTo3000
  else .above3000

/-- The order of the bands. -/
def Band.rank : Band → Nat
  | .upTo50 => 0
  | .upTo200 => 1
  | .upTo3000 => 2
  | .above3000 => 3

/-- Arts. 4, 13(2): a larger PS x V never falls in a lower band. -/
theorem band_mono {a b : Nat} (h : a ≤ b) : (band a).rank ≤ (band b).rank := by
  unfold band barL
  repeat' split
  all_goals first | decide | omega

/-- Art. 4(1), (2): what the vessel must satisfy. -/
inductive Requirement where
  /-- Art. 4(1): the essential safety requirements of Annex I. -/
  | essentialSafety
  /-- Art. 4(2): sound engineering practice in one of the Member States. -/
  | soundEngineering
  deriving DecidableEq, Repr

/-- Art. 4: Annex I above 50 bar.L, sound engineering practice otherwise. -/
def requirement (psv : Nat) : Requirement :=
  if barL 50 < psv then .essentialSafety else .soundEngineering

/-- Art. 4: the requirement follows the band: only the lowest band uses sound engineering
    practice. -/
theorem requirement_band (psv : Nat) :
    (requirement psv = .soundEngineering) ↔ band psv = .upTo50 := by
  unfold requirement band
  by_cases h : barL 50 < psv
  · have h' : ¬ psv ≤ barL 50 := by omega
    simp only [h, ite_true, h', ite_false]
    constructor
    · intro e; cases e
    · intro e; repeat' split at e
      all_goals cases e
  · have h' : psv ≤ barL 50 := by omega
    simp [h, h']

/-- Art. 3(2): national requirements to protect workers using vessels are allowed, unless they
    mean modifying the vessels in a way not specified in the Directive. -/
def workerProtectionAllowed (requiresUnspecifiedModification : Bool) : Bool :=
  !requiresUnspecifiedModification

/-- Art. 5: a Member State may not impede the making available or putting into service of a
    vessel that satisfies the Directive (with the exception of Art. 38c(7), see below). -/
def mayImpede (satisfiesDirective : Bool) : Bool := !satisfiesDirective

/-! ## Economic operators (Arts. 6 to 11) -/

/-- Art. 6(1), (2): the manufacturer's duties for a vessel. -/
inductive Duty where
  /-- Art. 6(1) first subparagraph: design and manufacture to Annex I. -/
  | annexI
  /-- Art. 6(1) second subparagraph: design and manufacture to sound engineering practice. -/
  | soundEngineering
  /-- Art. 6(2): draw up the technical documentation of Annex II. -/
  | technicalDocumentation
  /-- Art. 6(2): carry out the conformity assessment of Art. 13 or have it carried out. -/
  | conformityAssessment
  /-- Art. 6(2): draw up the EU declaration of conformity. -/
  | declaration
  /-- Art. 6(2): affix the CE marking. -/
  | ceMarking
  /-- Art. 6(2): affix the inscriptions of point 1 of Annex III. -/
  | inscriptions
  deriving DecidableEq, Repr

/-- Art. 6(1), (2): the duties depend on PS x V. -/
def manufacturerDuties (psv : Nat) : List Duty :=
  if barL 50 < psv then
    [.annexI, .technicalDocumentation, .conformityAssessment, .declaration, .ceMarking,
      .inscriptions]
  else [.soundEngineering, .inscriptions]

/-- Art. 6(2): a vessel of 50 bar.L or less needs no CE marking, declaration or technical
    documentation, but always bears the inscriptions. -/
theorem small_vessel_duties (psv : Nat) (h : psv ≤ barL 50) :
    Duty.ceMarking ∉ manufacturerDuties psv ∧ Duty.declaration ∉ manufacturerDuties psv ∧
      Duty.technicalDocumentation ∉ manufacturerDuties psv ∧
      Duty.inscriptions ∈ manufacturerDuties psv := by
  have h' : ¬ barL 50 < psv := by omega
  simp only [manufacturerDuties, h', ite_false]
  decide

/-- Art. 10: an importer or distributor placing a vessel under its own name or trade mark, or
    modifying it so that compliance may be affected, is a manufacturer (as Art. 10 of Directive
    2014/35/EU). -/
def effectiveRole (r : Role) (ownNameOrMark modifiesAffectingCompliance : Bool) : Role :=
  LowVoltage.effectiveRole r ownNameOrMark modifiesAffectingCompliance

/-- Arts. 6(3), 7(2)(a), 8(8): the documents kept for the authorities. -/
inductive Document where
  /-- Art. 6(2): technical documentation. -/
  | technicalDocumentation
  /-- Art. 14: EU declaration of conformity. -/
  | declaration
  deriving DecidableEq, Repr

/-- Art. 6(3) (manufacturer), Art. 7(2)(a) (authorised representative), Art. 8(8) (importer:
    a copy of the declaration; it only ensures that the technical documentation can be made
    available). Distributors keep none. -/
def keeps : Role → List Document
  | .manufacturer | .authorisedRepresentative => [.technicalDocumentation, .declaration]
  | .importer => [.declaration]
  | _ => []

/-- Arts. 6(3), 7(2)(a), 8(8): `r` must hold `doc` on `today` for a vessel placed on the market on
    `placed`; only above 50 bar.L (see Assumptions). The 10-year period is
    `LowVoltage.retentionEnd`. -/
def mustKeep (r : Role) (doc : Document) (psv : Nat) (placed today : Date) : Bool :=
  decide (barL 50 < psv) && decide (doc ∈ keeps r) &&
    decide (today ≤ LowVoltage.retentionEnd placed)

/-- Art. 8(8): the importer keeps the declaration but not the technical documentation. -/
theorem importer_keeps :
    Document.declaration ∈ keeps .importer ∧
      Document.technicalDocumentation ∉ keeps .importer := by
  decide

/-- Art. 11: the operator must still identify its supplier (period from being supplied) or its
    customer (period from supplying) on `today`; 10 years as Art. 11 of Directive 2014/35/EU. -/
def mustIdentify (event today : Date) : Bool := LowVoltage.mustIdentify event today

/-- Art. 7(1), (2): a written mandate that leaves out the duties of Art. 6(1) and the drawing up
    of the technical documentation and allows at least the tasks of Art. 7(2)(a) to (c); the
    same rule as Art. 7 of Directive 2014/35/EU. -/
def mandateValid (written : Bool) (tasks : List LowVoltage.ManufacturerTask) : Bool :=
  LowVoltage.mandateValid written tasks

/-- Art. 8(2): what the importer checks before placing a vessel on the market. -/
structure ImporterChecks where
  /-- Art. 8(2) first subparagraph: the manufacturer carried out the Art. 13 procedure. -/
  conformityAssessment : Bool := true
  /-- Art. 8(2) first subparagraph: the manufacturer drew up the technical documentation. -/
  technicalDocumentation : Bool := true
  /-- Art. 8(2) first subparagraph: the vessel bears the CE marking. -/
  ceMarking : Bool := true
  /-- Art. 8(2) first and third subparagraphs: the inscriptions of Annex III, point 1 (point 1.2
      for vessels of 50 bar.L or less). -/
  inscriptions : Bool := true
  /-- Art. 8(2) first subparagraph: accompanied by the required documents. -/
  requiredDocuments : Bool := true
  /-- Art. 8(2), Art. 6(5): type and serial or batch identification. -/
  identification : Bool := true
  /-- Art. 8(2), Art. 6(6): name and postal address of the manufacturer. -/
  manufacturerContact : Bool := true
  /-- Art. 8(2) third subparagraph: designed and manufactured to sound engineering practice. -/
  soundEngineering : Bool := true
  /-- Art. 8(2) second subparagraph: the importer considers or has reason to believe that the
      vessel does not conform to Annex I. -/
  reasonToBelieveNonConforming : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(2): the importer may place the vessel on the market; the checks depend on PS x V. -/
def ImporterChecks.mayPlace (c : ImporterChecks) (psv : Nat) : Bool :=
  if barL 50 < psv then
    c.conformityAssessment && c.technicalDocumentation && c.ceMarking && c.inscriptions &&
      c.requiredDocuments && c.identification && c.manufacturerContact &&
      !c.reasonToBelieveNonConforming
  else c.soundEngineering && c.inscriptions && c.identification && c.manufacturerContact

/-- Art. 8(2): above 50 bar.L the importer needs the CE marking; at 50 bar.L or less it does
    not. -/
theorem importer_ce_by_band :
    ({ ceMarking := false } : ImporterChecks).mayPlace (barL 51) = false ∧
      ({ ceMarking := false, conformityAssessment := false, technicalDocumentation := false } :
        ImporterChecks).mayPlace (barL 50) = true := by decide

/-- Art. 9(2): what the distributor verifies before making a vessel available. -/
structure DistributorChecks where
  /-- Art. 9(2) first subparagraph: CE marking. -/
  ceMarking : Bool := true
  /-- Art. 9(2): inscriptions of Annex III, point 1 (point 1.2 for small vessels). -/
  inscriptions : Bool := true
  /-- Art. 9(2) first subparagraph: required documents. -/
  requiredDocuments : Bool := true
  /-- Art. 9(2): instructions and safety information of Annex III, point 2, in a language easily
      understood by end-users in the Member State concerned. -/
  instructionsInLanguage : Bool := true
  /-- Art. 9(2), Art. 6(5), (6): manufacturer's identification and contact details. -/
  manufacturerDetails : Bool := true
  /-- Art. 9(2), Art. 8(3): importer's contact details (true when there is no importer). -/
  importerContact : Bool := true
  /-- Art. 9(2) second subparagraph: reason to believe in non-conformity with Annex I. -/
  reasonToBelieveNonConforming : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(2): the distributor may make the vessel available; the checks depend on PS x V. -/
def DistributorChecks.mayMakeAvailable (c : DistributorChecks) (psv : Nat) : Bool :=
  if barL 50 < psv then
    c.ceMarking && c.inscriptions && c.requiredDocuments && c.instructionsInLanguage &&
      c.manufacturerDetails && c.importerContact && !c.reasonToBelieveNonConforming
  else c.inscriptions && c.instructionsInLanguage && c.manufacturerDetails && c.importerContact

/-- Art. 9(2): whatever the band, a distributor may not make available a vessel without
    instructions in a language understood by end-users. -/
theorem distributor_needs_instructions (c : DistributorChecks) (psv : Nat)
    (h : c.instructionsInLanguage = false) : c.mayMakeAvailable psv = false := by
  unfold DistributorChecks.mayMakeAvailable
  split <;> simp [h]

/-- Arts. 8(2), 9(2) second subparagraphs: actions before placing or making available a vessel
    above 50 bar.L that the operator believes does not conform; reuses Directive 2014/35/EU. -/
def actionsBefore (r : Role) (psv : Nat) (presentsRisk : Bool) : List LowVoltage.Action :=
  if barL 50 < psv then LowVoltage.actionsBefore r presentsRisk else []

/-- Arts. 6(8), 8(7), 9(4): actions after placing or making available, when the operator
    believes the vessel does not conform (any band). -/
def actionsAfter (r : Role) (presentsRisk : Bool) : List LowVoltage.Action :=
  LowVoltage.actionsAfter r presentsRisk

/-- Art. 9(4): a distributor makes sure the corrective measures are taken. -/
theorem distributor_ensures (risk : Bool) :
    LowVoltage.Action.ensureCorrectiveMeasures ∈ actionsAfter .distributor risk :=
  (LowVoltage.distributor_ensures risk).2

/-! ## Conformity assessment (Arts. 12 and 13, Annex II) -/

/-- Art. 12: a vessel above 50 bar.L conforming to harmonised standards published in the
    Official Journal is presumed to meet the Annex I requirements those standards cover. -/
def presumedConforming (psv : Nat) (conformsToPublishedHarmonised : Bool) : Bool :=
  decide (barL 50 < psv) && conformsToPublishedHarmonised

/-- Art. 13(1), Annex II, point 1.2: the manner of EU-type examination (Module B). -/
inductive TypeExamination where
  /-- Art. 13(1)(a)(i): design type, without examination of a specimen. -/
  | designType
  /-- Art. 13(1)(a)(ii), (b): production type, with a prototype of the complete vessel. -/
  | productionType
  deriving DecidableEq, Repr

/-- Art. 13(1): design type only if the vessel is manufactured in accordance with harmonised
    standards; otherwise (not or only partly) production type. -/
def typeExaminations (followsHarmonisedFully : Bool) : List TypeExamination :=
  if followsHarmonisedFully then [.designType, .productionType] else [.productionType]

/-- Art. 13(2), Annex II, points 2 to 4: production modules. -/
inductive Module where
  /-- Annex II, point 2: internal production control plus supervised vessel testing. -/
  | c1
  /-- Annex II, point 3: internal production control plus supervised checks at random
      intervals. -/
  | c2
  /-- Annex II, point 4: internal production control. -/
  | c
  deriving DecidableEq, Repr

/-- Art. 13(2)(a) to (c): the modules open in each band; none at 50 bar.L or less. -/
def modules : Band → List Module
  | .upTo50 => []
  | .upTo200 => [.c1, .c]
  | .upTo3000 => [.c1, .c2]
  | .above3000 => [.c1]

/-- Art. 13: a procedure is a manner of EU-type examination followed by a production module. -/
structure Procedure where
  /-- Art. 13(1). -/
  typeExamination : TypeExamination
  /-- Art. 13(2). -/
  module : Module
  deriving DecidableEq, Repr

/-- Art. 13(1), (2): the procedures open to the manufacturer. -/
def procedures (psv : Nat) (followsHarmonisedFully : Bool) : List Procedure :=
  (typeExaminations followsHarmonisedFully).flatMap fun t =>
    (modules (band psv)).map fun m => ⟨t, m⟩

/-- Art. 13(2): Module C1 is open in every band above 50 bar.L. -/
theorem c1_always (psv : Nat) (h : barL 50 < psv) : Module.c1 ∈ modules (band psv) := by
  unfold band
  have h' : ¬ psv ≤ barL 50 := by omega
  simp only [h', ite_false]
  repeat' split
  all_goals decide

/-- Art. 13(2)(c): Module C is open only up to 200 bar.L. -/
theorem c_only_small (psv : Nat) (h : Module.c ∈ modules (band psv)) : psv ≤ barL 200 := by
  revert h
  unfold band barL
  repeat' split
  all_goals first | (intro; omega) | (intro h; simp [modules] at h)

/-- Art. 13(2)(b): Module C2 is open only above 200 and up to 3 000 bar.L. -/
theorem c2_middle (psv : Nat) (h : Module.c2 ∈ modules (band psv)) :
    barL 200 < psv ∧ psv ≤ barL 3000 := by
  revert h
  unfold band barL
  repeat' split
  all_goals first | (intro; omega) | (intro h; simp [modules] at h)

/-- Arts. 4(2), 13: a vessel of 50 bar.L or less has no conformity assessment procedure. -/
theorem small_no_procedure (psv : Nat) (h : psv ≤ barL 50) (b : Bool) :
    procedures psv b = [] := by
  have hb : band psv = .upTo50 := by simp [band, h]
  simp [procedures, hb, modules]

/-- Art. 13: above 50 bar.L, the manufacturer always has a procedure: production type
    examination followed by Module C1. -/
theorem procedure_exists (psv : Nat) (h : barL 50 < psv) (b : Bool) :
    (⟨.productionType, .c1⟩ : Procedure) ∈ procedures psv b := by
  have hc := c1_always psv h
  simp only [procedures, List.mem_flatMap, List.mem_map]
  refine ⟨.productionType, ?_, .c1, hc, rfl⟩
  cases b <;> decide

/-- Art. 13(1), Annex II, points 1.3, 2.2, 3.2.2, 4.2: the role of the notified body. -/
inductive BodyRole where
  /-- Module B: examines the technical design and issues the EU-type examination
      certificate. -/
  | typeExamination
  /-- Module C1: examines each batch and tests each vessel (point 2.3). -/
  | testsEachVessel
  /-- Module C2: certifies the documents and checks samples at random intervals (points 3.2.2,
      3.3). -/
  | randomChecks
  /-- Module C: the body which issued the certificate examines the documents before
      manufacture (point 4.2). -/
  | examinesDocuments
  deriving DecidableEq, Repr

/-- Annex II: the role of the notified body in each production module. -/
def Module.bodyRole : Module → BodyRole
  | .c1 => .testsEachVessel
  | .c2 => .randomChecks
  | .c => .examinesDocuments

/-- Arts. 13, 16(3), 38b(1): every procedure involves a notified body, both at the type
    examination and in the production phase (see Assumptions). -/
def Procedure.notifiedBodyRoles (p : Procedure) : List BodyRole :=
  [.typeExamination, p.module.bodyRole]

/-- Annex I, point 2.1: the methods for determining wall thickness. -/
inductive ThicknessMethod where
  /-- Point 2.1.1: calculation. -/
  | calculation
  /-- Point 2.1.2: experimental. -/
  | experimental
  deriving DecidableEq, Repr

/-- Annex I, point 2.1: calculation only above 3 000 bar.L or above 100 degrees; otherwise the
    manufacturer chooses. -/
def thicknessMethods (psv : Nat) (tmaxC : Int) : List ThicknessMethod :=
  if barL 3000 < psv || decide (100 < tmaxC) then [.calculation] else [.calculation, .experimental]

/-- Annex I, point 2.1: the calculation method is always open. -/
theorem calculation_always (psv : Nat) (t : Int) :
    ThicknessMethod.calculation ∈ thicknessMethods psv t := by
  unfold thicknessMethods; split <;> decide

/-- Annex I, point 2.1: minimum actual wall thickness in tenths of a millimetre: 2 mm for steel,
    3 mm for aluminium or aluminium alloy. -/
def minWallTenthMm (m : Material) : Nat := if m.isAluminium then 30 else 20

/-- Annex I, point 2.1.1, second subparagraph of (b): the calculated thickness multiplied by 1,15
    for non-automatic longitudinal welds, rounded up to the tenth of a millimetre. -/
def requiredThickness (calculatedTenthMm : Nat) (nonAutomaticLongitudinalWeld : Bool) : Nat :=
  if nonAutomaticLongitudinalWeld then (calculatedTenthMm * 115 + 99) / 100 else calculatedTenthMm

/-- Annex I, points 2.1 and 2.1.1: the actual thickness is at least the required thickness and
    the material minimum. -/
def wallThicknessOk (m : Material) (actual calculated : Nat) (nonAutomatic : Bool) : Bool :=
  decide (minWallTenthMm m ≤ actual) &&
    decide (requiredThickness calculated nonAutomatic ≤ actual)

/-- Annex I, point 2.1.1(b): the permissible general membrane stress does not exceed the lower of
    0,6 ReT and 0,3 Rm (all in N/mm2). -/
def membraneStressOk (stress reT rm : Nat) : Bool :=
  decide (10 * stress ≤ 6 * reT) && decide (10 * stress ≤ 3 * rm)

/-- Annex I, point 2.1.2: the vessel resists at ambient temperature at least five times PS with
    a permanent circumferential deformation of at most 1 % (in hundredths of a percent). -/
def experimentalOk (psMbar resistedMbar deformationHundredthPct : Nat) : Bool :=
  decide (5 * psMbar ≤ resistedMbar) && decide (deformationHundredthPct ≤ 100)

/-- Annex I, point 2(c)(ii): the internal pressure does not permanently exceed PS, and
    momentarily exceeds it by at most 10 %. -/
def pressureOk (psMbar actualMbar : Nat) (momentary : Bool) : Bool :=
  if momentary then decide (10 * actualMbar ≤ 11 * psMbar) else decide (actualMbar ≤ psMbar)

/-- Annex I, point 2(a): the temperature at which material qualities must be satisfied: the
    minimum working temperature, or -10 degrees if a higher one was selected. -/
def qualityTemperature (tminC : Int) : Int := if -10 < tminC then -10 else tminC

/-- Annex I, point 2(a): the quality temperature is never above -10 degrees. -/
theorem qualityTemperature_le (t : Int) : qualityTemperature t ≤ -10 := by
  unfold qualityTemperature; split <;> omega

/-- Annex I, point 1.1.1(c)(iii): three longitudinal KCV values (J/cm2): average at least 35, at
    most one below 35, none below 25. -/
def kcvOk (a b c : Nat) : Bool :=
  decide (105 ≤ a + b + c) && decide (25 ≤ a) && decide (25 ≤ b) && decide (25 ≤ c) &&
    decide ([a, b, c].countP (· < 35) ≤ 1)

/-- Annex I, point 1.1.1(c)(iii): two values below 35 fail even with a high average. -/
theorem kcv_two_low : kcvOk 34 34 60 = false ∧ kcvOk 30 40 40 = true := by decide

/-- Annex I, point 1.1.1: properties of a non-alloy quality steel. -/
structure Steel where
  /-- Point (a): non-effervescent, normalised or equivalent. -/
  normalised : Bool := true
  /-- Point (b): carbon content, hundredths of a percent. -/
  carbon : Nat := 20
  /-- Point (b): sulphur content, hundredths of a percent. -/
  sulphur : Nat := 3
  /-- Point (b): phosphorus content, hundredths of a percent. -/
  phosphorus : Nat := 3
  /-- Point (c)(i): maximum tensile strength Rm,max, N/mm2. -/
  rmMax : Nat := 510
  /-- Point (c)(ii): thickness in tenths of a millimetre. -/
  thicknessTenthMm : Nat := 30
  /-- Point (c)(ii): test piece taken parallel to the direction of rolling. -/
  parallel : Bool := true
  /-- Point (c)(ii): elongation after fracture, percent (A, or A80 mm below 3 mm). -/
  elongation : Nat := 25
  deriving DecidableEq, Repr

/-- Annex I, point 1.1.1(c)(ii): the minimum elongation in percent. -/
def Steel.minElongation (s : Steel) : Nat :=
  match s.parallel, decide (30 ≤ s.thicknessTenthMm) with
  | true, true => 22
  | true, false => 17
  | false, true => 20
  | false, false => 15

/-- Annex I, point 1.1.1(a) to (c)(ii): the steel meets the composition and mechanical
    requirements (the KCV test is `kcvOk`). -/
def Steel.ok (s : Steel) : Bool :=
  s.normalised && decide (s.carbon < 25) && decide (s.sulphur < 5) && decide (s.phosphorus < 5) &&
    decide (s.rmMax < 580) && decide (s.minElongation ≤ s.elongation)

/-- Annex I, point 1.1.2: aluminium; content in tenths of a percent, Rm,max in N/mm2, elongation
    in percent. -/
def aluminiumOk (nonAlloy : Bool) (contentTenthPct : Nat) (annealed : Bool) (rmMax : Nat)
    (parallel : Bool) (elongation : Nat) : Bool :=
  (!nonAlloy || decide (995 ≤ contentTenthPct)) && annealed && decide (rmMax ≤ 350) &&
    decide ((if parallel then 16 else 14) ≤ elongation)

/-- Annex II, point 2.3.1(b), points 3.2.3(c), 4.2(d)(iii): test pressure Ph of 1,5 times the
    design pressure P, in millibar (rounded down). -/
def testPressure (designMbar : Nat) : Nat := designMbar * 3 / 2

/-- Annex II, point 2.3.1(b): for an even design pressure in millibar, Ph is exactly 1,5 P. -/
theorem testPressure_exact (p : Nat) (h : p % 2 = 0) : 2 * testPressure p = 3 * p := by
  unfold testPressure; omega

/-- Annex III, point 3.1(g): a batch consists of at most 3 000 vessels of the same type. -/
def batchOk (size : Nat) : Bool := decide (0 < size) && decide (size ≤ 3000)

/-- Annex II, point 2.3.1(c), (d): the weld check in Module C1. -/
inductive WeldCheck where
  /-- Point (c): tests on test-pieces on the longitudinal welds. -/
  | testPieces
  /-- Point (d): hydrostatic test on five vessels taken at random from each batch. -/
  | fiveVesselHydrostatic
  deriving DecidableEq, Repr

/-- Annex II, point 2.3.1(d): the experimental method replaces the test-piece tests by a
    hydrostatic test on five vessels per batch. -/
def weldCheck : ThicknessMethod → WeldCheck
  | .calculation => .testPieces
  | .experimental => .fiveVesselHydrostatic

/-- Annex II, point 2.3.1(e), (f): in Module C1 a vessel may be placed on the market if its batch
    was accepted and it passed its own pressure test. -/
def c1MayPlace (batchAccepted passedPressureTest : Bool) : Bool :=
  batchAccepted && passedPressureTest

/-- Annex II, point 2.3.1(b): a pneumatic test needs the Member State's acceptance of the test
    safety procedures (C1) or its agreement (C2, C: points 3.2.3(c), 4.2(d)(iii)). -/
def pneumaticTestAllowed (memberStateAccepts : Bool) : Bool := memberStateAccepts

/-! ## Declaration, CE marking and inscriptions (Arts. 14 to 16, Annex III) -/

/-- Art. 14(4): by drawing up the declaration, the manufacturer assumes responsibility. -/
def declarant : Role := .manufacturer

/-- Arts. 6(2), 16, Annex III, point 1: the markings on a vessel. -/
inductive Marking where
  /-- Annex III, point 1.1: the CE marking with the last two digits of the year. -/
  | ce
  /-- Art. 16(3): the identification number of the notified body. -/
  | notifiedBodyNumber
  /-- Annex III, point 1.2: the six particulars. -/
  | inscriptions
  deriving DecidableEq, Repr

/-- Arts. 6(2), 16(3), 38c(7): the markings required; none for a vessel authorised under
    Art. 38c(1). -/
def requiredMarkings (psv : Nat) (authorisedUnderArt38c : Bool) : List Marking :=
  if authorisedUnderArt38c then []
  else if barL 50 < psv then [.ce, .notifiedBodyNumber, .inscriptions]
  else [.inscriptions]

/-- Art. 6(2): a vessel of 50 bar.L or less bears the inscriptions but no CE marking. -/
theorem small_no_ce (psv : Nat) (h : psv ≤ barL 50) :
    requiredMarkings psv false = [.inscriptions] := by
  have h' : ¬ barL 50 < psv := by omega
  simp [requiredMarkings, h']

/-- Art. 15, Art. 30(2) of Regulation 765/2008: the CE marking is lawful only where the Directive
    provides for it, that is above 50 bar.L. -/
def ceAffixing (psv : Nat) (by_ : Role) : Accreditation.CEAffixing :=
  { affixedBy := by_, legislationProvidesCE := decide (barL 50 < psv) }

/-- Art. 15, Art. 30(2) of Regulation 765/2008: a CE marking on a 40 bar.L vessel is unlawful,
    on a 500 bar.L vessel lawful; one affixed by an importer is unlawful. -/
theorem ce_lawfulness :
    (ceAffixing (barL 40) .manufacturer).lawful = false ∧
      (ceAffixing (barL 500) .manufacturer).lawful = true ∧
      (ceAffixing (barL 500) .importer).lawful = false := by decide

/-- Art. 16: the facts of the CE marking on a vessel above 50 bar.L. -/
structure CEFacts where
  /-- Art. 15: the general principles of Art. 30 of Regulation 765/2008. -/
  affixing : Accreditation.CEAffixing := {}
  /-- Art. 16(1): visibly, legibly and indelibly, on the vessel or its data plate. -/
  visibleLegibleIndelible : Bool := true
  /-- Art. 16(2): before placing on the market. -/
  beforePlacing : Bool := true
  /-- Art. 16(3): followed by the number of the notified body involved in production control. -/
  numberFollows : Bool := true
  /-- Annex III, point 1.1: the last two digits of the year of affixing. -/
  yearDigits : Option Nat := none
  /-- The year the marking was affixed. -/
  yearAffixed : Nat := 2026
  deriving DecidableEq, Repr

/-- Annex III, point 1.1: the two year digits to show. -/
def yearSuffix (year : Nat) : Nat := year % 100

/-- Arts. 15, 16(1) to (3), Annex III, point 1.1: the CE marking is correct. -/
def ceMarkingOk (c : CEFacts) : Bool :=
  c.affixing.lawful && c.visibleLegibleIndelible && c.beforePlacing && c.numberFollows &&
    c.yearDigits == some (yearSuffix c.yearAffixed)

/-- Annex III, point 1.2: the particulars on the vessel or its data plate. -/
structure Plate where
  /-- Point 1.2(a): PS in bar. -/
  ps : Bool := true
  /-- Point 1.2(b): Tmax. -/
  tmax : Bool := true
  /-- Point 1.2(c): Tmin. -/
  tmin : Bool := true
  /-- Point 1.2(d): capacity V. -/
  capacity : Bool := true
  /-- Point 1.2(e): name or trade name or mark and address of the manufacturer. -/
  manufacturer : Bool := true
  /-- Point 1.2(f): type and serial or batch identification. -/
  serialOrBatch : Bool := true
  /-- Point 1.3: a data plate is used. -/
  dataPlate : Bool := false
  /-- Point 1.3: the data plate cannot be reused and has a vacant space. -/
  dataPlateNonReusable : Bool := true
  deriving DecidableEq, Repr

/-- Annex III, points 1.2 and 1.3: the inscriptions are complete. -/
def Plate.ok (p : Plate) : Bool :=
  p.ps && p.tmax && p.tmin && p.capacity && p.manufacturer && p.serialOrBatch &&
    (!p.dataPlate || p.dataPlateNonReusable)

/-- Annex III, point 2(a): the instructions repeat the particulars of point 1.2 except the serial
    or batch identification. -/
def instructionsParticulars : List String := ["PS", "Tmax", "Tmin", "V", "manufacturer"]

/-! ## Notified bodies (Arts. 25(5), 29) -/

/-- Art. 25(5): the body may act as a notified body on `today`; the same rule as Art. 25(5) of
    Directive 2014/34/EU (two weeks with accreditation, two months without). -/
def mayActAsNotified (hol : List Date) (notified today : Date)
    (meetsArt21 accredited objection : Bool) : Bool :=
  ATEX.mayActAsNotified hol notified today meetsArt21 accredited objection

/-- Art. 29(3) to (5): the steps of a notified body. -/
inductive BodyStep where
  /-- Art. 29(3), (4): require corrective measures. -/
  | requireCorrection
  /-- Art. 29(3): refuse the certificate. -/
  | refuseCertificate
  /-- Art. 29(4), (5): suspend, restrict or withdraw the certificate. -/
  | suspendOrWithdraw
  deriving DecidableEq, Repr

/-- Art. 29(3) to (5): before a certificate is issued, non-compliance leads to correction and
    refusal; after, to correction and, if not effective, suspension or withdrawal. -/
def bodySteps (certificateIssued compliant correctedEffectively : Bool) : List BodyStep :=
  if compliant then []
  else if !certificateIssued then [.requireCorrection, .refuseCertificate]
  else if correctedEffectively then [.requireCorrection]
  else [.requireCorrection, .suspendOrWithdraw]

/-! ## Safeguard procedure (Arts. 35 to 38) -/

/-- Arts. 35(1), (2), (4) and 37(1), (3): the national steps, as Arts. 19 and 21 of Directive
    2014/35/EU; Art. 35(1) also has the authorities inform the notified body. -/
def nationalSteps (e : LowVoltage.Evaluation) : List LowVoltage.Step := LowVoltage.nationalSteps e

/-- Art. 35(4): provisional measures are taken only if the operator failed to correct in time. -/
theorem provisional_only_after_failure (e : LowVoltage.Evaluation)
    (h : LowVoltage.Step.provisionalMeasures ∈ nationalSteps e) :
    e.correctedInTime = false ∧ e.nonCompliant = true :=
  LowVoltage.provisional_only_after_failure e h

/-- Art. 35(7): the provisional measure is deemed justified three months after receipt without
    objection (counted under Regulation 1182/71). -/
def deemedJustified (hol : List Date) (received today : Date) (objection : Bool) : Bool :=
  LowVoltage.deemedJustified hol received today objection

/-- Art. 35(7): once deemed justified, it stays so. -/
theorem deemedJustified_mono (hol : List Date) (r : Date) {t u : Date} (h : t ≤ u) (o : Bool)
    (ht : deemedJustified hol r t o = true) : deemedJustified hol r u o = true :=
  LowVoltage.deemedJustified_mono hol r h o ht

/-- Art. 35(5)(a), (b): the cause of the non-compliance. -/
inductive Cause where
  /-- Point (a): the vessel fails the requirements on health or safety of persons, domestic
      animals or property. -/
  | failsRequirements
  /-- Point (b): shortcomings in the harmonised standards of Art. 12. -/
  | harmonisedShortcoming
  deriving DecidableEq, Repr

/-- Art. 36(1): the Union safeguard procedure starts on objections or where the Commission
    considers the measure contrary to Union legislation. -/
def unionProcedure (objection commissionConsidersContrary : Bool) : Bool :=
  objection || commissionConsidersContrary

/-- Art. 36(2), (3): consequences of the Commission's decision. -/
inductive Outcome where
  /-- Art. 36(2): all Member States withdraw the vessel from their market. -/
  | allWithdraw
  /-- Art. 36(2), (3): withdrawal and the procedure of Art. 11 of Regulation 1025/2012. -/
  | allWithdrawAndStandardObjection
  /-- Art. 36(2): the Member State concerned withdraws its measure. -/
  | measureWithdrawn
  deriving DecidableEq, Repr

/-- Art. 36(2), (3): the outcome. -/
def art36Outcome (justified : Bool) (cause : Cause) : Outcome :=
  if !justified then .measureWithdrawn
  else match cause with
    | .harmonisedShortcoming => .allWithdrawAndStandardObjection
    | .failsRequirements => .allWithdraw

/-- Art. 36(3): the standards procedure needs a justified measure. -/
theorem standard_objection_needs_justified (c : Cause) :
    art36Outcome false c = .measureWithdrawn := rfl

/-- Art. 38(1)(a) to (i): the findings of formal non-compliance. -/
inductive Finding where
  /-- (a) CE marking in violation of Art. 30 of Regulation 765/2008 or Art. 16. -/
  | ceViolation
  /-- (b) CE marking not affixed. -/
  | ceMissing
  /-- (c) notified body number wrongly affixed or missing. -/
  | numberIrregular
  /-- (d) inscriptions of Annex III, point 1 missing or irregular. -/
  | inscriptionsIrregular
  /-- (e) no EU declaration of conformity. -/
  | noDeclaration
  /-- (f) declaration not drawn up correctly. -/
  | declarationIncorrect
  /-- (g) technical documentation unavailable or incomplete. -/
  | techDocIncomplete
  /-- (h) information of Art. 6(6) or 8(3) absent, false or incomplete. -/
  | contactIrregular
  /-- (i) any other administrative requirement of Art. 6 or 8 not fulfilled. -/
  | otherAdministrative
  deriving DecidableEq, Repr

/-- Art. 38(1): the facts, one Boolean per finding (true: the irregularity exists). -/
structure FormalFacts where
  /-- Art. 38(1)(a). -/
  ceViolation : Bool := false
  /-- Art. 38(1)(b). -/
  ceMissing : Bool := false
  /-- Art. 38(1)(c). -/
  numberIrregular : Bool := false
  /-- Art. 38(1)(d). -/
  inscriptionsIrregular : Bool := false
  /-- Art. 38(1)(e). -/
  noDeclaration : Bool := false
  /-- Art. 38(1)(f). -/
  declarationIncorrect : Bool := false
  /-- Art. 38(1)(g). -/
  techDocIncomplete : Bool := false
  /-- Art. 38(1)(h). -/
  contactIrregular : Bool := false
  /-- Art. 38(1)(i). -/
  otherAdministrative : Bool := false
  deriving DecidableEq, Repr

/-- Art. 38(1): the findings made. -/
def findings (f : FormalFacts) : List Finding :=
  [(f.ceViolation, Finding.ceViolation), (f.ceMissing, .ceMissing),
    (f.numberIrregular, .numberIrregular), (f.inscriptionsIrregular, .inscriptionsIrregular),
    (f.noDeclaration, .noDeclaration), (f.declarationIncorrect, .declarationIncorrect),
    (f.techDocIncomplete, .techDocIncomplete), (f.contactIrregular, .contactIrregular),
    (f.otherAdministrative, .otherAdministrative)].filterMap
    (fun x => if x.1 then some x.2 else none)

/-- Art. 38: the Member State's response. -/
inductive Art38Response where
  /-- No formal non-compliance. -/
  | nothing
  /-- Art. 38(1): require the operator to put an end to the non-compliance. -/
  | requireEnd
  /-- Art. 38(2): restrict, prohibit, recall or withdraw where it persists. -/
  | restrict
  deriving DecidableEq, Repr

/-- Art. 38(1), (2): the response to the findings. -/
def art38Response (f : FormalFacts) (persists : Bool) : Art38Response :=
  if (findings f).isEmpty then .nothing else if persists then .restrict else .requireEnd

/-- Art. 38: a vessel with all formalities in order gives rise to no finding. -/
theorem compliant_no_findings : findings {} = [] := by decide

/-- Art. 38(2): restriction only follows a finding. -/
theorem restrict_needs_finding (f : FormalFacts) (p : Bool) (h : art38Response f p = .restrict) :
    findings f ≠ [] := by
  intro he
  simp [art38Response, he] at h

/-- Arts. 6(2), 38(1)(b): a missing CE marking is a finding only above 50 bar.L, since smaller
    vessels need none; the facts are built from the band. -/
def ceFacts (psv : Nat) (ceAffixed : Bool) : FormalFacts :=
  { ceMissing := decide (barL 50 < psv) && !ceAffixed }

/-- Art. 38(1)(b): a 40 bar.L vessel without CE marking is not formally non-compliant. -/
theorem small_no_ce_finding : findings (ceFacts (barL 40) false) = [] := by decide

/-! ## Emergency procedures (Arts. 38a to 38d) -/

/-- Art. 38a(1) to (3): the cumulative conditions, as Art. 22a of Directive 2014/35/EU. -/
def emergencyApplies (c : LowVoltage.EmergencyConditions) : Bool := LowVoltage.emergencyApplies c

/-- Art. 38a(3) second subparagraph: Art. 38c(7) also applies after the expiry or deactivation of
    the emergency mode, provided it was activated. -/
def art38c7Applies (c : LowVoltage.EmergencyConditions) (modeWasActivated : Bool) : Bool :=
  c.art28Act && c.crisisRelevant && modeWasActivated

/-- Art. 38b(1), (2): priority processing for listed vessels subject to a procedure requiring a
    notified body. -/
def art38bApplies (c : LowVoltage.EmergencyConditions) (listed : Bool) (psv : Nat) : Bool :=
  emergencyApplies c && listed && decide (barL 50 < psv)

/-- Art. 38b: during the emergency, every listed vessel above 50 bar.L is prioritised. -/
theorem listed_prioritised (c : LowVoltage.EmergencyConditions) (h : emergencyApplies c = true)
    (psv : Nat) (hp : barL 50 < psv) : art38bApplies c true psv = true := by
  simp [art38bApplies, h, hp]

/-- Art. 38c(1), (4), (6)(c): a national authorisation to place a vessel on the market without
    the notified body procedure. -/
structure Authorisation where
  /-- Art. 38c(1): the authorising Member State. -/
  grantedBy : Nat
  /-- Art. 38c(4): Member States that recognised it. -/
  recognisedBy : List Nat := []
  /-- Art. 38c(2), (3): validity extended to the Union by an implementing act. -/
  unionExtension : Bool := false
  /-- Art. 38c(6)(c): end date of validity. -/
  endDate : Date
  deriving DecidableEq, Repr

/-- Art. 38c(2), (4): the territory where the authorisation is valid. -/
def Authorisation.validIn (a : Authorisation) (ms : Nat) : Bool :=
  a.unionExtension || ms == a.grantedBy || a.recognisedBy.contains ms

/-- Art. 38c(6)(c): the end date cannot go beyond the last day of the emergency mode. -/
def Authorisation.endDateOk (a : Authorisation) (modeEnd : Date) : Bool :=
  decide (a.endDate ≤ modeEnd)

/-- Art. 38c(4): without an implementing act or recognition, the authorisation is valid at home
    only. -/
theorem authorisation_home_only (n m : Nat) (d : Date) (h : m ≠ n) :
    Authorisation.validIn { grantedBy := n, endDate := d } m = false := by
  simp [Authorisation.validIn, h]

/-- Art. 38c(7): an authorised vessel bears neither the CE marking nor the inscriptions of
    point 1 of Annex III. -/
theorem authorised_no_markings (psv : Nat) : requiredMarkings psv true = [] := rfl

/-- Art. 38c(7): Art. 5 does not apply to an authorised vessel, so free movement is not
    guaranteed. -/
def freeMovement (satisfiesDirective authorisedUnderArt38c : Bool) : Bool :=
  satisfiesDirective && !authorisedUnderArt38c

/-- Art. 38d(1): alternative standards or common specifications, as Art. 22b(1) of Directive
    2014/35/EU. -/
def art38dAvailable (crisisRelevant noReferenceExpected disruptionRestrictsUse : Bool) : Bool :=
  LowVoltage.art22bAvailable crisisRelevant noReferenceExpected disruptionRestrictsUse

/-- Art. 38d(5): presumption from the listed standards or specifications until the last day of
    the emergency mode. -/
def emergencyPresumption (conforms : Bool) (modeEnd today : Date) : Bool :=
  LowVoltage.emergencyPresumption conforms modeEnd today

/-- Art. 38d(5): no presumption from the day following expiry or deactivation. -/
theorem presumption_ends (c : Bool) (m : Date) :
    emergencyPresumption c m (m.addDays 1) = false :=
  LowVoltage.presumption_ends c m

/-- Art. 38d(6): vessels placed on the market by the end of the mode remain deemed conforming,
    unless there is sufficient reason to believe they present a risk. -/
def deemedConformingAfter (conforms : Bool) (placed modeEnd : Date) (riskSuspected : Bool) :
    Bool :=
  LowVoltage.deemedConformingAfter conforms placed modeEnd riskSuspected

end EuLaw.InternalMarket.SimplePressureVessels
