import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive (EU) 2021/555: control of the acquisition and possession of weapons (codification)

Source: OJ L 115, 6.4.2021, p. 1, ELI <https://eur-lex.europa.eu/eli/dir/2021/555/oj>, text
retrieved from CELLAR on 11 December 2026. Version used: the original text 32021L0555. CELLAR
records no amending act and no corrigendum, so the original text is the text in force. The
Directive codifies Directive 91/477/EEC as amended by Directives 2008/51/EC and (EU) 2017/853
(Art. 26, Annex III), and entered into force on 26 April 2021 (Art. 27).

Regulation (EU) No 258/2012 (exports, `EuLaw.Security.Firearms`) has no category type of its
own, so the Annex I categories are modelled here from scratch. Pending proposals were not checked
against their text; none is modelled.

## Checked figures and rules

* Art. 1(1)(1) and Annex I, Part III: firearm definition, convertible objects (appearance and
  construction or material), exclusions (special-purpose devices, antiques outside the categories).
* Art. 1(3) and Annex II: the European firearms pass is valid for at most five years (extendable),
  is non-transferable and lists the firearms.
* Art. 2: armed forces, police and public authorities, and transfers under Directive 2009/43/EC,
  are outside the scope.
* Art. 4(1)-(2): marking and registration for firearms and essential components manufactured or
  imported on or after 14 September 2018; content of the marking; small components (serial number
  or code); ammunition packages (manufacturer, batch, calibre, type).
* Art. 4(5): records kept 30 years after destruction; access for 10 years by the authorities
  granting authorisations or by customs, for 30 years by criminal-law authorities; personal data
  deleted afterwards.
* Art. 5: licence, or for category C a specific national permission.
* Art. 6(1): good cause, at least 18 years (except acquisition other than by purchase, and
  possession, for hunting and target shooting with safeguards), no likely danger, a conviction for
  a violent intentional crime being indicative of danger. Art. 6(2): withdrawal when a condition is
  no longer met. Art. 6(3): withdrawal of a category B authorisation for a loading device above 20
  rounds (above 10 for long firearms), unless Art. 9 or Art. 10(5) applies.
* Art. 8: distance sales, identity check before or upon delivery by a dealer, broker or authority.
* Art. 9: category A prohibition and the derogations of paras. 2 to 6 (security and other purposes,
  collectors, dealers and brokers, museums, target shooters for points 6 and 7 with 12 months of
  club practice, the conscription derogation with a 50-year transfer system); Art. 9(7) review at
  intervals of at most five years.
* Art. 10: category B authorisation, prior agreement of the Member State of residence, single
  decision, multiannual licence; Art. 10(4) review at intervals of at most five years; Art. 10(5)
  firearms of points 6 to 8 of category A lawfully held in category B before 13 June 2017;
  Art. 10(6) holders of category B authorisations on 28 July 2008.
* Art. 11: declaration of category C; optional suspension for points 5 to 7 acquired before
  14 September 2018, until 14 March 2021; information on transfers; Art. 11(3) notices.
* Art. 12: handing over to non-residents. Art. 13: ammunition follows the firearm; loading
  devices above 20 or 10 rounds; suspicious transactions.
* Art. 14: convertible alarm and signal weapons are firearms. Art. 15(3), (6), (7): which
  deactivation standards apply.
* Art. 16: transfer particulars, points (e) and (f) not needed between dealers; dealer
  authorisation for at most three years. Art. 17: journey authorisations for at most one year;
  the derogation for hunters and re-enactors (category C) and target shooters (B, C, and A under
  Art. 9(6) or Art. 10(5)) with a pass and proof of the reason; exceptions.
* Art. 24: reports by 14 September 2020 and every five years. Art. 27: entry into force on the
  twentieth day after publication (6 April 2021), i.e. 26 April 2021.
* Annex I, Parts II and IV: the categories A, B and C point by point.

## Assumptions

* Classification uses millimetres. "Short" is a barrel of at most 300 mm or an overall length of
  at most 600 mm (Annex I, Part IV(a)); the overall length is that of the firearm as configured
  for use, and the reduced length of point A8 is a separate input.
* Points A7 and B4: the loading device is the one that is part of the firearm or inserted into
  it; the number of rounds fired without reloading is that device plus the chamber. The category
  therefore depends on the configuration, as the text says ("is inserted into it").
* Point B6 refers to semi-automatic long firearms "listed under point 7(b) of category A" that
  hold at most three rounds, which no firearm of point 7(b) can do. It is read as referring to
  the type of firearm of point 7(b) (centre-fire semi-automatic long firearms), without its
  capacity condition. Rimfire long firearms of at most three rounds fall under point C3.
* Where a firearm meets points of several categories, the strictest category applies (category A
  is prohibited under Art. 9(1) as soon as it is "classified in category A"). Points A9, B8 and C5
  (conversion to blanks or into a salute weapon) keep the category of the original firearm;
  point C6 places every deactivated firearm of categories A to C in category C.
* A single-shot long smooth-bore firearm placed on the market before 14 September 2018 fits no
  point. Art. 10(6) still refers to a category D, which Annex I does not list; the model treats
  such firearms as uncategorised firearms, subject to the licence of Art. 5.
* Art. 9(6): a firearm qualifies only if every category A point it meets is point 6 or 7;
  Art. 10(5): if every such point is point 6, 7 or 8.
* Art. 6(1)(b): the conviction is indicative, not conclusive; the authority may rebut the
  indication (`convictionIndicationRebutted`). The assessment of danger itself is an input.
* Art. 11(1): "until 14 March 2021" is read as: the declaration is required from 14 March 2021.
* Art. 4(5), 1(3), 9(7), 10(4), 16(3), 17(1): periods in years are counted with
  Regulation 1182/71 (`Period.lastDay`, years as twelve months) without the working-day extension
  of Art. 3(4) of that Regulation, since they are retention, access and validity periods, not time
  limits for acting.
* Qualitative duties (storage under Art. 7, the security examination of Art. 16(2), the "strict
  conditions" of Art. 9) are Boolean inputs.
-/

namespace EuLaw.Security.FirearmsDirective

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 4, 10, 11, 15, 24, 27) -/

/-- Art. 27: the Directive was published in OJ L 115 of 6 April 2021. -/
def published : Date := ⟨2021, 4, 6⟩

/-- Art. 27: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 27: the Directive entered into force on 26 April 2021. -/
theorem inForce_eq : inForce = ⟨2021, 4, 26⟩ := by decide

/-- Art. 4(1), Art. 11(1), Art. 14(3) and Annex I, point C7: 14 September 2018. -/
def markingStart : Date := ⟨2018, 9, 14⟩

/-- Art. 10(5): firearms lawfully acquired and registered in category B before 13 June 2017. -/
def grandfatherCutoff : Date := ⟨2017, 6, 13⟩

/-- Art. 11(1), second subparagraph: the optional suspension of the declaration ends on
    14 March 2021. -/
def declarationSuspensionEnd : Date := ⟨2021, 3, 14⟩

/-- Art. 10(6): category B authorisations in force on 28 July 2008. -/
def oldAuthorisationDate : Date := ⟨2008, 7, 28⟩

/-- Art. 15(4), (6) and (7): national deactivation standards applied before 8 April 2016. -/
def nationalDeactivationCutoff : Date := ⟨2016, 4, 8⟩

/-- Art. 24: the first report was due by 14 September 2020. -/
def firstReport : Date := ⟨2020, 9, 14⟩

/-- Art. 24: the `k`-th report after the first is due five years later each time. -/
def reportDue (k : Nat) : Date := firstReport.addMonths (60 * k)

/-! ## Periods in years (Arts. 1(3), 4(5), 9(7), 10(4), 16(3), 17(1)) -/

/-- Helper for Arts. 1(3), 4(5), 9(7), 10(4), 16(3) and 17(1): `stop` lies within `n` years of
    `start`, counted with Regulation 1182/71. -/
def withinYears (start stop : Date) (n : Nat) : Bool :=
  decide (stop.toDays ≤ (Period.years n).lastDay start)

/-- Helper for Art. 4(5): a longer period of whole months ends no earlier. -/
theorem addMonths_toDays_mono {d : Date} (hd : d.Valid) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).toDays ≤ (d.addMonths b).toDays := by
  rcases Nat.eq_or_lt_of_le h with rfl | hlt
  · exact Nat.le_refl _
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd a) (Date.addMonths_valid hd b)
  have h1 := Nat.min_le_right d.day
    (daysInMonth ((d.year * 12 + (d.month - 1) + a) / 12) ((d.year * 12 + (d.month - 1) + a) % 12 + 1))
  have h2 := daysInMonth_le ((d.year * 12 + (d.month - 1) + a) / 12)
    ((d.year * 12 + (d.month - 1) + a) % 12 + 1)
  simp only [Date.addMonths, Date.key]
  omega

/-- Helper for Arts. 1(3) and 4(5): a validity or access window of more years contains one of
    fewer years. -/
theorem withinYears_mono {start stop : Date} (hs : start.Valid) {m n : Nat} (h : m ≤ n)
    (hw : withinYears start stop m = true) : withinYears start stop n = true := by
  unfold withinYears at hw ⊢
  rw [decide_eq_true_eq] at hw ⊢
  have hw' : stop.toDays ≤ (start.addMonths (12 * m)).toDays := hw
  have h12 : 12 * m ≤ 12 * n := by omega
  have := addMonths_toDays_mono hs h12
  show stop.toDays ≤ (start.addMonths (12 * n)).toDays
  omega

/-! ## Definitions (Art. 1, Art. 14, Annex I, Part III) -/

/-- Art. 1(1)(1) and Annex I, Part III: facts deciding whether an object is a firearm. -/
structure ObjectFacts where
  /-- Art. 1(1)(1): a portable barrelled weapon. -/
  portableBarrelled : Bool
  /-- Art. 1(1)(1): expels, or is designed to expel, a shot, bullet or projectile by the action
      of a combustible propellant. -/
  expels : Bool
  /-- Art. 1(1)(1)(a): it has the appearance of a firearm. -/
  appearance : Bool
  /-- Art. 1(1)(1)(b): owing to its construction or material it can be so converted. -/
  convertible : Bool
  /-- Annex I, Part III(a): designed for alarm, signalling, life-saving, animal slaughter, harpoon
      fishing or industrial or technical purposes, and usable only for that purpose. -/
  specialPurposeOnly : Bool := false
  /-- Annex I, Part III(b): an antique weapon not included in the categories, subject to national
      law. -/
  antiqueOutsideCategories : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(1)(1), second subparagraph: an object capable of being converted. -/
def ObjectFacts.convertibleObject (o : ObjectFacts) : Bool := o.appearance && o.convertible

/-- Art. 1(1)(1): the object is a firearm, unless excluded under Annex I, Part III. -/
def ObjectFacts.isFirearm (o : ObjectFacts) : Bool :=
  o.portableBarrelled && (o.expels || o.convertibleObject) && !o.specialPurposeOnly &&
    !o.antiqueOutsideCategories

/-- Art. 14(2) and Art. 1(1)(4): a device with a cartridge holder designed to fire only blanks,
    irritants, other active substances or pyrotechnic signalling rounds is a firearm when it can be
    converted to expel a projectile; otherwise it is an alarm and signal weapon. -/
def alarmDeviceIsFirearm (cartridgeHolder blanksOnly convertible : Bool) : Bool :=
  cartridgeHolder && blanksOnly && convertible

/-- Art. 2(2): who acquires or possesses the weapon. -/
inductive Holder where
  /-- Armed forces, police or public authorities acting under national law. -/
  | stateForces
  /-- Anyone else (private persons, dealers, brokers, collectors, museums). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(2): the Directive does not apply to State forces nor to transfers regulated by
    Directive 2009/43/EC. -/
def inScope (h : Holder) (defenceTransfer : Bool) : Bool :=
  h == .other && !defenceTransfer

/-! ## Annex I: categories -/

/-- Annex I, Part IV(c)-(f): firing mechanism. -/
inductive Action where
  /-- Part IV(c): more than one round per pull of the trigger. -/
  | automatic
  /-- Part IV(d): reloads automatically, one round per pull. -/
  | semiAutomatic
  /-- Part IV(e): reloaded from a magazine or cylinder by a manual action. -/
  | repeating
  /-- Part IV(f): no magazine, loaded by hand before each shot. -/
  | singleShot
  deriving DecidableEq, Repr

/-- Annex I, Part II (points A7, B2 to B4, C4): percussion. -/
inductive Ignition where
  | centreFire
  | rimfire
  deriving DecidableEq, Repr

/-- Annex I, Part II: characteristics used by the classification. -/
structure Firearm where
  /-- Part IV(c)-(f). -/
  action : Action
  /-- Points A7, B2, B3, B4, C4. -/
  ignition : Ignition
  /-- Part IV(a): barrel length in millimetres. -/
  barrelMm : Nat
  /-- Part IV(a), points B3 and C4: overall length in millimetres. -/
  overallMm : Nat
  /-- Points B7 and C7: smooth-bore barrel (otherwise rifled). -/
  smoothBore : Bool := false
  /-- Point A3: disguised as another object. -/
  disguised : Bool := false
  /-- Point A6: automatic firearm converted into a semi-automatic one. -/
  convertedFromAutomatic : Bool := false
  /-- Points A7 and B4: capacity of the loading device that is part of the firearm or inserted
      into it (0 if none). -/
  loadingDevice : Nat := 0
  /-- Points A7 and B4: rounds held in the chamber. -/
  chamber : Nat := 1
  /-- Point B6: the loading device is detachable. -/
  detachableDevice : Bool := false
  /-- Point B6: it is not certain that the firearm cannot be converted with ordinary tools to hold
      more than three rounds. -/
  possiblyConvertibleAboveThree : Bool := false
  /-- Point A8: originally intended to be fired from the shoulder. -/
  shoulderFired : Bool := false
  /-- Point A8: length in millimetres to which it can be reduced without losing functionality by a
      folding or telescoping stock or a stock removable without tools, if any. -/
  reducedMm : Option Nat := none
  /-- Point B9: semi-automatic firearm for civilian use resembling an automatic weapon. -/
  resemblesAutomatic : Bool := false
  /-- Points A9, B8 and C5: converted to fire blanks, irritants, other active substances or
      pyrotechnic rounds, or into a salute or acoustic weapon. -/
  convertedToBlanks : Bool := false
  /-- Point C6 and Art. 15: deactivated in accordance with Implementing Regulation 2015/2403. -/
  deactivated : Bool := false
  /-- Point C7: date of placing on the market. -/
  placedOnMarket : Date
  deriving DecidableEq, Repr

namespace Firearm

/-- Annex I, Part IV(a): short firearm, barrel at most 30 cm or overall length at most 60 cm. -/
def isShort (f : Firearm) : Bool := decide (f.barrelMm ≤ 300) || decide (f.overallMm ≤ 600)

/-- Annex I, Part IV(b): long firearm, any firearm other than a short firearm. -/
def isLong (f : Firearm) : Bool := !f.isShort

/-- Annex I, Part IV(d): semi-automatic. -/
def isSemi (f : Firearm) : Bool := f.action == .semiAutomatic

/-- Points A7 and B4: rounds that can be fired without reloading (device plus chamber). -/
def capacity (f : Firearm) : Nat := f.loadingDevice + f.chamber

/-- Points A7 and B4: centre-fire percussion. -/
def centre (f : Firearm) : Bool := f.ignition == .centreFire

end Firearm

open Firearm

/-- Annex I, point A2: automatic firearms. -/
def isA2 (f : Firearm) : Bool := f.action == .automatic

/-- Annex I, point A3: firearms disguised as other objects. -/
def isA3 (f : Firearm) : Bool := f.disguised

/-- Annex I, point A6: automatic firearms converted into semi-automatic firearms. -/
def isA6 (f : Firearm) : Bool := f.isSemi && f.convertedFromAutomatic

/-- Annex I, point A7(a): centre-fire semi-automatic short firearms firing more than 21 rounds
    without reloading with a loading device of more than 20 rounds part of it or inserted. -/
def isA7a (f : Firearm) : Bool :=
  f.centre && f.isSemi && f.isShort && decide (20 < f.loadingDevice) && decide (21 < f.capacity)

/-- Annex I, point A7(b): centre-fire semi-automatic long firearms firing more than 11 rounds
    without reloading with a loading device of more than 10 rounds part of it or inserted. -/
def isA7b (f : Firearm) : Bool :=
  f.centre && f.isSemi && f.isLong && decide (10 < f.loadingDevice) && decide (11 < f.capacity)

/-- Annex I, point A8: semi-automatic long firearms intended to be fired from the shoulder that
    can be reduced to less than 60 cm without losing functionality. -/
def isA8 (f : Firearm) : Bool :=
  f.isSemi && f.isLong && f.shoulderFired &&
    (match f.reducedMm with | some l => decide (l < 600) | none => false)

/-- Annex I, Part II, category A: some firearm point of category A applies. -/
def anyA (f : Firearm) : Bool := isA2 f || isA3 f || isA6 f || isA7a f || isA7b f || isA8 f

/-- Annex I, point B1: repeating short firearms. -/
def isB1 (f : Firearm) : Bool := f.action == .repeating && f.isShort

/-- Annex I, point B2: single-shot short firearms with centre-fire percussion. -/
def isB2 (f : Firearm) : Bool := f.action == .singleShot && f.isShort && f.centre

/-- Annex I, point B3: single-shot short rimfire firearms shorter than 28 cm overall. -/
def isB3 (f : Firearm) : Bool :=
  f.action == .singleShot && f.isShort && !f.centre && decide (f.overallMm < 280)

/-- Annex I, point B4: semi-automatic long firearms holding more than three rounds (rimfire) or
    more than three but fewer than twelve (centre-fire). -/
def isB4 (f : Firearm) : Bool :=
  f.isSemi && f.isLong &&
    ((!f.centre && decide (3 < f.capacity)) ||
      (f.centre && decide (3 < f.capacity) && decide (f.capacity < 12)))

/-- Annex I, point B5: semi-automatic short firearms other than those of point A7(a). -/
def isB5 (f : Firearm) : Bool := f.isSemi && f.isShort && !isA7a f

/-- Annex I, point B6 (read as in the Assumptions): centre-fire semi-automatic long firearms of at
    most three rounds with a detachable loading device or possibly convertible above three. -/
def isB6 (f : Firearm) : Bool :=
  f.isSemi && f.isLong && f.centre && decide (f.capacity ≤ 3) &&
    (f.detachableDevice || f.possiblyConvertibleAboveThree)

/-- Annex I, point B7: repeating and semi-automatic long smooth-bore firearms with a barrel of at
    most 60 cm. -/
def isB7 (f : Firearm) : Bool :=
  (f.action == .repeating || f.isSemi) && f.isLong && f.smoothBore && decide (f.barrelMm ≤ 600)

/-- Annex I, point B9: semi-automatic civilian firearms resembling automatic weapons, other than
    points A6 to A8. -/
def isB9 (f : Firearm) : Bool :=
  f.isSemi && f.resemblesAutomatic && !(isA6 f || isA7a f || isA7b f || isA8 f)

/-- Annex I, Part II, category B: some firearm point of category B applies. -/
def anyB (f : Firearm) : Bool :=
  isB1 f || isB2 f || isB3 f || isB4 f || isB5 f || isB6 f || isB7 f || isB9 f

/-- Annex I, point C1: repeating long firearms other than point B7. -/
def isC1 (f : Firearm) : Bool := f.action == .repeating && f.isLong && !isB7 f

/-- Annex I, point C2: long firearms with single-shot rifled barrels. -/
def isC2 (f : Firearm) : Bool := f.action == .singleShot && f.isLong && !f.smoothBore

/-- Annex I, point C3: semi-automatic long firearms not in category A or B. -/
def isC3 (f : Firearm) : Bool := f.isSemi && f.isLong && !anyA f && !anyB f

/-- Annex I, point C4: single-shot short rimfire firearms at least 28 cm overall. -/
def isC4 (f : Firearm) : Bool :=
  f.action == .singleShot && f.isShort && !f.centre && decide (280 ≤ f.overallMm)

/-- Annex I, point C7: single-shot long smooth-bore firearms placed on the market on or after
    14 September 2018. -/
def isC7 (f : Firearm) : Bool :=
  f.action == .singleShot && f.isLong && f.smoothBore && decide (markingStart ≤ f.placedOnMarket)

/-- Annex I, Part II, category C: some firearm point of category C applies. -/
def anyC (f : Firearm) : Bool := isC1 f || isC2 f || isC3 f || isC4 f || isC7 f

/-- Annex I, Part II: the three categories. -/
inductive Category where
  /-- Category A: prohibited firearms (Art. 9). -/
  | A
  /-- Category B: firearms subject to authorisation (Art. 10). -/
  | B
  /-- Category C: firearms and weapons subject to declaration (Art. 11). -/
  | C
  deriving DecidableEq, Repr

/-- Annex I, Part II: strictness of a category (A strictest). -/
def Category.rank : Category → Nat
  | .A => 3
  | .B => 2
  | .C => 1

/-- Annex I, Part II: the points of the three categories. -/
inductive Point where
  | A1 | A2 | A3 | A4 | A5 | A6 | A7a | A7b | A8 | A9
  | B1 | B2 | B3 | B4 | B5 | B6 | B7 | B8 | B9
  | C1 | C2 | C3 | C4 | C5 | C6 | C7
  deriving DecidableEq, Repr

/-- Annex I, Part II: the category a point belongs to. -/
def Point.category : Point → Category
  | .A1 | .A2 | .A3 | .A4 | .A5 | .A6 | .A7a | .A7b | .A8 | .A9 => .A
  | .B1 | .B2 | .B3 | .B4 | .B5 | .B6 | .B7 | .B8 | .B9 => .B
  | _ => .C

/-- Annex I, Part II: category of the firearm before deactivation, the strictest applicable. -/
def baseCategory (f : Firearm) : Option Category :=
  if anyA f then some .A else if anyB f then some .B else if anyC f then some .C else none

/-- Annex I, Part II, point C6: a deactivated firearm of category A, B or C is in category C;
    otherwise the strictest category whose points apply. -/
def category (f : Firearm) : Option Category :=
  if f.deactivated then (baseCategory f).map (fun _ => .C) else baseCategory f

/-- Helper for Annex I, Part II: keep the points whose condition holds. -/
def keep (l : List (Point × Bool)) : List Point := l.filterMap (fun x => if x.2 then some x.1 else none)

/-- Annex I, Part II: points met by the firearm in its category (A9, B8 and C5 added for a
    converted firearm, C6 alone for a deactivated one). -/
def points (f : Firearm) : List Point :=
  if f.deactivated then (if (baseCategory f).isSome then [.C6] else [])
  else match baseCategory f with
    | some .A => keep [(.A2, isA2 f), (.A3, isA3 f), (.A6, isA6 f), (.A7a, isA7a f),
        (.A7b, isA7b f), (.A8, isA8 f), (.A9, f.convertedToBlanks)]
    | some .B => keep [(.B1, isB1 f), (.B2, isB2 f), (.B3, isB3 f), (.B4, isB4 f), (.B5, isB5 f),
        (.B6, isB6 f), (.B7, isB7 f), (.B8, f.convertedToBlanks), (.B9, isB9 f)]
    | some .C => keep [(.C1, isC1 f), (.C2, isC2 f), (.C3, isC3 f), (.C4, isC4 f),
        (.C5, f.convertedToBlanks), (.C7, isC7 f)]
    | none => []

/-- Annex I, points A9, B8 and C5: conversion to blanks or into a salute or acoustic weapon does
    not change the category. -/
theorem category_conversion_invariant (f : Firearm) :
    category { f with convertedToBlanks := true } = category { f with convertedToBlanks := false } :=
  rfl

/-- Annex I, point C6: a deactivated firearm that had a category is in category C. -/
theorem deactivated_category (f : Firearm) (h : f.deactivated = true)
    (hc : (baseCategory f).isSome = true) : category f = some .C := by
  unfold category
  simp only [h, ↓reduceIte]
  cases hb : baseCategory f with
  | none => rw [hb] at hc; cases hc
  | some c => rfl

/-- Annex I, Part II: every semi-automatic short firearm is in category A (point 7(a)) or B
    (point 5). -/
theorem semiShort_A_or_B (f : Firearm) (hs : f.isSemi = true) (hsh : f.isShort = true) :
    (anyA f || anyB f) = true := by
  cases h : isA7a f
  · simp [anyB, isB5, hs, hsh, h]
  · simp [anyA, h]

/-- Annex I, point A7(a): with one round in the chamber, a centre-fire semi-automatic short
    firearm is in point 7(a) exactly when its loading device holds more than 20 rounds. -/
theorem isA7a_iff (f : Firearm) (hc : f.centre = true) (hs : f.isSemi = true)
    (hsh : f.isShort = true) (h1 : f.chamber = 1) : isA7a f = decide (20 < f.loadingDevice) := by
  simp only [isA7a, hc, hs, hsh, Firearm.capacity, h1, Bool.true_and]
  by_cases h : 20 < f.loadingDevice
  · have h' : 21 < f.loadingDevice + 1 := by omega
    simp [h, h']
  · simp [h]

/-- Annex I, point A7(b): with one round in the chamber, a centre-fire semi-automatic long
    firearm is in point 7(b) exactly when its loading device holds more than 10 rounds. -/
theorem isA7b_iff (f : Firearm) (hc : f.centre = true) (hs : f.isSemi = true)
    (hl : f.isLong = true) (h1 : f.chamber = 1) : isA7b f = decide (10 < f.loadingDevice) := by
  simp only [isA7b, hc, hs, hl, Firearm.capacity, h1, Bool.true_and]
  by_cases h : 10 < f.loadingDevice
  · have h' : 11 < f.loadingDevice + 1 := by omega
    simp [h, h']
  · simp [h]

/-- Annex I, point A7: rimfire firearms are never in point 7. -/
theorem rimfire_not_A7 (f : Firearm) (h : f.ignition = .rimfire) :
    isA7a f = false ∧ isA7b f = false := by
  simp [isA7a, isA7b, Firearm.centre, h]

/-- Annex I, Part II, point C7 (counterexample): not every firearm has a category; a single-shot
    long smooth-bore firearm placed on the market before 14 September 2018 fits no point. -/
theorem uncategorised_exists :
    ∃ f : Firearm, category f = none ∧ category { f with placedOnMarket := markingStart } = some .C :=
  ⟨{ action := .singleShot, ignition := .centreFire, barrelMm := 710, overallMm := 1180,
     smoothBore := true, placedOnMarket := ⟨2005, 1, 1⟩ }, by decide, by decide⟩

/-! ## Ammunition (Annex I, points A4 and A5; Art. 13) -/

/-- Annex I, points A4 and A5, and Part IV(g)-(i): characteristics of ammunition. -/
structure Ammunition where
  /-- Part IV(g)-(i): ammunition for military use. -/
  military : Bool := false
  /-- Part IV(g): jacketed projectile with a penetrating hard core. -/
  penetrating : Bool := false
  /-- Part IV(h): projectile with a charge exploding on impact. -/
  explosive : Bool := false
  /-- Part IV(i): projectile bursting into flame on contact with air or on impact. -/
  incendiary : Bool := false
  /-- Point A5: pistol or revolver ammunition with expanding projectiles. -/
  pistolExpanding : Bool := false
  /-- Point A5: for hunting or target-shooting weapons, for persons entitled to use them. -/
  huntingOrTargetEntitled : Bool := false
  deriving DecidableEq, Repr

/-- Annex I, points A4 and A5: ammunition in category A. -/
def Ammunition.categoryA (a : Ammunition) : Bool :=
  (a.military && (a.penetrating || a.explosive || a.incendiary)) ||
    (a.pistolExpanding && !a.huntingOrTargetEntitled)

/-- Art. 13(1): other ammunition follows the arrangements of the firearm it is intended for. -/
def ammunitionCategory (a : Ammunition) (intendedFor : Option Category) : Option Category :=
  if a.categoryA then some .A else intendedFor

/-- Annex I, Part II: weapons classified, with point A1 (explosive military missiles and
    launchers). -/
inductive Item where
  /-- Point A1. -/
  | missileOrLauncher
  | firearm (f : Firearm)
  | ammunition (a : Ammunition) (intendedFor : Option Category)

/-- Annex I, Part II and Art. 13(1): category of an item. -/
def Item.category : Item → Option Category
  | .missileOrLauncher => some .A
  | .firearm f => FirearmsDirective.category f
  | .ammunition a i => ammunitionCategory a i

/-! ## Persons (Arts. 5 and 6) -/

/-- Art. 6(1)(a): the kind of act. -/
inductive Mode where
  | purchase
  /-- Acquisition other than through purchase. -/
  | otherAcquisition
  | possession
  deriving DecidableEq, Repr

/-- Art. 6(1)(a): the purpose. -/
inductive Purpose where
  | hunting
  | targetShooting
  | other
  deriving DecidableEq, Repr

/-- Art. 6(1): facts about the applicant. -/
structure Person where
  /-- Art. 6(1)(a): age in completed years. -/
  age : Nat
  /-- Art. 6(1): good cause. -/
  goodCause : Bool
  /-- Art. 6(1)(b): the authority assesses the person as likely to be a danger. -/
  assessedDanger : Bool := false
  /-- Art. 6(1)(b): convicted of a violent intentional crime. -/
  violentConviction : Bool := false
  /-- Art. 6(1)(b): the authority rebuts the indication of danger from the conviction. -/
  convictionIndicationRebutted : Bool := false
  /-- Art. 6(1)(a): parental permission, parental or licensed-adult guidance, or a licensed or
      approved training centre. -/
  minorSafeguard : Bool := false
  /-- Art. 6(1)(a) and Art. 7: a parent or licensed adult assumes responsibility for storage. -/
  storageResponsibility : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(1)(b): likely danger; a violent intentional crime is indicative of danger. -/
def Person.likelyDanger (p : Person) : Bool :=
  p.assessedDanger || (p.violentConviction && !p.convictionIndicationRebutted)

/-- Art. 6(1)(a): at least 18, or a minor acquiring otherwise than by purchase, or possessing, for
    hunting or target shooting with the safeguards. -/
def Person.ageOk (p : Person) (m : Mode) (u : Purpose) : Bool :=
  decide (18 ≤ p.age) ||
    (m != .purchase && (u == .hunting || u == .targetShooting) && p.minorSafeguard &&
      p.storageResponsibility)

/-- Art. 6(1): the minimum conditions on the person. -/
def Person.eligible (p : Person) (m : Mode) (u : Purpose) : Bool :=
  p.goodCause && p.ageOk m u && !p.likelyDanger

/-- Art. 6(1)(a): a minor may never purchase a firearm. -/
theorem minor_cannot_purchase (p : Person) (u : Purpose) (h : p.age < 18) :
    p.eligible .purchase u = false := by
  have h' : ¬ 18 ≤ p.age := by omega
  simp [Person.eligible, Person.ageOk, h']

/-- Art. 6(1)(a): a minor may not acquire or possess for a purpose other than hunting or target
    shooting. -/
theorem minor_other_purpose (p : Person) (m : Mode) (h : p.age < 18) :
    p.eligible m .other = false := by
  have h' : ¬ 18 ≤ p.age := by omega
  simp [Person.eligible, Person.ageOk, h']

/-- Art. 6(1)(b): an unrebutted conviction for a violent intentional crime excludes. -/
theorem conviction_excludes (p : Person) (m : Mode) (u : Purpose) (h : p.violentConviction = true)
    (hr : p.convictionIndicationRebutted = false) : p.eligible m u = false := by
  simp [Person.eligible, Person.likelyDanger, h, hr]

/-- Art. 6(2): an authorisation is withdrawn when any condition is no longer met. -/
def mustWithdraw (conditionsStillMet : Bool) : Bool := !conditionsStillMet

/-! ## Category A derogations (Art. 9) and Art. 10(5) -/

/-- Art. 9(2)-(6): the derogations from the category A prohibition. -/
inductive ADerogation where
  /-- Art. 9(2): critical infrastructure, commercial shipping, high-value convoys, sensitive
      premises, national defence, educational, cultural, research and historical purposes. -/
  | security
  /-- Art. 9(3): collectors. -/
  | collector
  /-- Art. 9(4): dealers or brokers in their professional capacity. -/
  | dealerBroker
  /-- Art. 9(5): museums. -/
  | museum
  /-- Art. 9(6), first subparagraph: target shooters. -/
  | targetShooter
  /-- Art. 9(6), second subparagraph: former conscripts keeping one firearm. -/
  | conscript
  deriving DecidableEq, Repr

/-- Art. 9(6)(a)-(c): the file of a target shooter. -/
structure ShooterFile where
  /-- (a): satisfactory assessment under Art. 6(2). -/
  monitoringOk : Bool
  /-- (b): actively practising for or participating in recognised competitions. -/
  activeCompetitor : Bool
  /-- (c)(i): member of a shooting club. -/
  clubMember : Bool
  /-- (c)(i): months of regular practice in the club. -/
  monthsPractising : Nat
  /-- (c)(ii): the firearm fulfils the specifications of a recognised discipline. -/
  disciplineSpec : Bool
  deriving DecidableEq, Repr

/-- Art. 9(6)(a)-(c): the conditions, with at least 12 months of club practice. -/
def ShooterFile.ok (s : ShooterFile) : Bool :=
  s.monitoringOk && s.activeCompetitor && s.clubMember && decide (12 ≤ s.monthsPractising) &&
    s.disciplineSpec

/-- Art. 9(6) and Art. 10(5): every category A point met is among `allowed`. -/
def onlyPoints (f : Firearm) (allowed : List Point) : Bool :=
  (!isA2 f || allowed.contains .A2) && (!isA3 f || allowed.contains .A3) &&
  (!isA6 f || allowed.contains .A6) && (!isA7a f || allowed.contains .A7a) &&
  (!isA7b f || allowed.contains .A7b) && (!isA8 f || allowed.contains .A8)

/-- Art. 9(6), first subparagraph: semi-automatic firearms of point 6 or 7 of category A. -/
def targetShooterFirearm (f : Firearm) : Bool :=
  f.isSemi && anyA f && onlyPoints f [.A6, .A7a, .A7b]

/-- Art. 9(6), second subparagraph: the Member State has general conscription and a transfer
    system for at least the last 50 years. -/
def conscriptionStateEligible (generalConscription : Bool) (transferSystemYears : Nat) : Bool :=
  generalConscription && decide (50 ≤ transferSystemYears)

/-- Art. 9(2)-(6): facts for a category A derogation. -/
structure ARequest where
  derogation : ADerogation
  firearm : Firearm
  /-- Art. 9(2): individual case, exceptional, duly reasoned, not contrary to public security or
      public order. -/
  exceptionalReasoned : Bool := false
  /-- Art. 9(3)-(5): strict security conditions (for collectors, demonstrated measures and
      proportionate storage). -/
  strictSecurity : Bool := false
  /-- Art. 9(6): the shooter's file. -/
  shooter : Option ShooterFile := none
  /-- Art. 9(6), second subparagraph: general conscription in the Member State. -/
  generalConscription : Bool := false
  /-- Art. 9(6), second subparagraph: years the transfer system has been in place. -/
  transferSystemYears : Nat := 0
  /-- Art. 9(6), second subparagraph: the firearm was used during the mandatory military period. -/
  usedInService : Bool := false

/-- Art. 9(2)-(6): the Directive permits the Member State to grant the authorisation. -/
def ARequest.grantable (r : ARequest) : Bool :=
  match r.derogation with
  | .security => r.exceptionalReasoned
  | .collector => r.exceptionalReasoned && r.strictSecurity
  | .dealerBroker | .museum => r.strictSecurity
  | .targetShooter =>
      targetShooterFirearm r.firearm && (match r.shooter with | some s => s.ok | none => false)
  | .conscript =>
      isA6 r.firearm && onlyPoints r.firearm [.A6, .A7a, .A7b] && r.usedInService &&
        conscriptionStateEligible r.generalConscription r.transferSystemYears &&
        (match r.shooter with | some s => s.ok | none => false)

/-- Art. 9(6): a target shooter cannot be authorised for a firearm of point 8 only. -/
theorem targetShooter_not_A8 (r : ARequest) (hd : r.derogation = .targetShooter)
    (h8 : isA8 r.firearm = true) : r.grantable = false := by
  simp [ARequest.grantable, hd, targetShooterFirearm, onlyPoints, h8]

/-- Art. 10(5): a firearm of point 6, 7 or 8 of category A lawfully acquired and registered in
    category B before 13 June 2017 may have its authorisation confirmed, renewed or prolonged. -/
def art10_5Eligible (f : Firearm) (wasCategoryB : Bool) (acquired : Date) : Bool :=
  f.isSemi && anyA f && onlyPoints f [.A6, .A7a, .A7b, .A8] && wasCategoryB &&
    decide (acquired < grandfatherCutoff)

/-! ## Acquisition and possession (Arts. 5, 6(3), 9 to 11, 13) -/

/-- Arts. 5, 9, 10 and 11: the documents held by the person. -/
structure Documents where
  /-- Art. 5: a licence. -/
  licence : Bool := false
  /-- Art. 5: specific permission under national law (category C). -/
  nationalPermission : Bool := false
  /-- Art. 9: a category A authorisation granted under a derogation. -/
  art9 : Option ADerogation := none
  /-- Art. 10(5): an authorisation confirmed, renewed or prolonged. -/
  art10_5 : Bool := false
  /-- Art. 10(1)-(3): a category B authorisation. -/
  authorisationB : Bool := false
  /-- Art. 11(1): the firearm is declared. -/
  declared : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(1) and 10(5): a category A authorisation is held. -/
def Documents.hasA (d : Documents) : Bool := d.art9.isSome || d.art10_5

/-- Art. 11(1), second subparagraph: the declaration of points 5, 6 and 7 of category C acquired
    before 14 September 2018 may be suspended until 14 March 2021. -/
def declarationSuspended (msSuspends : Bool) (pts : List Point) (acquired asOf : Date) : Bool :=
  msSuspends && (pts.contains .C5 || pts.contains .C6 || pts.contains .C7) &&
    decide (acquired < markingStart) && decide (asOf < declarationSuspensionEnd)

/-- Arts. 5, 9(1), 10(2) and 11(1): the documents meet the minimum for possession of a firearm of
    category `c` (`none`: an uncategorised firearm, which needs a licence under Art. 5). -/
def possessionDocumentsOk (c : Option Category) (d : Documents) (declarationNotDue : Bool) : Bool :=
  match c with
  | some .A => d.hasA
  | some .B => d.authorisationB
  | some .C => (d.licence || d.nationalPermission) && (d.declared || declarationNotDue)
  | none => d.licence

/-- Arts. 5 and 6: possession meets the minimum conditions of the Directive. -/
def possessionLawful (p : Person) (u : Purpose) (c : Option Category) (d : Documents)
    (declarationNotDue : Bool) : Bool :=
  p.eligible .possession u && possessionDocumentsOk c d declarationNotDue

/-- Art. 9(1): without a derogation, possession of a category A firearm is never lawful. -/
theorem categoryA_prohibited (p : Person) (u : Purpose) (d : Documents) (b : Bool)
    (h1 : d.art9 = none) (h2 : d.art10_5 = false) :
    possessionLawful p u (some .A) d b = false := by
  simp [possessionLawful, possessionDocumentsOk, Documents.hasA, h1, h2]

/-- Art. 10(1)-(2): no category B firearm without a category B authorisation. -/
theorem categoryB_needs_authorisation (p : Person) (u : Purpose) (d : Documents) (b : Bool)
    (h : d.authorisationB = false) : possessionLawful p u (some .B) d b = false := by
  simp [possessionLawful, possessionDocumentsOk, h]

/-- Art. 10(1): a non-resident may be authorised to acquire a category B firearm only with the
    prior agreement of the Member State of residence. -/
def bAcquisitionAuthorisable (resident priorAgreement : Bool) : Bool := resident || priorAgreement

/-- Art. 6(3), Art. 13(1): a loading device holding more than 20 rounds, or more than 10 for long
    firearms. -/
def restrictedDevice (capacity : Nat) (forLong : Bool) : Bool :=
  decide (20 < capacity) || (forLong && decide (10 < capacity))

/-- Art. 13(1), second subparagraph: acquisition of a loading device for centre-fire
    semi-automatic firearms is permitted only with an Art. 9 or Art. 10(5) authorisation if it is
    restricted. -/
def mayAcquireDevice (capacity : Nat) (forLong : Bool) (d : Documents) : Bool :=
  !restrictedDevice capacity forLong || d.hasA

/-- Art. 6(3): a category B authorisation is withdrawn when the holder possesses a restricted
    loading device fitting centre-fire semi-automatic or repeating firearms, unless Art. 9 or
    Art. 10(5) applies. -/
def bWithdrawnForDevice (capacity : Nat) (forLong : Bool) (d : Documents) : Bool :=
  d.authorisationB && restrictedDevice capacity forLong && !d.hasA

/-- Art. 13(1): a 15-round magazine for a long firearm needs an Art. 9 or Art. 10(5)
    authorisation, but not for a short firearm. -/
theorem device_threshold_long_short :
    mayAcquireDevice 15 true {} = false ∧ mayAcquireDevice 15 false {} = true := by decide

/-- Art. 10(4), second subparagraph, and Art. 9(7): the next review falls within five years of
    the previous one. -/
def reviewTimely (previous next : Date) : Bool := withinYears previous next 5

/-- Art. 10(6): holders of a category B authorisation on 28 July 2008 need no new licence for
    firearms of categories C or D held before that date. -/
def oldHolderExempt (heldBAuthorisationThen : Bool) (heldSince : Date) : Bool :=
  heldBAuthorisationThen && decide (heldSince < oldAuthorisationDate)

/-- Art. 11(2): the Member State of acquisition and the acquirer inform the Member State of
    residence of a non-resident acquiring a category C firearm. -/
def cTransferInformation (acquirerResident : Bool) : List String :=
  if acquirerResident then ["authorities of the Member State of transfer"]
  else ["authorities of the Member State of transfer",
    "Member State of residence, by the Member State of acquisition",
    "Member State of residence, by the acquirer"]

/-- Art. 12(1): a firearm of category A, B or C may be handed over to a non-resident who complies
    with Arts. 9 to 11 and either is authorised to transfer it himself under Art. 16 or declares in
    writing his intention to possess it in the Member State of acquisition and meets its
    conditions. -/
def handOverToNonResident (obligationsMet selfTransferAuthorised writtenDeclaration
    meetsLocalConditions : Bool) : Bool :=
  obligationsMet && (selfTransferAuthorised || (writtenDeclaration && meetsLocalConditions))

/-- Art. 13(2): dealers and brokers may refuse suspicious ammunition transactions and must report
    attempted ones. -/
def suspiciousAmmunition (suspicious : Bool) : Bool × Bool := (suspicious, suspicious)

/-! ## Distance contracts (Art. 8) -/

/-- Art. 8: who checks the purchaser. -/
inductive Checker where
  | dealerOrBroker
  | publicAuthority
  | nobody
  deriving DecidableEq, Repr

/-- Art. 8: identity (and authorisation) checked before or at the latest upon delivery, by a
    licensed dealer or broker or by a public authority. -/
def distanceSaleOk (c : Checker) (checkedByDelivery : Bool) : Bool :=
  c != .nobody && checkedByDelivery

/-! ## Marking and records (Art. 4) -/

/-- Art. 4(1): firearms and essential components manufactured or imported on or after
    14 September 2018 must be marked and registered. -/
def markingRequired (manufacturedOrImported : Date) : Bool := decide (markingStart ≤ manufacturedOrImported)

/-- Art. 4(2): elements of a unique marking. -/
structure Marking where
  manufacturerOrBrand : Bool
  countryOrPlace : Bool
  serialNumber : Bool
  year : Bool
  /-- The year is already part of the serial number. -/
  yearInSerial : Bool := false
  model : Bool := false
  /-- Marking the model is feasible. -/
  modelFeasible : Bool := true
  /-- An alphanumeric or digital code. -/
  code : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(2), first subparagraph: content of the marking of a firearm or essential component;
    a component too small is marked at least with a serial number or code. -/
def Marking.ok (m : Marking) (tooSmallComponent : Bool) : Bool :=
  if tooSmallComponent then m.serialNumber || m.code
  else m.manufacturerOrBrand && m.countryOrPlace && m.serialNumber && (m.year || m.yearInSerial) &&
    (m.model || !m.modelFeasible)

/-- Art. 4(2), third subparagraph: marking of each elementary package of complete ammunition. -/
def ammunitionPackageOk (manufacturer batch calibre type : Bool) : Bool :=
  manufacturer && batch && calibre && type

/-- Art. 4(5): authorities with access to the records. -/
inductive Authority where
  /-- Authorities granting or withdrawing authorisations under Art. 9 or 10, or customs. -/
  | authorisationOrCustoms
  /-- Authorities for the prevention, investigation, detection or prosecution of criminal
      offences or the execution of criminal penalties. -/
  | criminalJustice
  deriving DecidableEq, Repr

/-- Art. 4(5), third subparagraph: years after destruction during which access is possible. -/
def Authority.accessYears : Authority → Nat
  | .authorisationOrCustoms => 10
  | .criminalJustice => 30

/-- Art. 4(5), second subparagraph: retention for 30 years after destruction. -/
def retentionYears : Nat := 30

/-- Art. 4(5), third subparagraph: the authority may access the record on `asOf`. -/
def accessible (a : Authority) (destroyed asOf : Date) : Bool :=
  withinYears destroyed asOf a.accessYears

/-- Art. 4(5), fourth subparagraph: personal data are deleted after the retention period. -/
def deletionDue (destroyed asOf : Date) : Bool := !withinYears destroyed asOf retentionYears

/-- Art. 4(5): any access by the authorisation or customs authorities is also open to the criminal
    justice authorities. -/
theorem access_nested {destroyed asOf : Date} (hd : destroyed.Valid)
    (h : accessible .authorisationOrCustoms destroyed asOf = true) :
    accessible .criminalJustice destroyed asOf = true :=
  withinYears_mono hd (by decide) h

/-- Art. 4(5): while the criminal justice authorities may access the record, it is not deleted. -/
theorem no_deletion_during_access (destroyed asOf : Date)
    (h : accessible .criminalJustice destroyed asOf = true) : deletionDue destroyed asOf = false := by
  simp only [deletionDue, retentionYears]
  simp only [accessible, Authority.accessYears] at h
  simp [h]

/-- Art. 4(5)(a)-(d): contents of the data-filing system for a firearm. -/
structure Record where
  typeMakeModelCalibreSerial : Bool
  uniqueMarking : Bool
  componentMarkings : Bool
  suppliersAndHolders : Bool
  conversionsAndDeactivation : Bool
  deriving DecidableEq, Repr

/-- Art. 4(5)(a)-(d): the record holds all the required data. -/
def Record.complete (r : Record) : Bool :=
  r.typeMakeModelCalibreSerial && r.uniqueMarking && r.componentMarkings && r.suppliersAndHolders &&
    r.conversionsAndDeactivation

/-- Art. 4(4): the minimum system regulating dealers and brokers. -/
def dealerSystemOk (registration licensing integrityCheck : Bool) : Bool :=
  registration && licensing && integrityCheck

/-! ## Deactivation (Art. 15) -/

/-- Art. 15(3): the implementing standards apply to a firearm deactivated on or after their date
    of application, or transferred to another Member State or placed on the market afterwards. -/
def implementingStandardsApply (deactivatedOn application : Date) (movedAfter : Bool) : Bool :=
  decide (application ≤ deactivatedOn) || movedAfter

/-- Art. 15(6)-(7): a firearm deactivated before 8 April 2016 under national standards and
    transferred or placed on the market must meet Annex I to Implementing Regulation 2015/2403,
    unless the national standards were found equivalent. -/
def mustMeet2015_2403 (deactivatedOn : Date) (equivalenceFound movedOrMarketed : Bool) : Bool :=
  decide (deactivatedOn < nationalDeactivationCutoff) && movedOrMarketed && !equivalenceFound

/-! ## European firearms pass (Art. 1(3), Annex II) -/

/-- Art. 1(3): the pass is valid for at most five years. -/
def passValidityYears : Nat := 5

/-- Art. 1(3): the stated expiry respects the five-year maximum (an extension is a new period). -/
def passValidityOk (issued expiry : Date) : Bool := withinYears issued expiry passValidityYears

/-- Annex II: the sections of the pass. -/
structure Pass where
  holderIdentity : Bool
  /-- Annex II(b): identification of the firearms with their category. -/
  firearms : List Category
  validity : Bool
  issuingSection : Bool
  otherStatesSection : Bool
  standardStatements : Bool
  deriving DecidableEq, Repr

/-- Annex II: the pass holds every section. -/
def Pass.complete (p : Pass) : Bool :=
  p.holderIdentity && !p.firearms.isEmpty && p.validity && p.issuingSection &&
    p.otherStatesSection && p.standardStatements

/-! ## Movement within the Union (Arts. 16, 17, 21) -/

/-- Art. 16(2)(a)-(f): the particulars of a transfer. -/
structure Particulars where
  names : Bool
  address : Bool
  number : Bool
  identification : Bool
  means : Bool
  dates : Bool
  deriving DecidableEq, Repr

/-- Art. 16(2): points (e) and (f) need not be supplied between dealers. -/
def Particulars.complete (p : Particulars) (betweenDealers : Bool) : Bool :=
  p.names && p.address && p.number && p.identification && (betweenDealers || (p.means && p.dates))

/-- Art. 16(3): the dealer authorisation to transfer without prior authorisation lasts at most
    three years. -/
def dealerAuthorisationOk (granted expiry : Date) : Bool := withinYears granted expiry 3

/-- Art. 17(1): a journey authorisation lasts at most one year, subject to renewal. -/
def journeyAuthorisationOk (granted expiry : Date) : Bool := withinYears granted expiry 1

/-- Art. 17(2): the travellers entitled to the derogation. -/
inductive Traveller where
  | hunter
  | reenactor
  | targetShooter
  | other
  deriving DecidableEq, Repr

/-- Art. 17: a journey through two or more Member States with a firearm. -/
structure Journey where
  traveller : Traveller
  category : Category
  /-- Art. 17(2): a category A firearm authorised under Art. 9(6) or confirmed under Art. 10(5). -/
  aSpecial : Bool := false
  /-- Art. 17(1): authorisation of each Member State crossed. -/
  authorisedByEach : Bool := false
  /-- Art. 17(2)(a): the European firearms pass lists the firearm. -/
  passListsFirearm : Bool := false
  /-- Art. 17(2)(b): the reasons for the journey are substantiated. -/
  reasonProved : Bool := false
  /-- Art. 17(2), third subparagraph, with Art. 11(3): the destination prohibits the firearm or
      makes it subject to authorisation. -/
  destinationRestricts : Bool := false
  /-- Art. 17(2), third subparagraph: the Member State refuses the derogation for such category A
      firearms. -/
  refusesA : Bool := false
  deriving DecidableEq, Repr

/-- Art. 17(2), first subparagraph: the traveller and category are covered by the derogation. -/
def Journey.derogationCovers (j : Journey) : Bool :=
  match j.traveller, j.category with
  | .hunter, .C | .reenactor, .C => true
  | .targetShooter, .B | .targetShooter, .C => true
  | .targetShooter, .A => j.aSpecial && !j.refusesA
  | _, _ => false

/-- Art. 17(1)-(2) and Art. 21(a): the journey is lawful with the authorisation of each Member
    State, or under the derogation with a pass and proof of the reason. -/
def Journey.lawful (j : Journey) : Bool :=
  j.authorisedByEach ||
    (j.derogationCovers && j.passListsFirearm && j.reasonProved && !j.destinationRestricts)

/-- Art. 17(2): a hunter travelling with a category B firearm needs the authorisations. -/
theorem hunter_B_needs_authorisation (j : Journey) (ht : j.traveller = .hunter)
    (hc : j.category = .B) (ha : j.authorisedByEach = false) : j.lawful = false := by
  simp [Journey.lawful, Journey.derogationCovers, ht, hc, ha]

/-- Art. 17(2), third subparagraph: the derogation does not apply to a destination that
    restricts the firearm under Art. 11(3). -/
theorem restricting_destination (j : Journey) (hr : j.destinationRestricts = true)
    (ha : j.authorisedByEach = false) : j.lawful = false := by
  simp [Journey.lawful, hr, ha]

/-- Art. 17(2), second subparagraph: acceptance of the pass is free of charge. -/
def passAcceptanceFee : Nat := 0

end EuLaw.Security.FirearmsDirective
