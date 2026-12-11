import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.Accreditation

/-!
# Directive 2006/42/EC: machinery

Directive 2006/42/EC of the European Parliament and of the Council of 17 May 2006 on machinery,
and amending Directive 95/16/EC (recast), OJ L 157, 9.6.2006, p. 24,
ELI <http://data.europa.eu/eli/dir/2006/42/oj>, CELEX 32006L0042.

Version used: the consolidated text 02006L0042-20260530, retrieved from CELLAR on 11 December
2026. It includes the corrigendum C1 (OJ L 76, 16.3.2007, p. 35, marked in Art. 25),
Regulation (EC) No 596/2009 (M1, Arts. 8, 9 and 22), Directive 2009/127/EC (M2, pesticide
application machinery: Art. 2(m), Arts. 4(1), 9, 11(1) and Annex I), Regulation (EU)
No 167/2013 (M3, Art. 1(2)(e), first indent), Directive 2014/33/EU (M4, which deleted Art. 24
amending Directive 95/16/EC), Regulation (EU) 2019/1243 (M5, Art. 2(c), Arts. 8, 9, 21a and 22)
and Directive (EU) 2024/2749 (M6, emergency procedures: Art. 2(n), (o), Arts. 21b to 21f and
22(4)), as marked in the consolidated text. CELLAR records no amending act after M6.

## Repeal by Regulation (EU) 2023/1230

Regulation (EU) 2023/1230 of the European Parliament and of the Council of 14 June 2023 on
machinery and repealing Directive 2006/42/EC and Council Directive 73/361/EEC (OJ L 165,
29.6.2023, p. 1, CELEX 32023R1230) was read on CELLAR in this run, with its corrigendum
32023R1230R(01) (OJ L 169, 4.7.2023, p. 35), which corrects every date of Arts. 51 to 54:

* Art. 51(2): the Directive is repealed with effect from 20 January 2027 (the OJ text read
  14 January 2027, corrected by point 5 of the corrigendum);
* Art. 52(1), first sentence: Member States shall not impede the making available of products
  placed on the market in conformity with the Directive before 20 January 2027 (corrected from
  14 January); no end date is set;
* Art. 52(1), second sentence: Chapter VI of the Regulation applies mutatis mutandis to such
  products instead of Art. 11 of the Directive from 19 July 2023 (corrected from 13 July 2023),
  including procedures already initiated under Art. 11;
* Art. 52(2): EC type-examination certificates and approval decisions issued under Art. 12 of
  the Directive remain valid until they expire.

CELLAR records five further corrigenda (R(02) to R(06)); none has an English language version,
so they do not change the English text read here. The Regulation has been amended by
Regulation (EU) 2024/2748 (inserting Arts. 25a to 25e) and Regulation (EU) 2026/1744 (Arts. 8,
20 and 47); both were read in this run and neither touches Arts. 51 to 54. Only the switch from
the Directive to the Regulation is modelled here; the Regulation itself is not modelled here.

Pending proposals were not checked against their text; none is modelled.

## Modelled

* Scope (Art. 1): the seven kinds of product of Art. 1(1) and the twelve exclusions of
  Art. 1(2), with the carve-out for machinery mounted on vehicles and means of transport.
* Definitions (Art. 2): machinery (first, second, third and fifth indents of Art. 2(a)), interchangeable equipment, safety components
  (four cumulative conditions, Annex V indicative), lifting accessories, partly completed
  machinery.
* Specific Directives (Art. 3), placing on the market (Art. 5(1), (2)), free movement and trade
  fairs (Art. 6), presumption of conformity (Art. 7(1), (2)).
* Conformity assessment (Art. 12, Annexes IV, VIII, IX, X): the three routes, with the
  quantitative criteria of Annex IV points 9 and 17; validity and review of EC type-examination
  certificates (Annex IX point 9), retention periods (Annex II point 2, Annex VII, Annex IX
  point 4, Annex X points 3.3 and 4).
* Partly completed machinery (Art. 13, Annex II Part 1 Section B, Annex VI).
* EC declaration of conformity (Annex II Part 1 Section A).
* CE marking (Art. 16, Annex III), reusing `CEAffixing.lawful` (Art. 30 of Regulation (EC)
  No 765/2008), and non-conformity of marking (Art. 17).
* Safeguard clause (Art. 11), the specific measures it may lead to (Art. 9(1)) and the dispute
  of a harmonised standard (Art. 10); notified bodies (Art. 14(6), (8)).
* Emergency procedures (Arts. 21b, 21d), delegation (Art. 21a).
* Dates: penalties (Art. 23), repeal of Directive 98/37/EC (Art. 25), transposition and
  application (Art. 26), derogation for cartridge-operated machinery (Art. 27), entry into force
  (Art. 28), repeal by Regulation (EU) 2023/1230.

Not modelled: the essential health and safety requirements of Annex I (they are Boolean inputs),
market surveillance (Art. 4), Art. 8, Art. 15, confidentiality (Art. 18), cooperation
(Art. 19), legal remedies (Art. 20), Art. 21, Arts. 21c, 21e and 21f, the committee (Art. 22),
Art. 29, the criteria for notified bodies (Annex XI) and the detail of the quality system of
Annex X.

## Case law

CELLAR links four judgments to the Directive; all were read in this run.

* C-694/21 P, Brunswick Bowling Products v Commission (27 April 2023): the operative part only
  dismisses the appeal, but paras. 51 to 56 hold that Member States not only may but must use
  the safeguard clause of Art. 11 where they find machinery liable to compromise health or
  safety, and that they may do so although other Member States have not
  (`brunswick_other_states_irrelevant`).
* C-127/10, Commission v Greece (7 October 2010): Greece failed to fulfil its obligations by not
  transposing the Directive within the period of Art. 26(1); nothing further is modelled.
* C-653/21 (pressure equipment Directive 2014/68) and C-10/24 (medical devices Regulation
  2017/745) cite the Directive but do not interpret it; they are not relied on.

## Checked figures and rules

* Art. 1(1): seven kinds of product; Art. 2, first sentence: "machinery" designates points (a)
  to (f), not partly completed machinery.
* Art. 1(2): twelve exclusions (a) to (l); (e) keeps machinery mounted on tractors, motor
  vehicles, two- or three-wheel vehicles and air, water and rail transport in scope; the fourth
  indent (competition vehicles) has no such carve-out (see Assumptions); (f) excludes machinery
  installed on seagoing vessels.
* Art. 2(c): four cumulative conditions for a safety component.
* Art. 5(1)(a) to (f): six steps before placing machinery on the market; Art. 5(2): Art. 13 for
  partly completed machinery.
* Art. 12(2) to (4): non-Annex IV machinery, Annex VIII only; Annex IV machinery fully
  manufactured to harmonised standards covering all relevant requirements, Annex VIII, IX (plus
  Annex VIII point 3) or X; otherwise Annex IX or X.
* Annex IV: 23 categories; point 9 presses with travel over 6 mm and speed over 30 mm/s; point
  17 fall from more than 3 m.
* Annex V: 17 indicative safety components.
* Annex II Part 1: 10 particulars of the EC declaration of conformity, 8 of the declaration of
  incorporation; point 2: originals kept at least 10 years from the last date of manufacture.
* Annex III: CE marking at least 5 mm, waivable for small-scale machinery; notified body number
  after full quality assurance.
* Annex VII: technical file and relevant technical documentation available for at least 10
  years after manufacture (of the last unit for series).
* Annex IX points 4 and 9.3: copies kept 15 years from issue; review every five years, renewal
  for five years; point 9.4: placing ceases if not renewed.
* Annex X point 3.3: full reassessment every three years; point 4: documents kept ten years.
* Art. 21a(2): five-year delegation from 26 July 2019, report nine months before the end;
  Art. 21a(6): three months objection, extended by two.
* Art. 23: penalties notified by 29 June 2008; Art. 25: Directive 98/37/EC repealed from
  29 December 2009; Art. 26(1): transposition by 29 June 2008, application from 29 December 2009;
  Art. 27: derogation until 29 June 2011; Art. 28: entry into force on the twentieth day
  following publication (29 June 2006).

## Assumptions

* Art. 2(a), (g): "almost machinery" is read as an assembly meeting the first indent of
  Art. 2(a) (powered, linked parts, one moving) that cannot in itself perform a specific
  application; an assembly missing only on-site connections, or needing only mounting or
  installation, counts as performing a specific application (second and third indents).
* Annex II Part 1 Section A points 5 and 6 ("where appropriate") are read as required exactly
  when EC type-examination, respectively full quality assurance, was used.
* Annex IX point 9.3: a certificate is valid for five years from issue or last renewal, up to
  and including the anniversary date; after the repeal no renewal under the Directive is
  possible, so the certificate lapses at its expiry (Art. 52(2) of Regulation 2023/1230).
* Art. 27: "until 29 June 2011" is read as inclusive.
* Art. 1(2)(e), fourth indent: since it lacks the words "with the exclusion of machinery
  mounted on these vehicles" found in the other indents, machinery mounted on a motor vehicle
  exclusively intended for competition is read as excluded with the vehicle.
* Art. 17(1)(b): machinery authorised under Art. 21d(1) is not treated as lacking the CE marking,
  since Art. 21d(7) forbids the marking; a CE marking on such machinery is a separate breach of
  Art. 21d(7). Art. 21d(7) derogates only from Arts. 6 and 16, so the absence of the EC
  declaration of conformity is still a non-conformity under Art. 17(1)(b).
* Whether a CE marking on partly completed machinery breaches Art. 17(1)(a) is not decided:
  partly completed machinery is a product covered by the Directive, and the text does not say.
* Art. 52(1) of Regulation 2023/1230: products placed on the market from 20 January 2027 must
  comply with the Regulation; conformity with the Directive no longer suffices.
-/

namespace EuLaw.InternalMarket.MachineryDirective

open EuLaw.Time
open EuLaw.InternalMarket.Accreditation (Role CEAffixing)

/-! ## Dates (Arts. 23, 25 to 28) and the repeal by Regulation (EU) 2023/1230 -/

/-- Art. 28: publication in OJ L 157 of 9 June 2006. -/
def published : Date := ⟨2006, 6, 9⟩

/-- Art. 28: entry into force on the 20th day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 28: the Directive entered into force on 29 June 2006. -/
theorem inForce_eq : inForce = ⟨2006, 6, 29⟩ := by decide

/-- Art. 26(1), first subparagraph: transposition by 29 June 2008. -/
def transposition : Date := ⟨2008, 6, 29⟩

/-- Art. 23: penalties notified to the Commission by 29 June 2008. -/
def penaltiesNotification : Date := ⟨2008, 6, 29⟩

/-- Art. 26(1), second subparagraph: national provisions apply from 29 December 2009. -/
def application : Date := ⟨2009, 12, 29⟩

/-- Art. 25: Directive 98/37/EC is repealed as from 29 December 2009. -/
def repealOf98_37 : Date := ⟨2009, 12, 29⟩

/-- Art. 27: end of the derogation for portable cartridge-operated fixing and other impact
    machinery, 29 June 2011. -/
def cartridgeDerogationEnd : Date := ⟨2011, 6, 29⟩

/-- Art. 51(2) of Regulation (EU) 2023/1230 as corrected (OJ L 169, 4.7.2023, p. 35): the
    Directive is repealed with effect from 20 January 2027. -/
def repealDate : Date := ⟨2027, 1, 20⟩

/-- Art. 51(2) of Regulation (EU) 2023/1230 as published in OJ L 165 (14 January 2027), before
    the corrigendum. -/
def repealDateAsPublished : Date := ⟨2027, 1, 14⟩

/-- Art. 52(1), second sentence, of Regulation (EU) 2023/1230 as corrected: Chapter VI of the
    Regulation replaces Art. 11 of the Directive from 19 July 2023. -/
def safeguardSwitch : Date := ⟨2023, 7, 19⟩

/-- Arts. 23, 25 to 28 and Art. 51(2) of Regulation 2023/1230: the dates are in order;
    the penalties notification coincides with transposition and the repeal of Directive 98/37/EC
    with application. -/
theorem dates_ordered :
    published < inForce ∧ inForce < transposition ∧ penaltiesNotification = transposition ∧
      transposition < application ∧ repealOf98_37 = application ∧
      application < cartridgeDerogationEnd ∧ cartridgeDerogationEnd < safeguardSwitch ∧
      safeguardSwitch < repealDate := by decide

/-- Art. 51(2) of Regulation 2023/1230: the corrigendum moved the repeal by six days. -/
theorem corrigendum_shift : repealDate.toDays = repealDateAsPublished.toDays + 6 := by decide

/-- Arts. 25, 26(1) and Art. 51(2) of Regulation 2023/1230: the regime under which machinery
    was placed on the market. -/
inductive Regime where
  /-- Directive 98/37/EC, repealed by Art. 25. -/
  | dir98_37
  /-- This Directive. -/
  | dir2006_42
  /-- Regulation (EU) 2023/1230. -/
  | reg2023_1230
  deriving DecidableEq, Repr

/-- Arts. 25, 26(1) and Art. 51(2) of Regulation 2023/1230: the regime applicable on the date
    of placing on the market. -/
def regimeAt (placed : Date) : Regime :=
  if placed < application then .dir98_37
  else if placed < repealDate then .dir2006_42
  else .reg2023_1230

/-- Art. 26(1) and Art. 51(2) of Regulation 2023/1230: the Directive governs exactly the
    placings from 29 December 2009 to 19 January 2027. -/
theorem regimeAt_dir2006_42_iff (d : Date) :
    regimeAt d = .dir2006_42 ↔ application ≤ d ∧ d < repealDate := by
  unfold regimeAt
  by_cases h1 : d < application
  · have h1' : ¬ application ≤ d := fun h =>
      Nat.lt_irrefl _ (Nat.lt_of_lt_of_le (show d.toDays < application.toDays from h1) h)
    simp [h1, h1']
  · have h1' : application ≤ d := Nat.le_of_not_lt h1
    by_cases h2 : d < repealDate <;> simp [h1, h2, h1']

/-- Art. 52(1) of Regulation 2023/1230: whether a product may be made available on the market.
    A product placed before 20 January 2027 need only conform to the Directive; a later product
    must conform to the Regulation. No end date is set, hence the date of making available is
    irrelevant. -/
def mayBeMadeAvailable (placed _today : Date) (conformsDirective conformsRegulation : Bool) :
    Bool :=
  if placed < repealDate then conformsDirective else conformsRegulation

/-- Art. 52(1) of Regulation 2023/1230: no end date for making available stock placed under the
    Directive. -/
theorem no_sell_off_deadline (placed t₁ t₂ : Date) (d r : Bool) :
    mayBeMadeAvailable placed t₁ d r = mayBeMadeAvailable placed t₂ d r := rfl

/-- Art. 52(1) of Regulation 2023/1230 counterexample: machinery placed on 20 January 2027 that
    conforms only to the Directive is not protected; the day before it is. -/
theorem art52_cutoff :
    mayBeMadeAvailable ⟨2027, 1, 20⟩ ⟨2030, 1, 1⟩ true false = false ∧
      mayBeMadeAvailable ⟨2027, 1, 19⟩ ⟨2030, 1, 1⟩ true false = true := by decide

/-- Art. 11 and Art. 52(1), second sentence, of Regulation 2023/1230: the safeguard procedure
    governing a step taken on a given date for machinery placed under the Directive. -/
inductive SafeguardProcedure where
  /-- Art. 11 of the Directive. -/
  | art11
  /-- Chapter VI of Regulation (EU) 2023/1230, applied mutatis mutandis. -/
  | regulationChapterVI
  deriving DecidableEq, Repr

/-- Art. 52(1), second sentence, of Regulation 2023/1230: from 19 July 2023, Chapter VI of the
    Regulation applies instead of Art. 11, including to procedures already initiated. -/
def safeguardProcedure (step : Date) : SafeguardProcedure :=
  if step < safeguardSwitch then .art11 else .regulationChapterVI

/-- Art. 52(1) of Regulation 2023/1230: the safeguard switch precedes the repeal, so Art. 11 of
    the Directive was already displaced while the Directive was still in force. -/
theorem safeguard_switch_before_repeal :
    safeguardProcedure ⟨2026, 1, 1⟩ = .regulationChapterVI ∧
      regimeAt ⟨2026, 1, 1⟩ = .dir2006_42 := by decide

/-- Art. 27: a Member State may allow cartridge-operated fixing and other impact machinery that
    conforms to the national provisions in force on adoption until 29 June 2011 (read as
    inclusive). -/
def cartridgeNationalAllowed (placed : Date) (memberStateAllows conformsNational : Bool) : Bool :=
  memberStateAllows && conformsNational && decide (placed ≤ cartridgeDerogationEnd)

/-! ## Scope (Art. 1) -/

/-- Art. 1(1): the products to which the Directive applies. -/
inductive ProductKind where
  /-- Art. 1(1)(a), Art. 2(a). -/
  | machinery
  /-- Art. 1(1)(b), Art. 2(b). -/
  | interchangeableEquipment
  /-- Art. 1(1)(c), Art. 2(c). -/
  | safetyComponent
  /-- Art. 1(1)(d), Art. 2(d). -/
  | liftingAccessory
  /-- Art. 1(1)(e), Art. 2(e). -/
  | chainsRopesWebbing
  /-- Art. 1(1)(f), Art. 2(f): a device placed with its guard is one product. -/
  | removableTransmissionDevice
  /-- Art. 1(1)(g), Art. 2(g). -/
  | partlyCompleted
  deriving DecidableEq, Repr

/-- Art. 2, first sentence: "machinery" designates the products of Art. 1(1)(a) to (f), not
    partly completed machinery. -/
def ProductKind.isMachinery : ProductKind → Bool
  | .partlyCompleted => false
  | _ => true

/-- Art. 1(2)(e): the means of transport excluded. -/
inductive Transport where
  /-- First indent: agricultural and forestry tractors. -/
  | tractor
  /-- Second indent: motor vehicles and trailers of Directive 70/156/EEC. -/
  | motorVehicle
  /-- Third indent: two- or three-wheel vehicles of Directive 2002/24/EC. -/
  | twoOrThreeWheel
  /-- Fourth indent: motor vehicles exclusively intended for competition. -/
  | competitionVehicle
  /-- Fifth indent: means of transport by air, on water and on rail networks. -/
  | airWaterRail
  deriving DecidableEq, Repr

/-- Art. 1(2)(e): machinery mounted on the means of transport stays in scope, except on
    competition vehicles (fourth indent, no carve-out). -/
def Transport.mountedCarveOut : Transport → Bool
  | .competitionVehicle => false
  | _ => true

/-- Art. 1(2)(k): the areas of electrical and electronic products excluded. -/
inductive LowVoltageArea where
  /-- Household appliances intended for domestic use. -/
  | household
  /-- Audio and video equipment. -/
  | audioVideo
  /-- Information technology equipment. -/
  | informationTechnology
  /-- Ordinary office machinery. -/
  | officeMachinery
  /-- Low-voltage switchgear and control gear. -/
  | switchgear
  /-- Electric motors. -/
  | electricMotors
  deriving DecidableEq, Repr

/-- Art. 1(2)(l): the high-voltage electrical equipment excluded. -/
inductive HighVoltageEquipment where
  /-- Switch gear and control gear. -/
  | switchgear
  /-- Transformers. -/
  | transformers
  deriving DecidableEq, Repr

/-- Art. 1(2): the facts that may trigger an exclusion. -/
inductive Exclusion where
  /-- Art. 1(2)(a): a safety component used as a spare part; it must replace an identical
      component and be supplied by the manufacturer of the original machinery. -/
  | spareSafetyComponent (identical byOriginalManufacturer : Bool)
  /-- Art. 1(2)(b): specific equipment for fairgrounds and amusement parks. -/
  | fairground
  /-- Art. 1(2)(c): machinery for nuclear purposes; excluded only if its failure may result in
      an emission of radioactivity. -/
  | nuclear (radioactiveEmissionOnFailure : Bool)
  /-- Art. 1(2)(d): weapons, including firearms. -/
  | weapon
  /-- Art. 1(2)(e): a means of transport, or machinery mounted on it. -/
  | transport (t : Transport) (mountedMachinery : Bool)
  /-- Art. 1(2)(f): seagoing vessels, mobile offshore units and machinery installed on board. -/
  | seagoing
  /-- Art. 1(2)(g): machinery specially designed and constructed for military or police
      purposes. -/
  | militaryOrPolice
  /-- Art. 1(2)(h): research machinery for laboratories; excluded only for temporary use. -/
  | laboratoryResearch (temporaryUse : Bool)
  /-- Art. 1(2)(i): mine winding gear. -/
  | mineWinding
  /-- Art. 1(2)(j): machinery intended to move performers during artistic performances. -/
  | movingPerformers
  /-- Art. 1(2)(k): electrical and electronic products in the listed areas, excluded only
      insofar as covered by the low voltage Directive. -/
  | lowVoltage (area : LowVoltageArea) (coveredByLVD : Bool)
  /-- Art. 1(2)(l): high-voltage switch gear, control gear and transformers. -/
  | highVoltage (e : HighVoltageEquipment)
  deriving DecidableEq, Repr

/-- Art. 1(2): whether the exclusion applies to a product of the given kind. -/
def Exclusion.applies (k : ProductKind) : Exclusion → Bool
  | .spareSafetyComponent identical original => k == .safetyComponent && identical && original
  | .nuclear emission => emission
  | .transport t mounted => !(mounted && t.mountedCarveOut)
  | .laboratoryResearch temporary => temporary
  | .lowVoltage _ covered => covered
  | _ => true

/-- Art. 1: a product and the exclusion that may apply to it. -/
structure Product where
  /-- Art. 1(1): the kind of product. -/
  kind : ProductKind := .machinery
  /-- Art. 1(2): the facts relevant to an exclusion, if any. -/
  exclusion : Option Exclusion := none
  deriving DecidableEq, Repr

/-- Art. 1: the product is within the scope of the Directive. -/
def inScope (p : Product) : Bool :=
  match p.exclusion with
  | none => true
  | some e => !(e.applies p.kind)

/-- Art. 1(2)(e): machinery mounted on a tractor, motor vehicle, two- or three-wheel vehicle,
    aircraft, ship or train stays in scope. -/
theorem mounted_in_scope (k : ProductKind) (t : Transport) (h : t ≠ .competitionVehicle) :
    inScope { kind := k, exclusion := some (.transport t true) } = true := by
  cases t <;> simp_all [inScope, Exclusion.applies, Transport.mountedCarveOut]

/-- Art. 1(2)(e), fourth indent, counterexample: on the reading set out in the Assumptions (no
    carve-out in that indent), machinery mounted on a competition vehicle is excluded. -/
theorem competition_mounted_excluded :
    inScope { exclusion := some (.transport .competitionVehicle true) } = false := by decide

/-- Art. 1(2)(f): machinery installed on board a seagoing vessel is excluded, unlike machinery
    mounted on other means of water transport. -/
theorem seagoing_vs_inland :
    inScope { exclusion := some .seagoing } = false ∧
      inScope { exclusion := some (.transport .airWaterRail true) } = true := by decide

/-- Art. 1(2)(a) counterexample: a spare safety component that is not identical to the original,
    or not supplied by the original manufacturer, stays in scope. -/
theorem spare_part_needs_both :
    inScope { kind := .safetyComponent, exclusion := some (.spareSafetyComponent false true) }
        = true ∧
      inScope { kind := .safetyComponent, exclusion := some (.spareSafetyComponent true false) }
        = true ∧
      inScope { kind := .safetyComponent, exclusion := some (.spareSafetyComponent true true) }
        = false := by decide

/-- Art. 1(2)(k) counterexample: a household appliance is excluded only insofar as the low
    voltage Directive covers it (for example, not a battery-powered one below its voltage
    range). -/
theorem household_needs_lvd :
    inScope { exclusion := some (.lowVoltage .household false) } = true ∧
      inScope { exclusion := some (.lowVoltage .household true) } = false := by decide

/-! ## Definitions (Art. 2) -/

/-- Art. 2(a): the power source of an assembly. -/
inductive Drive where
  /-- First indent: a drive system other than directly applied human or animal effort, fitted
      or intended to be fitted. -/
  | powered
  /-- Fifth indent: directly applied human effort, for an assembly intended for lifting
      loads. -/
  | manualLifting
  /-- Directly applied human or animal effort, for any other purpose. -/
  | manualOther
  deriving DecidableEq, Repr

/-- Art. 2(a), (g): the facts of an assembly. -/
structure Assembly where
  /-- Art. 2(a): linked parts or components, at least one of which moves, joined together. -/
  linkedPartsOneMoves : Bool := true
  /-- Art. 2(a): the power source. -/
  drive : Drive := .powered
  /-- Art. 2(a), first to third indents, and (g): the assembly can in itself perform a specific
      application, possibly missing only on-site connections or needing mounting or
      installation. -/
  specificApplication : Bool := true
  /-- Art. 2(g), second sentence: the assembly is a drive system. -/
  isDriveSystem : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(a), (g): whether an assembly is machinery, partly completed machinery or neither. -/
def classifyAssembly (a : Assembly) : Option ProductKind :=
  if a.isDriveSystem then some .partlyCompleted
  else if !a.linkedPartsOneMoves then none
  else match a.drive with
    | .powered => some (if a.specificApplication then .machinery else .partlyCompleted)
    | .manualLifting => some .machinery
    | .manualOther => none

/-- Art. 2(g), second sentence: a drive system is always partly completed machinery. -/
theorem drive_system_partly (a : Assembly) (h : a.isDriveSystem = true) :
    classifyAssembly a = some .partlyCompleted := by
  simp [classifyAssembly, h]

/-- Art. 2(a), fifth indent: a manually powered hoist is machinery, while another manually
    powered assembly is not. -/
theorem manual_hoist_machinery :
    classifyAssembly { drive := .manualLifting } = some .machinery ∧
      classifyAssembly { drive := .manualOther } = none := by decide

/-- Art. 2(b): interchangeable equipment is assembled by the operator after putting into
    service to change or add a function, and is not a tool. -/
def isInterchangeableEquipment (assembledByOperator changesOrAddsFunction isTool : Bool) : Bool :=
  assembledByOperator && changesOrAddsFunction && !isTool

/-- Art. 2(c): the four cumulative conditions for a safety component. -/
structure ComponentFacts where
  /-- First indent: serves to fulfil a safety function. -/
  safetyFunction : Bool := true
  /-- Second indent: independently placed on the market. -/
  independentlyPlaced : Bool := true
  /-- Third indent: failure or malfunction endangers the safety of persons. -/
  failureEndangers : Bool := true
  /-- Fourth indent: not necessary for the machinery to function, or replaceable by normal
      components. -/
  notNecessaryToFunction : Bool := true
  deriving DecidableEq, Repr

/-- Annex V: the indicative list of safety components. -/
inductive AnnexV where
  | transmissionGuards | presenceSensing | interlockingGuards | logicUnits | failureDetectingValves
  | extractionSystems | movingPartsGuards | liftingMonitoring | restraintSystems | emergencyStop
  | electrostaticDischarge | energyLimiters | noiseVibrationReduction | rops | fops
  | twoHandControl | personLiftingComponents
  deriving DecidableEq, Repr

/-- Annex V: the 17 items. -/
def AnnexV.all : List AnnexV :=
  [.transmissionGuards, .presenceSensing, .interlockingGuards, .logicUnits,
    .failureDetectingValves, .extractionSystems, .movingPartsGuards, .liftingMonitoring,
    .restraintSystems, .emergencyStop, .electrostaticDischarge, .energyLimiters,
    .noiseVibrationReduction, .rops, .fops, .twoHandControl, .personLiftingComponents]

/-- Annex V: the list has 17 items. -/
theorem annexV_length : AnnexV.all.length = 17 := rfl

/-- Art. 2(c): a component is a safety component if the four conditions are met; the listing
    in Annex V is only indicative and does not enter the test. -/
def isSafetyComponent (c : ComponentFacts) (_listed : Option AnnexV) : Bool :=
  c.safetyFunction && c.independentlyPlaced && c.failureEndangers && c.notNecessaryToFunction

/-- Art. 2(c), second subparagraph: an emergency stop device listed in Annex V but supplied only
    as part of machinery is not a safety component. -/
theorem annexV_indicative :
    isSafetyComponent { independentlyPlaced := false } (some .emergencyStop) = false := by decide

/-- Art. 2(c): each condition is necessary. -/
theorem safety_component_conditions (c : ComponentFacts) (l : Option AnnexV)
    (h : isSafetyComponent c l = true) :
    c.safetyFunction = true ∧ c.independentlyPlaced = true ∧ c.failureEndangers = true ∧
      c.notNecessaryToFunction = true := by
  simp only [isSafetyComponent, Bool.and_eq_true] at h
  exact ⟨h.1.1.1, h.1.1.2, h.1.2, h.2⟩

/-- Art. 2(d): a lifting accessory is not attached to the lifting machinery, allows the load to
    be held, and is independently placed on the market; slings and their components always
    are. -/
def isLiftingAccessory (sling notAttached holdsLoad independentlyPlaced : Bool) : Bool :=
  sling || (notAttached && holdsLoad && independentlyPlaced)

/-! ## Annex IV -/

/-- Annex IV: the 23 categories of machinery subject to Art. 12(3) and (4). -/
inductive AnnexIV where
  | circularSaw | surfacePlaning | thicknesser | bandSaw | combinedWoodworking | tenoning
  | spindleMoulding | chainsaw | press | plasticsMoulding | rubberMoulding | underground
  | refuseTruck | transmissionDevice | transmissionGuard | vehicleServicingLift | personLifting
  | cartridgeFixing | presenceSensing | interlockingGuard | logicUnit | rops | fops
  deriving DecidableEq, Repr

/-- Annex IV: all the categories, in the order of the Annex. -/
def AnnexIV.all : List AnnexIV :=
  [.circularSaw, .surfacePlaning, .thicknesser, .bandSaw, .combinedWoodworking, .tenoning,
    .spindleMoulding, .chainsaw, .press, .plasticsMoulding, .rubberMoulding, .underground,
    .refuseTruck, .transmissionDevice, .transmissionGuard, .vehicleServicingLift, .personLifting,
    .cartridgeFixing, .presenceSensing, .interlockingGuard, .logicUnit, .rops, .fops]

/-- Annex IV: 23 categories. -/
theorem annexIV_length : AnnexIV.all.length = 23 := rfl

/-- Annex IV point 9: presses for cold working of metals with manual loading or unloading are
    listed only if the travel exceeds 6 mm and the speed exceeds 30 mm/s (both in tenths of a
    millimetre). -/
def pressInAnnexIV (manualLoading : Bool) (travelTenthMm speedTenthMmPerS : Nat) : Bool :=
  manualLoading && decide (60 < travelTenthMm) && decide (300 < speedTenthMmPerS)

/-- Annex IV point 9: both thresholds must be exceeded. -/
theorem press_thresholds_cumulative :
    pressInAnnexIV true 61 301 = true ∧ pressInAnnexIV true 60 1000 = false ∧
      pressInAnnexIV true 1000 300 = false := by decide

/-- Annex IV point 17: devices for lifting persons are listed only for a fall hazard from more
    than three metres (height in centimetres). -/
def personLiftInAnnexIV (fallHeightCm : Nat) : Bool := decide (300 < fallHeightCm)

/-- Annex IV point 17: exactly 3 m is not enough. -/
theorem person_lift_three_metres :
    personLiftInAnnexIV 300 = false ∧ personLiftInAnnexIV 301 = true := by decide

/-- Annex IV and Annex V: the categories listed in both (safety components subject to
    Art. 12(3) and (4)). -/
def AnnexV.annexIV : AnnexV → Option AnnexIV
  | .transmissionGuards => some .transmissionGuard
  | .presenceSensing => some .presenceSensing
  | .interlockingGuards => some .interlockingGuard
  | .logicUnits => some .logicUnit
  | .rops => some .rops
  | .fops => some .fops
  | _ => none

/-- Annex IV and Annex V: six of the 17 indicative safety components are also in Annex IV. -/
theorem annexV_in_annexIV_count :
    (AnnexV.all.filter (fun c => c.annexIV.isSome)).length = 6 := by decide

/-! ## Conformity assessment (Art. 12, Annexes VIII to X) -/

/-- Art. 12: the conformity assessment procedures. -/
inductive Procedure where
  /-- Annex VIII: internal checks on the manufacture of machinery. -/
  | internalChecks
  /-- Annex IX plus Annex VIII point 3: EC type-examination. -/
  | typeExamination
  /-- Annex X: full quality assurance. -/
  | fullQualityAssurance
  deriving DecidableEq, Repr

/-- Arts. 12(3), (4), 14(1): a notified body takes part in EC type-examination and full
    quality assurance, not in internal checks. -/
def Procedure.notifiedBody : Procedure → Bool
  | .internalChecks => false
  | _ => true

/-- Art. 12: the facts deciding the route. -/
structure Assessment where
  /-- Art. 12(2) to (4): the Annex IV category, if any. -/
  annexIV : Option AnnexIV := none
  /-- Art. 12(3): manufactured in accordance with the harmonised standards of Art. 7(2) (not
      only partly). -/
  fullyAppliedHarmonised : Bool := false
  /-- Art. 12(3): those standards cover all the relevant essential health and safety
      requirements (false also where no harmonised standard exists). -/
  standardsCoverAll : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12(2) to (4): the paragraph applicable. -/
inductive Route where
  /-- Art. 12(2): machinery not in Annex IV. -/
  | art12_2
  /-- Art. 12(3): Annex IV machinery fully manufactured to harmonised standards covering all
      relevant requirements. -/
  | art12_3
  /-- Art. 12(4): any other Annex IV machinery. -/
  | art12_4
  deriving DecidableEq, Repr

/-- Art. 12(2) to (4): the route of the assessment; (4) is the exact complement of (3) for
    Annex IV machinery. -/
def route (a : Assessment) : Route :=
  if a.annexIV.isNone then .art12_2
  else if a.fullyAppliedHarmonised && a.standardsCoverAll then .art12_3
  else .art12_4

/-- Art. 12(2) to (4): the procedures available on each route. -/
def Route.procedures : Route → List Procedure
  | .art12_2 => [.internalChecks]
  | .art12_3 => [.internalChecks, .typeExamination, .fullQualityAssurance]
  | .art12_4 => [.typeExamination, .fullQualityAssurance]

/-- Art. 12(1): the procedures the manufacturer may choose from. -/
def allowedProcedures (a : Assessment) : List Procedure := (route a).procedures

/-- Art. 12(2): machinery outside Annex IV is assessed only by internal checks. -/
theorem not_annexIV_internal_only (a : Assessment) (h : a.annexIV = none) :
    allowedProcedures a = [.internalChecks] := by
  simp [allowedProcedures, route, h, Route.procedures]

/-- Art. 12(4): without full application of harmonised standards covering everything, every
    available procedure involves a notified body. -/
theorem art12_4_needs_notified_body (a : Assessment) (h1 : a.annexIV.isSome = true)
    (h2 : (a.fullyAppliedHarmonised && a.standardsCoverAll) = false) (p : Procedure)
    (hp : p ∈ allowedProcedures a) : p.notifiedBody = true := by
  have hr : route a = .art12_4 := by
    simp [route, h2, Option.isNone_iff_eq_none, Option.isSome_iff_ne_none.mp h1]
  rw [allowedProcedures, hr] at hp
  simp [Route.procedures] at hp
  rcases hp with rfl | rfl <;> rfl

/-- Art. 12(3), (4): the routes of paragraph 4 are a subset of those of paragraph 3. -/
theorem art12_4_subset_art12_3 (p : Procedure) (h : p ∈ Route.art12_4.procedures) :
    p ∈ Route.art12_3.procedures := by
  cases p <;> simp_all [Route.procedures]

/-- Art. 12(3)(c), (4)(b): full quality assurance is always available for Annex IV
    machinery. -/
theorem fullQA_available (a : Assessment) (h : a.annexIV.isSome = true) :
    Procedure.fullQualityAssurance ∈ allowedProcedures a := by
  unfold allowedProcedures route
  cases ha : a.annexIV with
  | none => simp [ha] at h
  | some c =>
    by_cases hs : (a.fullyAppliedHarmonised && a.standardsCoverAll) = true <;>
      simp [hs, Route.procedures]

/-- Art. 12(3): applying harmonised standards fully never removes an option. -/
theorem standards_monotone (c : AnnexIV) (f s : Bool) (p : Procedure)
    (h : p ∈ allowedProcedures ⟨some c, f, s⟩) :
    p ∈ allowedProcedures ⟨some c, true, true⟩ := by
  cases f <;> cases s <;> cases p <;>
    simp_all [allowedProcedures, route, Route.procedures]

/-- Art. 12(3), (4) counterexample: an Annex IV chainsaw made only partly to harmonised
    standards cannot be self-certified. -/
theorem chainsaw_partly_no_self_cert :
    Procedure.internalChecks ∉
      allowedProcedures ⟨some .chainsaw, false, true⟩ := by decide

/-- Annex IX point 9.3: the end of a five-year validity period of an EC type-examination
    certificate issued or last renewed on the given date. -/
def certificateExpiry (issuedOrRenewed : Date) : Date := issuedOrRenewed.addMonths 60

/-- Annex IX points 9.3, 9.4 and Art. 52(2) of Regulation 2023/1230: the certificate is valid
    on the given day. -/
def certificateValid (issuedOrRenewed today : Date) : Bool :=
  decide (today ≤ certificateExpiry issuedOrRenewed)

/-- Annex IX point 9.3 and Art. 51(2) of Regulation 2023/1230: a review and renewal under the
    Directive is possible only before its repeal. -/
def renewalPossible (review : Date) : Bool := decide (review < repealDate)

/-- Annex IX points 4 and 9.3: copies of the certificate and the technical file are kept for
    15 years from issue. -/
def certificateRetentionEnd (issued : Date) : Date := issued.addMonths 180

/-- Annex IX points 4 and 9.3: for a certificate issued on 29 February 2024 the validity ends on
    28 February 2029 and the retention on 28 February 2039 (the day is clamped to the month). -/
theorem leap_day_certificate :
    certificateExpiry ⟨2024, 2, 29⟩ = ⟨2029, 2, 28⟩ ∧
      certificateRetentionEnd ⟨2024, 2, 29⟩ = ⟨2039, 2, 28⟩ := by decide

/-- Annex II point 2, Annex VII Part A point 2 and Part B, Annex X point 4: documents kept or
    available for at least 10 years from the (last) date of manufacture. -/
def tenYearRetentionEnd (lastManufacture : Date) : Date := lastManufacture.addMonths 120

/-- Annex II point 2 and Annex VII: the retention ends after the last date of manufacture. -/
theorem tenYearRetention_after {d : Date} (h : d.Valid) :
    d.toDays ≤ (tenYearRetentionEnd d).toDays := Date.toDays_le_addMonths h 120

/-- Annex VII Part A point 2: for series manufacture the period runs from the last unit, so a
    later last unit never shortens it. -/
theorem tenYearRetention_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    tenYearRetentionEnd a ≤ tenYearRetentionEnd b := Date.addMonths_mono ha hb h 120

/-- Annex X point 3.3: the periodic audits must achieve a full reassessment every three
    years. -/
def qaReassessmentDue (lastReassessment : Date) : Date := lastReassessment.addMonths 36

/-! ## Placing on the market (Arts. 5, 6, 7) and declarations (Annex II) -/

/-- Art. 5(1): the steps before placing machinery on the market or putting it into service. -/
structure MachineryChecklist where
  /-- Art. 5(1)(a): the relevant essential health and safety requirements of Annex I are met. -/
  meetsEHSR : Bool := true
  /-- Art. 5(1)(b): the technical file of Annex VII Part A is available. -/
  technicalFile : Bool := true
  /-- Art. 5(1)(c): the necessary information, such as instructions, is provided. -/
  information : Bool := true
  /-- Art. 5(1)(d): the conformity assessment procedure carried out. -/
  procedure : Option Procedure := some .internalChecks
  /-- Art. 5(1)(e): the EC declaration of conformity is drawn up and accompanies the
      machinery. -/
  declaration : Bool := true
  /-- Art. 5(1)(f): the CE marking is affixed in accordance with Art. 16. -/
  ceMarking : Bool := true
  deriving DecidableEq, Repr

/-- Art. 5(1), Art. 12: the manufacturer may place the machinery on the market. -/
def MachineryChecklist.mayPlace (a : Assessment) (c : MachineryChecklist) : Bool :=
  c.meetsEHSR && c.technicalFile && c.information && c.declaration && c.ceMarking &&
    match c.procedure with
    | some p => (allowedProcedures a).contains p
    | none => false

/-- Art. 5(1)(d) and Art. 12(4): Annex IV machinery without full harmonised standards cannot
    be placed after internal checks only, even if every other step is done. -/
theorem wrong_procedure_blocks (c : AnnexIV) :
    ({} : MachineryChecklist).mayPlace { annexIV := some c } = false := by
  cases c <;> decide

/-- Art. 5(2), Art. 13(1): the steps before placing partly completed machinery on the
    market. -/
structure PartlyCompletedChecklist where
  /-- Art. 13(1)(a): relevant technical documentation of Annex VII Part B. -/
  technicalDocumentation : Bool := true
  /-- Art. 13(1)(b): assembly instructions of Annex VI. -/
  assemblyInstructions : Bool := true
  /-- Art. 13(1)(c): declaration of incorporation of Annex II Part 1 Section B. -/
  declarationOfIncorporation : Bool := true
  deriving DecidableEq, Repr

/-- Art. 5(2), Art. 13(1): partly completed machinery may be placed on the market. -/
def PartlyCompletedChecklist.mayPlace (c : PartlyCompletedChecklist) : Bool :=
  c.technicalDocumentation && c.assemblyInstructions && c.declarationOfIncorporation

/-- Art. 6(2): Member States shall not impede partly completed machinery with a declaration of
    incorporation. -/
def freeMovementPartlyCompleted (c : PartlyCompletedChecklist) : Bool :=
  c.declarationOfIncorporation

/-- Art. 5(1)(f), (2), Art. 13: the CE marking is required for machinery, not for partly
    completed machinery. -/
def ceRequired (k : ProductKind) : Bool := k.isMachinery

/-- Art. 13(2): where the assembly instructions and the declaration of incorporation are kept. -/
inductive IncorporationDocsLocation where
  /-- They accompany the partly completed machinery. -/
  | accompanyPartlyCompleted
  /-- They form part of the technical file of the final machinery. -/
  | finalTechnicalFile
  deriving DecidableEq, Repr

/-- Art. 13(2): before incorporation they accompany the partly completed machinery, then they
    form part of the technical file of the final machinery. -/
def incorporationDocsLocation (incorporated : Bool) : IncorporationDocsLocation :=
  if incorporated then .finalTechnicalFile else .accompanyPartlyCompleted

/-- Art. 6(1): Member States shall not impede machinery complying with the Directive. -/
def freeMovementMachinery (complies : Bool) : Bool := complies

/-- Art. 6(3): non-conforming machinery may be shown at trade fairs if a visible sign says so,
    and, when demonstrated, adequate safety measures are taken. -/
def mayShowNonConforming (visibleSign demonstrated safetyMeasures : Bool) : Bool :=
  visibleSign && (!demonstrated || safetyMeasures)

/-- Art. 7(1): machinery bearing the CE marking and accompanied by the EC declaration of
    conformity is regarded as complying. -/
def presumedCompliant (ceMarked declaration : Bool) : Bool := ceMarked && declaration

/-- Art. 7(2): a published harmonised standard gives a presumption only for the essential
    requirements it covers (identified by their section in Annex I). -/
def presumedForRequirement (published applied : Bool) (covered : List String) (ehsr : String) :
    Bool :=
  published && applied && covered.contains ehsr

/-- Art. 7(2) counterexample: a standard covering sections 1.1.6 and 1.6.1 gives no presumption
    for section 1.3.7. -/
theorem standard_presumption_limited :
    presumedForRequirement true true ["1.1.6", "1.6.1"] "1.3.7" = false := by decide

/-- Art. 3: the Directive applies to a hazard unless another Directive covers it more
    specifically, from the date of implementation of that Directive. -/
def appliesToHazard (otherDirectiveImplemented : Option Date) (d : Date) : Bool :=
  match otherDirectiveImplemented with
  | none => true
  | some imp => decide (d < imp)

/-- Annex II Part 1 Section A: the particulars of the EC declaration of conformity. -/
inductive ConformityParticular where
  /-- Point 1: business name and full address of the manufacturer (and representative). -/
  | manufacturer
  /-- Point 2: person authorised to compile the technical file, established in the Union. -/
  | technicalFileCompiler
  /-- Point 3: description and identification of the machinery. -/
  | description
  /-- Point 4: sentence declaring conformity with the Directive (and others). -/
  | conformitySentence
  /-- Point 5: notified body of the EC type-examination and certificate number. -/
  | typeExaminationBody
  /-- Point 6: notified body which approved the full quality assurance system. -/
  | qualityAssuranceBody
  /-- Point 7: harmonised standards used. -/
  | harmonisedStandards
  /-- Point 8: other technical standards and specifications used. -/
  | otherStandards
  /-- Point 9: place and date. -/
  | placeAndDate
  /-- Point 10: identity and signature of the empowered person. -/
  | signatory
  deriving DecidableEq, Repr

/-- Annex II Part 1 Section A: the particulars required, given the procedure followed and the
    standards used (points 5 to 8 "where appropriate"). -/
def conformityRequired (p : Procedure) (harmonisedUsed otherUsed : Bool) :
    List ConformityParticular :=
  [.manufacturer, .technicalFileCompiler, .description, .conformitySentence] ++
    (if p == .typeExamination then [.typeExaminationBody] else []) ++
    (if p == .fullQualityAssurance then [.qualityAssuranceBody] else []) ++
    (if harmonisedUsed then [.harmonisedStandards] else []) ++
    (if otherUsed then [.otherStandards] else []) ++ [.placeAndDate, .signatory]

/-- Annex II Part 1 Section A: the declaration contains every required particular. -/
def declarationComplete (p : Procedure) (harmonisedUsed otherUsed : Bool)
    (items : List ConformityParticular) : Bool :=
  (conformityRequired p harmonisedUsed otherUsed).all items.contains

/-- Annex II Part 1 Section A: between 6 and 9 of the 10 particulars are required (points 5
    and 6 never both). -/
theorem conformityRequired_bounds (p : Procedure) (h o : Bool) :
    6 ≤ (conformityRequired p h o).length ∧ (conformityRequired p h o).length ≤ 9 := by
  cases p <;> cases h <;> cases o <;> decide

/-- Annex II Part 1 Section B: the particulars of the declaration of incorporation. -/
inductive IncorporationParticular where
  /-- Point 1: manufacturer of the partly completed machinery (and representative). -/
  | manufacturer
  /-- Point 2: person authorised to compile the relevant technical documentation. -/
  | documentationCompiler
  /-- Point 3: description and identification. -/
  | description
  /-- Point 4: essential requirements applied and fulfilled, documentation under Annex VII
      Part B. -/
  | requirementsApplied
  /-- Point 5: undertaking to transmit information to national authorities. -/
  | transmissionUndertaking
  /-- Point 6: statement that it must not be put into service before the final machinery is
      declared in conformity. -/
  | notIntoServiceStatement
  /-- Point 7: place and date. -/
  | placeAndDate
  /-- Point 8: identity and signature of the empowered person. -/
  | signatory
  deriving DecidableEq, Repr

/-- Annex II Part 1 Section B: the particulars required (point 6 "where appropriate"). -/
def incorporationRequired (statementAppropriate : Bool) : List IncorporationParticular :=
  [.manufacturer, .documentationCompiler, .description, .requirementsApplied,
    .transmissionUndertaking] ++ (if statementAppropriate then [.notIntoServiceStatement] else [])
    ++ [.placeAndDate, .signatory]

/-- Annex II Part 1 Section B: the declaration of incorporation is complete. -/
def incorporationComplete (statementAppropriate : Bool) (items : List IncorporationParticular) :
    Bool :=
  (incorporationRequired statementAppropriate).all items.contains

/-- Annex II Part 1 Section B: at most eight particulars, no notified body. -/
theorem incorporation_length (b : Bool) : (incorporationRequired b).length ≤ 8 := by
  cases b <;> decide

/-! ## CE marking (Arts. 16, 17, Annex III) -/

/-- Art. 16 and Annex III: the facts of a CE marking on machinery. -/
structure MachineryCE where
  /-- Art. 16 and Art. 30 of Regulation (EC) No 765/2008: the general principles; the height in
      tenths of a millimetre. -/
  affixing : CEAffixing := {}
  /-- Annex III: small-scale machinery, for which the 5 mm minimum may be waived. -/
  smallScale : Bool := false
  /-- Annex III: in the immediate vicinity of the manufacturer's name, same technique. -/
  nearManufacturerName : Bool := true
  /-- Art. 16(2): visibly, legibly and indelibly affixed. -/
  visibleLegibleIndelible : Bool := true
  /-- Annex III: followed by the identification number of the notified body. -/
  notifiedBodyNumber : Bool := false
  deriving DecidableEq, Repr

/-- Annex III: the minimum height (tenths of a millimetre) passed to `CEAffixing`: 5 mm, waived
    for small-scale machinery. -/
def ceMinimum (smallScale : Bool) : Option Nat := if smallScale then some 0 else none

/-- Art. 16, Annex III: the CE marking on machinery is lawful, given the procedure applied. -/
def MachineryCE.lawful (c : MachineryCE) (p : Procedure) : Bool :=
  ({ c.affixing with specificMinTenthMm := ceMinimum c.smallScale } : CEAffixing).lawful &&
    c.nearManufacturerName && c.visibleLegibleIndelible &&
    (p != .fullQualityAssurance || c.notifiedBodyNumber)

/-- Annex III: a 4 mm marking is lawful only on small-scale machinery. -/
theorem ce_4mm_small_scale :
    ({ affixing := { heightTenthMm := 40 }, smallScale := true } : MachineryCE).lawful
        .internalChecks = true ∧
      ({ affixing := { heightTenthMm := 40 } } : MachineryCE).lawful .internalChecks = false := by
  decide

/-- Annex III: after full quality assurance the notified body number must follow the CE
    marking; after EC type-examination it need not (counterexample to a general rule). -/
theorem ce_nb_number :
    ({} : MachineryCE).lawful .fullQualityAssurance = false ∧
      ({} : MachineryCE).lawful .typeExamination = true ∧
      ({ notifiedBodyNumber := true } : MachineryCE).lawful .fullQualityAssurance = true := by
  decide

/-- Art. 16(3): a misleading marking makes the affixing unlawful. -/
theorem ce_misleading (p : Procedure) :
    ({ affixing := { misleadingMarking := true } } : MachineryCE).lawful p = false := by
  cases p <;> decide

/-- Art. 17(1), Art. 21d(7): the facts on the marking of a product. -/
structure MarkingFacts where
  /-- Art. 17(1)(a): the product is covered by the Directive. -/
  covered : Bool := true
  /-- Art. 17(1)(b), (c): the product is machinery (Art. 1(1)(a) to (f)). -/
  isMachinery : Bool := true
  /-- The CE marking is affixed. -/
  ceAffixed : Bool := true
  /-- Art. 17(1)(b): the EC declaration of conformity is present. -/
  declaration : Bool := true
  /-- Art. 17(1)(c): a marking prohibited by Art. 16(3) is affixed. -/
  prohibitedMarking : Bool := false
  /-- Art. 21d(1), (7): the machinery is placed under a national crisis authorisation. -/
  crisisAuthorised : Bool := false
  deriving DecidableEq, Repr

/-- Art. 17(1): the marking does not conform. -/
def markingNonConforming (m : MarkingFacts) : Bool :=
  (m.ceAffixed && !m.covered) ||
    (m.isMachinery && ((!m.crisisAuthorised && !m.ceAffixed) || !m.declaration)) ||
    (m.isMachinery && m.prohibitedMarking)

/-- Art. 21d(7): machinery authorised under Art. 21d(1) shall not bear the CE marking. -/
def crisisMarkingBreach (m : MarkingFacts) : Bool := m.crisisAuthorised && m.ceAffixed

/-- Art. 17(1)(b): machinery without the EC declaration of conformity does not conform, even
    if CE marked. -/
theorem missing_declaration : markingNonConforming { declaration := false } = true := by decide

/-- Art. 17(1)(a): a CE marking under the Directive on an excluded product does not conform. -/
theorem ce_on_excluded : markingNonConforming { covered := false, isMachinery := false } = true :=
  by decide

/-- Art. 21d(7): crisis-authorised machinery is in breach if it bears the CE marking and not
    for lacking it; it still needs the EC declaration of conformity (Art. 17(1)(b)). -/
theorem crisis_no_ce :
    markingNonConforming { crisisAuthorised := true, ceAffixed := false } = false ∧
      markingNonConforming { crisisAuthorised := true, ceAffixed := false, declaration := false }
        = true ∧
      crisisMarkingBreach { crisisAuthorised := true } = true := by decide

/-- Art. 17(2), (3): the steps taken by the Member State. -/
inductive MarkingStep where
  /-- Nothing to do. -/
  | none
  /-- Art. 17(2): the manufacturer must make the product conform. -/
  | bringIntoConformity
  /-- Art. 17(3): restriction, prohibition or withdrawal under the Art. 11 procedure. -/
  | restrictUnderArt11
  deriving DecidableEq, Repr

/-- Art. 17(2), (3): the response to a non-conforming marking. -/
def markingStep (nonConforming persists : Bool) : MarkingStep :=
  if !nonConforming then .none else if persists then .restrictUnderArt11 else .bringIntoConformity

/-! ## Safeguard clause (Arts. 9 to 11) -/

/-- Art. 11(1): the facts ascertained by a Member State. -/
structure SafeguardFacts where
  /-- Art. 11(1): the machinery bears the CE marking. -/
  ceMarked : Bool := true
  /-- Art. 11(1): it is accompanied by the EC declaration of conformity. -/
  declaration : Bool := true
  /-- Art. 11(1): used in accordance with its intended purpose or under reasonably foreseeable
      conditions. -/
  intendedOrForeseeableUse : Bool := true
  /-- Art. 11(1): liable to endanger health or safety (or animals, property, environment). -/
  liableToEndanger : Bool := true
  /-- C-694/21 P, paras. 55, 56: other Member States found the machinery compliant. -/
  otherStatesFoundCompliant : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(1): the Member State shall take all appropriate measures (withdrawal, prohibition
    or restriction); C-694/21 P, para. 55: it is obliged to. -/
def mustTakeMeasures (f : SafeguardFacts) : Bool :=
  f.ceMarked && f.declaration && f.intendedOrForeseeableUse && f.liableToEndanger

/-- Art. 11(1), C-694/21 P, paras. 55, 56: the findings of other Member States do not affect the
    obligation. -/
theorem brunswick_other_states_irrelevant (f : SafeguardFacts) (b : Bool) :
    mustTakeMeasures { f with otherStatesFoundCompliant := b } = mustTakeMeasures f := rfl

/-- Art. 11(2): the reasons for the non-conformity notified to the Commission. -/
inductive Ground where
  /-- Art. 11(2)(a): failure to satisfy the essential requirements of Art. 5(1)(a). -/
  | essentialRequirements
  /-- Art. 11(2)(b): incorrect application of harmonised standards. -/
  | incorrectApplication
  /-- Art. 11(2)(c): shortcomings in the harmonised standards themselves. -/
  | standardShortcoming
  deriving DecidableEq, Repr

/-- Art. 11(4): the Art. 10 procedure is initiated where the measure rests on a shortcoming in
    the standards and the Member State maintains its position. -/
def triggersArt10 (g : Ground) (memberStateMaintains : Bool) : Bool :=
  g == .standardShortcoming && memberStateMaintains

/-- Art. 11(4) counterexample: an incorrect application of a standard does not put the standard
    itself in question. -/
theorem incorrect_application_no_art10 (b : Bool) : triggersArt10 .incorrectApplication b = false :=
  by cases b <;> rfl

/-- Art. 11(5): action against whoever affixed the marking on non-conforming CE-marked
    machinery. -/
def actionAgainstAffixer (nonConforming ceMarked : Bool) : Bool := nonConforming && ceMarked

/-- Art. 9(1), second subparagraph: after finding a national measure justified under Art. 11,
    the Commission may require all Member States to act against machinery presenting the same
    risk. -/
def art9MayFollow (commissionFindsJustified : Bool) : Bool := commissionFindsJustified

/-- Art. 10: the decisions open to the Commission on a disputed harmonised standard. -/
inductive StandardDecision where
  | publish | notPublish | publishWithRestriction | maintain | maintainWithRestriction | withdraw
  deriving DecidableEq, Repr

/-- Art. 10: the six options. -/
def StandardDecision.all : List StandardDecision :=
  [.publish, .notPublish, .publishWithRestriction, .maintain, .maintainWithRestriction, .withdraw]

/-- Art. 10: the decision keeps the presumption of Art. 7(2), possibly with restriction. -/
def StandardDecision.keepsPresumption : StandardDecision → Bool
  | .publish | .publishWithRestriction | .maintain | .maintainWithRestriction => true
  | _ => false

/-! ## Notified bodies (Art. 14) -/

/-- Art. 14(6): what a notified body does when requirements are no longer met. -/
inductive CertificateAction where
  /-- Keep the certificate or approval. -/
  | keep
  /-- Suspend, withdraw or restrict it, giving detailed reasons and informing the authority. -/
  | suspendWithdrawOrRestrict
  deriving DecidableEq, Repr

/-- Art. 14(6): unless the manufacturer's corrective measures ensure compliance. -/
def certificateAction (requirementsNotMet correctiveMeasures : Bool) : CertificateAction :=
  if requirementsNotMet && !correctiveMeasures then .suspendWithdrawOrRestrict else .keep

/-- Art. 14(8): the notifying Member State must immediately withdraw the notification. -/
def mustWithdrawNotification (criteriaNotMet seriousFailure : Bool) : Bool :=
  criteriaNotMet || seriousFailure

/-! ## Delegation and emergency procedures (Arts. 21a, 21b, 21d) -/

/-- Art. 21a(2): start of the delegation, 26 July 2019. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 21a(2): end of the k-th five-year period (k = 0 for the first). -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 21a(2): the report is due nine months before the end of the period. -/
def delegationReportDue (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 9)

/-- Art. 21a(2): the first period ended on 26 July 2024, its report was due by
    26 October 2023. -/
theorem first_delegation :
    delegationPeriodEnd 0 = ⟨2024, 7, 26⟩ ∧ delegationReportDue 0 = ⟨2023, 10, 26⟩ := by decide

/-- Art. 21a(6): end of the objection period, three months from notification, extended by two
    months at the initiative of Parliament or Council. -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 5 else 3)

/-- Art. 21b(1) to (3): the three cumulative conditions for the emergency procedures. -/
structure EmergencyContext where
  /-- Art. 21b(1): implementing act under Art. 28 of Regulation (EU) 2024/2747. -/
  implementingAct : Bool := true
  /-- Art. 21b(2): machinery designated as crisis-relevant goods. -/
  designated : Bool := true
  /-- Art. 21b(3): internal market emergency mode activated. -/
  emergencyMode : Bool := true
  deriving DecidableEq, Repr

/-- Art. 21b(1) to (3): the emergency procedures of Arts. 21c to 21f apply. -/
def emergencyApplies (c : EmergencyContext) : Bool :=
  c.implementingAct && c.designated && c.emergencyMode

/-- Art. 21d(4): the territories where a national crisis authorisation is valid. -/
def authorisationValidIn (memberState granting : String) (recognising : List String)
    (unionExtension : Bool) : Bool :=
  unionExtension || memberState == granting || recognising.contains memberState

/-- Art. 21d(6)(c): the end date of an authorisation cannot go beyond the last day of the
    emergency mode. -/
def authorisationEndLawful (endDate lastDayOfMode : Date) : Bool := decide (endDate ≤ lastDayOfMode)

/-- Art. 21b(1) to (3): each condition is necessary. -/
theorem emergency_needs_mode :
    emergencyApplies { emergencyMode := false } = false ∧ emergencyApplies {} = true := by decide

end EuLaw.InternalMarket.MachineryDirective
