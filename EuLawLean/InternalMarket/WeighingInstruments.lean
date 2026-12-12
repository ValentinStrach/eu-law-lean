import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.Accreditation
import EuLawLean.InternalMarket.LowVoltage
import EuLawLean.InternalMarket.EMC

/-!
# Directive 2014/31/EU: non-automatic weighing instruments

Directive 2014/31/EU of the European Parliament and of the Council of 26 February 2014 on the
harmonisation of the laws of the Member States relating to the making available on the market
of non-automatic weighing instruments (recast), OJ L 96, 29.3.2014, p. 107,
ELI <http://data.europa.eu/eli/dir/2014/31/oj>, CELEX 32014L0031 (the NAWI Directive).

Version used: the original text 32014L0031, retrieved from CELLAR on 11 December 2026. CELLAR
records no amending act and no corrigendum, and the Directive has no consolidated version; the
article list in force has 47 articles, none deleted.

Pending proposals were not checked against their text; none is modelled.

## Modelled

* Scope (Art. 1) and the definitions of weighing instrument and non-automatic weighing
  instrument (Art. 2(1), (2)), the seven categories of use of Art. 1(2) and the split between
  the regulated uses of points (a) to (f) and the residual point (g); the judgment of the Court
  in C-283/23 (scope independent of who uses the instrument).
* Making available and putting into service (Art. 3), essential requirements for regulated uses
  only and the exclusion of connected devices (Art. 4), free movement (Art. 5).
* Annex I: units of mass (point 1), the four accuracy classes with Table 1 (verification scale
  interval, minimum capacity, number of verification scale intervals, the conveying-tariff
  reduction), the form of scale intervals (point 2.2), the classification of instruments with
  auxiliary indicating devices (points 2.2.3 and 3.1), the maximum permissible errors of Table 3
  on verification and in service (points 4.1 and 4.2), the temperature ranges (point 7.2),
  humidity (point 7.4), indication above Max + 9 e (point 9), instruments for direct sales to
  the public (preliminary observation, point 14).
* Economic operators (Arts. 6 to 11): duties of the manufacturer by category of use, the
  mandate of the authorised representative, importer and distributor checks with the
  supplementary metrology marking, requalification, 10-year retention and identification,
  reusing `EuLaw.InternalMarket.LowVoltage`.
* Conformity assessment (Art. 13, Annex II): Module B followed by D or F, Modules D1 and F1 where
  Module B is not compulsory, Module G; the validity of EU-type examination certificates
  (Annex II point 1.6); the two-stage procedure (Annex II point 7.2).
* EU declaration of conformity (Art. 14, Annex IV), conformity marking (Art. 15), CE marking and
  supplementary metrology marking (Arts. 16 and 17), inscriptions (Art. 6(5), Annex III) and the
  restrictive use symbol (Art. 18, Annex III point 3).
* Notified bodies in part (Arts. 23 to 27, 29, 31, 33), reusing `EuLaw.InternalMarket.EMC`.
* Safeguard procedure (Arts. 37 to 39), formal non-compliance (Art. 40), committee (Art. 41).
* Dates (Arts. 43 to 46).

Not modelled: notifying authorities (Arts. 19 to 22), identification numbers (Art. 28), the
challenge of competence (Art. 30), appeals (Art. 32), exchange of experience and coordination
(Arts. 34, 35), market surveillance by reference to Regulation (EC) No 765/2008 (Art. 36, whose
Arts. 16 to 29 were largely replaced by Regulation (EU) 2019/1020), penalties (Art. 42),
addressees (Art. 47), multi-interval and multiple range instruments (Annex I points 3.2, 3.3),
the qualitative requirements of Annex I points 5, 6, 8 and 10 to 13, and the quality system
content of Annex II.

## Checked figures and rules

* Art. 1(2): seven categories; (a) to (f) are commercial transactions, tolls and similar
  payments, laws, regulations and court expert opinions, medical weighing of patients, pharmacy
  prescriptions and laboratory analyses, retail price and prepackages; (g) everything else.
* Art. 3(2), Art. 4: putting into service and essential requirements only for points (a) to
  (f).
* Art. 6(3), 7(2)(a), 8(8), Annex II points 1.9, 2.5.2, 2.6: 10 years after placing on the
  market. Art. 11: 10 years after being supplied and after supplying.
* Art. 13(1): Module B + D or B + F, or G; Module B not compulsory for instruments without
  electronic devices and whose load-measuring device does not use a spring; those not submitted
  to B use D1 or F1.
* Annex II point 1.6: EU-type examination certificate valid 10 years, renewable for 10 years;
  after fundamental design changes validity may be limited to two years and extended by three.
* Art. 16(2): metrology marking = capital M + last two digits of the year of affixing in a
  rectangle as high as the CE marking; Art. 17(3): it immediately follows the CE marking.
* Art. 27(5): two weeks with an accreditation certificate, two months without.
* Art. 37(7): three months for objections.
* Annex I Table 1 (e in grams): class I e >= 0.001, Min 100 e, n >= 50 000; class II
  0.001 <= e <= 0.05: Min 20 e, 100 <= n <= 100 000; e >= 0.1: Min 50 e,
  5 000 <= n <= 100 000; class III 0.1 <= e <= 2: Min 20 e, 100 <= n <= 10 000; e >= 5: Min
  20 e, 500 <= n <= 10 000; class IIII e >= 5: Min 10 e, 100 <= n <= 1 000; Min 5 e for
  classes II and III determining a conveying tariff.
* Annex I point 2.2.3: d < e <= 10 d with auxiliary devices; class I with d < 10^-4 g: e =
  10^-3 g.
* Annex I Table 3: plus or minus 0.5 e, 1 e, 1.5 e with limits 50 000 e and 200 000 e (I), 5 000 e and
  20 000 e (II), 500 e and 2 000 e (III), 50 e and 200 e (IIII); point 4.2: twice in service.
* Annex I point 7.2: temperature range at least 5 C (I), 15 C (II), 30 C (III, IIII), default
  -10 C to +40 C. Point 7.4: humidity test except class I and class II with e < 1 g.
* Annex I point 9: no indication above Max + 9 e. Point 14: Max <= 100 kg for the direct sales
  rules; no auxiliary or extended indicating devices.
* Annex III point 3: restrictive use symbol M, black on red, at least 25 mm x 25 mm, with two
  diagonals.
* Art. 43: instruments placed on the market before 20 April 2016 under Directive 2009/23/EC.
  Art. 44: transposition by 19 April 2016, application from 20 April 2016. Art. 45: repeal of
  Directive 2009/23/EC from 20 April 2016. Art. 46: entry into force on the twentieth day after
  publication (18 April 2014); Art. 1, Art. 2(1), (2), Arts. 3, 4, 5, 18 and Annexes I, V, VI
  apply from 20 April 2016.

## Case law

C-283/23 (judgment of 4 July 2024), read on CELLAR in this run: Art. 1(1) is to be interpreted
as meaning that the Directive applies to non-automatic weighing instruments used by judicial or
police authorities to determine the mass of a vehicle for the purposes of applying national
criminal legislation. The scope therefore does not depend on whether the user is a public
authority or acts in the course of a commercial activity (`scope_ignores_user`).

## Assumptions

* Masses are whole micrograms (`Micrograms`). Scale intervals below 1 microgram, allowed by
  Annex I point 2.2.1 (k any integer), cannot be represented; no class needs them for e.
* The number of verification scale intervals is n = Max / e (integer division).
* Table 3 has no row above 200 000 e (class I) or above the maximum of n (other classes); the
  last band is extended to every load above the second limit, since point 9 allows indication up
  to Max + 9 e.
* Annex II point 7.2.3 ("Module F or F1 as appropriate") is read as D to F and D1 to F1.
* Annex III point 2 forbids the conformity marking on instruments for uses under Art. 1(2)(g);
  the model treats both the CE marking and the metrology marking as forbidden there.
* Art. 37(1) third subparagraph: every route of Art. 13 involves a notified body, so the
  notified body is always informed of a finding of non-compliance.
* Qualitative duties (due care, cooperation, clarity of instructions) are Boolean inputs.
-/

namespace EuLaw.InternalMarket.WeighingInstruments

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.InternalMarket.Accreditation (Role CEAffixing)

/-! ## Dates (Arts. 43 to 46) -/

/-- Art. 46: publication in OJ L 96 of 29 March 2014. -/
def published : Date := ⟨2014, 3, 29⟩

/-- Art. 46 first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 46: the Directive entered into force on 18 April 2014. -/
theorem inForce_eq : inForce = ⟨2014, 4, 18⟩ := by decide

/-- Art. 44(1) first subparagraph: transposition by 19 April 2016. -/
def transposition : Date := ⟨2016, 4, 19⟩

/-- Art. 44(1) second subparagraph, Art. 46 second paragraph: application from 20 April 2016. -/
def application : Date := ⟨2016, 4, 20⟩

/-- Art. 45: Directive 2009/23/EC is repealed with effect from 20 April 2016. -/
def repealOf2009_23 : Date := ⟨2016, 4, 20⟩

/-- Arts. 44 to 46: dates in order; repeal coincides with application. -/
theorem dates_ordered :
    published < inForce ∧ inForce < transposition ∧ transposition < application ∧
      repealOf2009_23 = application := by decide

/-- Arts. 44 to 46: the dates are those of the Low Voltage Directive, adopted the same day in the
    same package. -/
theorem same_dates_as_lvd :
    published = LowVoltage.published ∧ application = LowVoltage.application := by decide

/-- Art. 46 second paragraph: the provisions applying directly from 20 April 2016 (the parts
    unchanged from Directive 2009/23/EC). -/
def appliesFromApplicationDate : List String :=
  ["Art. 1", "Art. 2(1)", "Art. 2(2)", "Art. 3", "Art. 4", "Art. 5", "Art. 18", "Annex I",
    "Annex V", "Annex VI"]

/-- Art. 44(1): the provisions Member States transpose. -/
def toBeTransposed : List String :=
  ["Art. 2(3) to (19)", "Arts. 6 to 17", "Arts. 19 to 43", "Annex II", "Annex III", "Annex IV"]

/-- Arts. 44(1), 46: no provision is in both lists. -/
theorem transposed_disjoint : appliesFromApplicationDate.all (· ∉ toBeTransposed) = true := by
  decide

/-- Art. 43 first paragraph: an instrument may be made available or put into service if it
    complies with this Directive, or with Directive 2009/23/EC and was placed on the market
    before 20 April 2016 (same rule as Art. 25 of the Low Voltage Directive). -/
def mayBeMadeAvailable (placed : Date) (complies2014 complies2009 : Bool) : Bool :=
  LowVoltage.mayBeMadeAvailable placed complies2014 complies2009

/-- Art. 43 first paragraph: the cut-off is 20 April 2016. -/
theorem art43_cutoff :
    mayBeMadeAvailable ⟨2016, 4, 19⟩ false true = true ∧
      mayBeMadeAvailable ⟨2016, 4, 20⟩ false true = false := by decide

/-- Art. 43 second paragraph: certificates issued under Directive 2009/23/EC are valid under
    this Directive (no end date is set). -/
def oldCertificateValid (issuedUnder2009_23 : Bool) : Bool := issuedUnder2009_23

/-! ## Scope (Arts. 1 and 2) -/

/-- Art. 1(2): the categories of use. -/
inductive Use where
  /-- Art. 1(2)(a): determination of mass for commercial transactions. -/
  | commercialTransaction
  /-- Art. 1(2)(b): calculation of a toll, tariff, tax, bonus, penalty, remuneration, indemnity
      or similar payment. -/
  | paymentCalculation
  /-- Art. 1(2)(c): application of laws or regulations, or an expert opinion in court
      proceedings. -/
  | lawsOrCourt
  /-- Art. 1(2)(d): weighing patients for monitoring, diagnosis and medical treatment. -/
  | medicalWeighing
  /-- Art. 1(2)(e): making up medicines on prescription in a pharmacy, analyses in medical and
      pharmaceutical laboratories. -/
  | pharmacyOrLaboratory
  /-- Art. 1(2)(f): price on the basis of mass for direct sales to the public and the making-up
      of prepackages. -/
  | retailPriceOrPrepackage
  /-- Art. 1(2)(g): all other applications. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(2): the uses of points (a) to (f), to which Arts. 3(2), 4 and most duties refer. -/
def Use.regulated : Use → Bool
  | .other => false
  | _ => true

/-- Art. 1(2): exactly six of the seven categories are regulated uses. -/
theorem six_regulated_uses :
    ([Use.commercialTransaction, .paymentCalculation, .lawsOrCourt, .medicalWeighing,
      .pharmacyOrLaboratory, .retailPriceOrPrepackage, .other].filter Use.regulated).length = 6 := by
  decide

/-- Arts. 1 and 2(1), (2): the facts that decide the scope. -/
structure Facts where
  /-- Art. 2(1): a measuring instrument determining mass by the action of gravity. -/
  usesGravity : Bool := true
  /-- Art. 2(2): it requires the intervention of an operator during weighing. -/
  operatorIntervention : Bool := true
  /-- Art. 1(2): the use. -/
  use : Use := .commercialTransaction
  /-- C-283/23: the instrument is used by judicial or police authorities. -/
  publicAuthorityUser : Bool := false
  /-- C-283/23: the user acts in the course of a commercial activity. -/
  commercialUser : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 1, 3, 4: the result of the scope test. -/
inductive Scope where
  /-- Not a non-automatic weighing instrument (Art. 2(1), (2)). -/
  | outside
  /-- Art. 1(2)(g): within the Directive, only Art. 6(5) and Annex III point 2 bite. -/
  | otherUse
  /-- Art. 1(2)(a) to (f): all requirements of the Directive. -/
  | regulatedUse
  deriving DecidableEq, Repr

/-- Arts. 1(1), 2(1), 2(2): the Directive applies to all non-automatic weighing instruments; the
    category of use decides which requirements apply. -/
def scope (f : Facts) : Scope :=
  if !(f.usesGravity && f.operatorIntervention) then .outside
  else if f.use.regulated then .regulatedUse else .otherUse

/-- Art. 1(1) as interpreted in C-283/23: the scope does not depend on whether the user is a
    public authority or acts commercially. -/
theorem scope_ignores_user (f : Facts) (p c : Bool) :
    scope { f with publicAuthorityUser := p, commercialUser := c } = scope f := rfl

/-- C-283/23: a weighbridge used by the police to weigh a lorry for criminal road haulage rules
    falls under Art. 1(2)(c). -/
theorem police_weighbridge :
    scope { use := .lawsOrCourt, publicAuthorityUser := true, commercialUser := false } =
      .regulatedUse := rfl

/-- Art. 2(2): an automatic instrument is outside, whatever its use. -/
theorem automatic_outside (f : Facts) (h : f.operatorIntervention = false) :
    scope f = .outside := by
  simp [scope, h]

/-- Art. 1(2)(g): a kitchen scale is within the Directive, but not a regulated use. -/
theorem kitchen_scale : scope { use := .other } = .otherUse := rfl

/-- Art. 3(2): an instrument may be put into service for a regulated use only if it meets the
    requirements of the Directive. -/
def mayPutIntoService (s : Scope) (meetsRequirements : Bool) : Bool :=
  s != .regulatedUse || meetsRequirements

/-- Art. 3(2): putting into service for point (g) is not restricted. -/
theorem otherUse_free (m : Bool) : mayPutIntoService .otherUse m = true := rfl

/-- Art. 4: the essential requirements of Annex I apply to an instrument for a regulated use, but
    not to connected devices not used for such applications. -/
def subjectToEssentialRequirements (instrumentRegulated deviceRegulated : Bool) : Bool :=
  instrumentRegulated && deviceRegulated

/-- Art. 4 second paragraph: a stock-keeping printer connected to a shop scale is not subject. -/
theorem connected_device_exempt : subjectToEssentialRequirements true false = false := rfl

/-- Art. 5(1), (2): Member States may not impede making available, or putting into service for a
    regulated use, of instruments meeting the requirements. -/
def mayImpede (meetsRequirements : Bool) : Bool := !meetsRequirements

/-! ## Annex I: units, accuracy classes and Table 1 -/

/-- Annex I: masses in whole micrograms (see Assumptions). -/
abbrev Micrograms := Nat

/-- Annex I point 1: the units of mass. -/
inductive MassUnit where
  /-- Point 1(a): kilogram. -/
  | kilogram
  /-- Point 1(a): microgram. -/
  | microgram
  /-- Point 1(a): milligram. -/
  | milligram
  /-- Point 1(a): gram. -/
  | gram
  /-- Point 1(a): tonne. -/
  | tonne
  /-- Point 1(b): troy ounce. -/
  | troyOunce
  /-- Point 1(c): metric carat. -/
  | metricCarat
  deriving DecidableEq, Repr

/-- Annex I point 1: SI units always; the troy ounce only for precious metals; the metric carat
    only for precious stones. -/
def unitPermitted (u : MassUnit) (preciousMetals preciousStones : Bool) : Bool :=
  match u with
  | .troyOunce => preciousMetals
  | .metricCarat => preciousStones
  | _ => true

/-- Annex I point 1(b): a troy ounce scale for flour is not permitted. -/
theorem troy_only_precious : unitPermitted .troyOunce false false = false := rfl

/-- Annex I point 2.1: the accuracy classes. -/
inductive AccuracyClass where
  /-- Class I, special. -/
  | special
  /-- Class II, high. -/
  | high
  /-- Class III, medium. -/
  | medium
  /-- Class IIII, ordinary. -/
  | ordinary
  deriving DecidableEq, Repr

/-- Annex I Table 1: one row, giving the factor of the minimum capacity and the bounds on the
    number of verification scale intervals. -/
structure Row where
  /-- Table 1 column 3: Min is at least this multiple of e. -/
  minFactor : Nat
  /-- Table 1 column 4: minimum number of verification scale intervals. -/
  nMin : Nat
  /-- Table 1 column 5: maximum number (none for class I). -/
  nMax : Option Nat
  deriving DecidableEq, Repr

/-- Annex I Table 1: the row for class `c` and verification scale interval `e` (micrograms), if
    `e` is admissible for the class. 0.001 g = 1 000, 0.05 g = 50 000, 0.1 g = 100 000,
    2 g = 2 000 000, 5 g = 5 000 000 micrograms. -/
def row (c : AccuracyClass) (e : Micrograms) : Option Row :=
  match c with
  | .special => if 1000 ≤ e then some ⟨100, 50000, none⟩ else none
  | .high =>
    if 1000 ≤ e ∧ e ≤ 50000 then some ⟨20, 100, some 100000⟩
    else if 100000 ≤ e then some ⟨50, 5000, some 100000⟩ else none
  | .medium =>
    if 100000 ≤ e ∧ e ≤ 2000000 then some ⟨20, 100, some 10000⟩
    else if 5000000 ≤ e then some ⟨20, 500, some 10000⟩ else none
  | .ordinary => if 5000000 ≤ e then some ⟨10, 100, some 1000⟩ else none

/-- Annex I Table 1: no class admits e below 1 mg. -/
theorem no_row_below_1mg (c : AccuracyClass) (e : Nat) (h : e < 1000) : row c e = none := by
  have h1 : ¬ 1000 ≤ e := by omega
  have h2 : ¬ 100000 ≤ e := by omega
  have h3 : ¬ 5000000 ≤ e := by omega
  cases c <;> simp [row, h1, h2, h3]

/-- Annex I Table 1: classes III and IIII admit no e below 0.1 g and 5 g respectively. -/
theorem coarse_classes :
    row .medium 50000 = none ∧ row .ordinary 2000000 = none := by decide

/-- Helper for Annex I point 2.2.1: `x` is 1, 2 or 5 times a power of ten (with `fuel` bounding
    the exponent). -/
def isScaleValueAux : Nat → Nat → Bool
  | 0, _ => false
  | fuel + 1, x =>
    x == 1 || x == 2 || x == 5 || (x != 0 && x % 10 == 0 && isScaleValueAux fuel (x / 10))

/-- Annex I point 2.2.1: d and e are 1 x 10^k, 2 x 10^k or 5 x 10^k mass units. -/
def isScaleValue (x : Micrograms) : Bool := isScaleValueAux 20 x

/-- Annex I point 2.2.1: 5 g and 20 mg are scale values; 3 g and 25 mg are not. -/
theorem scale_values :
    isScaleValue 5000000 = true ∧ isScaleValue 20000 = true ∧ isScaleValue 3000000 = false ∧
      isScaleValue 25000 = false := by decide

/-- Annex I points 2 and 3.1: the metrological design of a single-range instrument. -/
structure Design where
  /-- Point 2.1: the accuracy class. -/
  cls : AccuracyClass
  /-- Point 2.2: verification scale interval e (micrograms). -/
  e : Micrograms
  /-- Point 2.2: actual scale interval d (micrograms). -/
  d : Micrograms
  /-- Table 1: maximum capacity Max (micrograms). -/
  max : Micrograms
  /-- Table 1: minimum capacity Min (micrograms). -/
  min : Micrograms
  /-- Points 2.2.3, 3.1: the instrument has an auxiliary indicating device. -/
  auxiliary : Bool := false
  /-- Table 1, last sentence: the instrument determines a conveying tariff. -/
  conveyingTariff : Bool := false
  deriving DecidableEq, Repr

/-- Annex I Table 1: the number of verification scale intervals n = Max / e. -/
def Design.n (x : Design) : Nat := x.max / x.e

/-- Annex I points 2.2.2, 2.2.3, 3.1: d = e without an auxiliary indicating device; with one,
    the class is I or II and d < e <= 10 d, except class I with d < 10^-4 g, where e = 10^-3 g. -/
def Design.intervalsOk (x : Design) : Bool :=
  if !x.auxiliary then x.d == x.e
  else (x.cls == .special || x.cls == .high) &&
    ((decide (x.d < x.e) && decide (x.e ≤ 10 * x.d)) ||
      (x.cls == .special && decide (x.d < 100) && x.e == 1000))

/-- Annex I Table 1, point 3.1: the bounds on n. Point 3.1 second paragraph: for class I with
    d < 10^-4 g the maximum capacity may be less than 50 000 e. -/
def Design.nOk (x : Design) : Bool :=
  match row x.cls x.e with
  | none => false
  | some r =>
    (decide (r.nMin ≤ x.n) || (x.cls == .special && x.auxiliary && decide (x.d < 100))) &&
      (match r.nMax with
        | none => true
        | some m => decide (x.n ≤ m))

/-- Annex I Table 1 and point 3.1: everything except the minimum capacity. -/
def Design.structural (x : Design) : Bool :=
  isScaleValue x.e && isScaleValue x.d && x.intervalsOk && x.nOk

/-- Annex I Table 1: the lower limit of Min. Point 3.1: with an auxiliary indicating device d
    replaces e. Table 1, last sentence: 5 e for classes II and III determining a conveying
    tariff. -/
def Design.minFloor (x : Design) : Nat :=
  match row x.cls x.e with
  | none => 0
  | some r =>
    let factor :=
      if x.conveyingTariff && (x.cls == .high || x.cls == .medium) then 5 else r.minFactor
    factor * (if x.auxiliary then x.d else x.e)

/-- Annex I points 2 and 3.1: the design meets Table 1 and the scale interval rules. -/
def Design.ok (x : Design) : Bool := x.structural && decide (x.minFloor ≤ x.min)

/-- Annex I Table 1: raising the minimum capacity never breaks conformity with Table 1. -/
theorem ok_min_mono (x : Design) (m : Nat) (h : x.ok = true) (hm : x.min ≤ m) :
    ({ x with min := m } : Design).ok = true := by
  simp only [Design.ok, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, Nat.le_trans h.2 hm⟩

/-- Annex I point 3.1: an instrument with an auxiliary indicating device that meets Table 1 is
    in class I or class II. -/
theorem auxiliary_only_I_II (x : Design) (h : x.ok = true) (ha : x.auxiliary = true) :
    x.cls = .special ∨ x.cls = .high := by
  simp only [Design.ok, Design.structural, Design.intervalsOk, ha, Bool.not_true,
    Bool.false_eq_true, ite_false, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at h
  exact h.1.1.2.1

/-- Annex I point 2.2.2: without an auxiliary indicating device, d = e. -/
theorem no_auxiliary_d_eq_e (x : Design) (h : x.ok = true) (ha : x.auxiliary = false) :
    x.d = x.e := by
  simp only [Design.ok, Design.structural, Design.intervalsOk, ha, Bool.not_false, ite_true,
    Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.2

/-- Annex I Table 1: a typical shop scale, class III, Max 15 kg, e = 5 g, Min 100 g (n = 3 000).
    -/
def shopScale : Design :=
  { cls := .medium, e := 5000000, d := 5000000, max := 15000000000, min := 100000000 }

/-- Annex I Table 1 (non-vacuity of `Design.ok`): the shop scale meets Table 1; with Min 95 g
    it does not. -/
theorem shopScale_ok :
    shopScale.ok = true ∧ ({ shopScale with min := 95000000 } : Design).ok = false := by decide

/-- Annex I Table 1: class IIII allows at most 1 000 intervals, so a 60 kg / 20 g class IIII
    scale (n = 3 000) fails while the same scale in class III passes. -/
theorem ordinary_nMax :
    ({ cls := .ordinary, e := 20000000, d := 20000000, max := 60000000000,
       min := 400000000 } : Design).ok = false ∧
    ({ cls := .medium, e := 20000000, d := 20000000, max := 60000000000,
       min := 400000000 } : Design).ok = true := by decide

/-- Annex I Table 1, last sentence: a class III parcel scale for a conveying tariff may have Min
    5 e. -/
theorem conveying_tariff_min :
    ({ shopScale with min := 25000000 } : Design).ok = false ∧
      ({ shopScale with min := 25000000, conveyingTariff := true } : Design).ok = true := by
  decide

/-! ## Annex I: maximum permissible errors (points 4.1 and 4.2, Table 3) -/

/-- Annex I Table 3: the two load limits (in multiples of e) at which the MPE rises from 0.5 e
    to 1 e and from 1 e to 1.5 e. -/
def bands : AccuracyClass → Nat × Nat
  | .special => (50000, 200000)
  | .high => (5000, 20000)
  | .medium => (500, 2000)
  | .ordinary => (50, 200)

/-- Annex I Table 3: the upper load limit of the last band (in multiples of e); none for
    class I. -/
def upperLimit : AccuracyClass → Option Nat
  | .special => none
  | .high => some 100000
  | .medium => some 10000
  | .ordinary => some 1000

/-- Annex I Tables 1 and 3: the upper limit of Table 3 is the maximum number of verification
    scale intervals of Table 1. -/
theorem table3_matches_table1 :
    upperLimit .high = (row .high 1000).bind Row.nMax ∧
      upperLimit .medium = (row .medium 5000000).bind Row.nMax ∧
      upperLimit .ordinary = (row .ordinary 5000000).bind Row.nMax ∧
      upperLimit .special = (row .special 1000).bind Row.nMax := by decide

/-- Annex I point 4.1, Table 3: the MPE on verification, in half verification scale intervals
    (1 = 0.5 e, 2 = 1 e, 3 = 1.5 e), for a load `m` (micrograms). -/
def mpeHalfE (c : AccuracyClass) (e m : Micrograms) : Nat :=
  if m ≤ (bands c).1 * e then 1 else if m ≤ (bands c).2 * e then 2 else 3

/-- Annex I point 4.1: the MPE on verification in micrograms. -/
def mpe (c : AccuracyClass) (e m : Micrograms) : Nat := mpeHalfE c e m * e / 2

/-- Annex I point 4.2: the MPE in service is twice the MPE on verification. -/
def mpeInService (c : AccuracyClass) (e m : Micrograms) : Nat := 2 * mpe c e m

/-- Annex I points 4.1, 4.2: the indication is within the MPE (net of rounding, see point 4.1). -/
def withinMPE (c : AccuracyClass) (e load indication : Micrograms) (inService : Bool) : Bool :=
  let t := if inService then mpeInService c e load else mpe c e load
  decide (indication ≤ load + t) && decide (load ≤ indication + t)

/-- Annex I Table 3: the MPE is between 0.5 e and 1.5 e. -/
theorem mpeHalfE_bounds (c : AccuracyClass) (e m : Nat) :
    1 ≤ mpeHalfE c e m ∧ mpeHalfE c e m ≤ 3 := by
  unfold mpeHalfE
  split
  · omega
  · split <;> omega

/-- Annex I Table 3: the MPE never decreases as the load increases. -/
theorem mpeHalfE_mono (c : AccuracyClass) (e : Nat) {m m' : Nat} (h : m ≤ m') :
    mpeHalfE c e m ≤ mpeHalfE c e m' := by
  unfold mpeHalfE
  generalize (bands c).1 * e = a
  generalize (bands c).2 * e = b
  by_cases h1 : m ≤ a <;> by_cases h2 : m ≤ b <;> by_cases h3 : m' ≤ a <;>
    by_cases h4 : m' ≤ b <;> simp [h1, h2, h3, h4] <;> omega

/-- Annex I point 4.2: the in-service MPE is never smaller than the verification MPE. -/
theorem mpe_le_inService (c : AccuracyClass) (e m : Nat) : mpe c e m ≤ mpeInService c e m := by
  unfold mpeInService
  omega

/-- Annex I Table 3, class III: 0.5 e up to 500 e, 1 e up to 2 000 e, 1.5 e above. -/
theorem classIII_table :
    mpeHalfE .medium 5 2500 = 1 ∧ mpeHalfE .medium 5 2505 = 2 ∧ mpeHalfE .medium 5 10000 = 2 ∧
      mpeHalfE .medium 5 10005 = 3 := by decide

/-- Annex I Table 3: a class II load of 600 e is in the first band, the same multiple in
    class III is in the second band. -/
theorem class_matters : mpeHalfE .high 1 600 = 1 ∧ mpeHalfE .medium 1 600 = 2 := by decide

/-! ## Annex I: influence quantities, indication, direct sales -/

/-- Annex I point 7.2: the minimum width of the temperature range (degrees Celsius). -/
def minTemperatureRange : AccuracyClass → Nat
  | .special => 5
  | .high => 15
  | .medium | .ordinary => 30

/-- Annex I point 7.2 last paragraph: without a manufacturer's specification, -10 C to +40 C. -/
def effectiveRange (specified : Option (Int × Int)) : Int × Int := specified.getD (-10, 40)

/-- Annex I point 7.2: the range specified (or the default) is wide enough. -/
def temperatureRangeOk (c : AccuracyClass) (specified : Option (Int × Int)) : Bool :=
  let r := effectiveRange specified
  decide ((minTemperatureRange c : Int) ≤ r.2 - r.1)

/-- Annex I point 7.2: the default range is enough for every class; 0 C to +20 C is not enough
    for class III. -/
theorem default_range_ok (c : AccuracyClass) : temperatureRangeOk c none = true := by
  cases c <;> decide

/-- Annex I point 7.2(c): a 20-degree range fails class III but meets class II. -/
theorem range_20 :
    temperatureRangeOk .medium (some (0, 20)) = false ∧
      temperatureRangeOk .high (some (0, 20)) = true := by decide

/-- Annex I point 7.4: electronic instruments must meet the requirements under high humidity,
    except class I and class II with e < 1 g. -/
def humidityRequired (electronic : Bool) (c : AccuracyClass) (e : Micrograms) : Bool :=
  electronic && !(c == .special || (c == .high && decide (e < 1000000)))

/-- Annex I point 7.4: a class II electronic balance with e = 0.01 g is exempt; with e = 1 g it
    is not. -/
theorem humidity_classII :
    humidityRequired true .high 10000 = false ∧ humidityRequired true .high 1000000 = true := by
  decide

/-- Annex I point 9: indication is impossible above Max + 9 e. -/
def indicationAllowed (max e load : Micrograms) : Bool := decide (load ≤ max + 9 * e)

/-- Annex I point 9: the shop scale indicates up to 15.045 kg and not at 15.050 kg. -/
theorem shopScale_overload :
    indicationAllowed 15000000000 5000000 15045000000 = true ∧
      indicationAllowed 15000000000 5000000 15050000000 = false := by decide

/-- Annex I point 14: the facts of an instrument similar to those used for direct sales. -/
structure DirectSale where
  /-- Point 14: the instrument is for direct sale to the public. -/
  forDirectSale : Bool := true
  /-- Point 14: maximum capacity (micrograms). -/
  max : Micrograms := 15000000000
  /-- Point 14: it has an auxiliary or extended indicating device. -/
  auxiliaryOrExtended : Bool := false
  /-- Point 14: the other requirements of point 14 (information, price calculation, display
      time, ticket, safeguards) are met. -/
  otherPoint14Requirements : Bool := true
  /-- Point 14 last paragraph: it bears 'Not to be used for direct sale to the public'. -/
  notForDirectSaleMarking : Bool := false
  /-- Preliminary observation: vendor and customer display and printing devices fulfil the
      essential requirements. -/
  bothDisplaysComply : Bool := true
  deriving DecidableEq, Repr

/-- Annex I point 14: the additional requirements apply to instruments for direct sale with
    Max not greater than 100 kg (10^11 micrograms). -/
def DirectSale.point14Applies (s : DirectSale) : Bool :=
  s.forDirectSale && decide (s.max ≤ 100000000000)

/-- Annex I preliminary observation and point 14: the instrument is acceptable for direct sale,
    or else carries the marking 'Not to be used for direct sale to the public'. -/
def DirectSale.ok (s : DirectSale) : Bool :=
  if s.point14Applies then
    (!s.auxiliaryOrExtended && s.otherPoint14Requirements && s.bothDisplaysComply) ||
      s.notForDirectSaleMarking
  else true

/-- Annex I point 14: an auxiliary indicating device on a 15 kg shop scale requires the 'Not to
    be used for direct sale' marking; a 150 kg platform scale is not affected. -/
theorem directSale_auxiliary :
    ({ auxiliaryOrExtended := true } : DirectSale).ok = false ∧
      ({ auxiliaryOrExtended := true, notForDirectSaleMarking := true } : DirectSale).ok = true ∧
      ({ auxiliaryOrExtended := true, max := 150000000000 } : DirectSale).ok = true := by decide

/-! ## Economic operators (Arts. 6 to 11) -/

/-- Art. 6: the duties of the manufacturer. -/
inductive Duty where
  /-- Art. 6(1): design and manufacture in accordance with Annex I. -/
  | essentialRequirements
  /-- Art. 6(2): technical documentation and conformity assessment. -/
  | technicalDocumentationAndAssessment
  /-- Art. 6(2) second subparagraph: declaration, CE marking and metrology marking. -/
  | declarationAndMarkings
  /-- Art. 6(3): keep documents 10 years. -/
  | keepDocuments
  /-- Art. 6(4) first subparagraph: series production remains in conformity. -/
  | seriesConformity
  /-- Art. 6(4) second subparagraph: sample testing and register of complaints. -/
  | sampleTesting
  /-- Art. 6(5) first subparagraph: type, batch or serial number. -/
  | identificationElement
  /-- Art. 6(5) second subparagraph: inscriptions of Annex III point 1. -/
  | inscriptionsPoint1
  /-- Art. 6(5) third subparagraph: inscriptions of Annex III point 2. -/
  | inscriptionsPoint2
  /-- Art. 6(5) fourth subparagraph: restrictive use symbol on connected devices. -/
  | restrictiveUseSymbol
  /-- Art. 6(6): name and postal address. -/
  | contactDetails
  /-- Art. 6(7): instructions and information. -/
  | instructions
  /-- Art. 6(8): corrective measures. -/
  | correctiveMeasures
  /-- Art. 6(9): information on request and cooperation. -/
  | informationOnRequest
  deriving DecidableEq, Repr

/-- Art. 6: the manufacturer's duties by scope; `connectedDevices` says whether the instrument
    includes or is connected to devices not used for regulated applications. -/
def manufacturerDuties (s : Scope) (connectedDevices : Bool) : List Duty :=
  match s with
  | .outside => []
  | .otherUse =>
    [.seriesConformity, .identificationElement, .inscriptionsPoint2, .contactDetails,
      .correctiveMeasures, .informationOnRequest]
  | .regulatedUse =>
    [.essentialRequirements, .technicalDocumentationAndAssessment, .declarationAndMarkings,
      .keepDocuments, .seriesConformity, .sampleTesting, .identificationElement,
      .inscriptionsPoint1] ++ (if connectedDevices then [.restrictiveUseSymbol] else []) ++
      [.contactDetails, .instructions, .correctiveMeasures, .informationOnRequest]

/-- Art. 6(2), (5): an instrument for point (g) gets no declaration or marking, and point 2 not
    point 1 inscriptions. -/
theorem otherUse_no_marking (c : Bool) :
    Duty.declarationAndMarkings ∉ manufacturerDuties .otherUse c ∧
      Duty.inscriptionsPoint2 ∈ manufacturerDuties .otherUse c ∧
      Duty.inscriptionsPoint1 ∉ manufacturerDuties .otherUse c := by
  cases c <;> decide

/-- Art. 6: every duty for point (g) instruments also applies, in its point (a) to (f) form, to
    regulated instruments (inscriptions point 2 replaced by point 1). -/
theorem otherUse_duties_regulated (c : Bool) (d : Duty) (h : d ∈ manufacturerDuties .otherUse c)
    (h2 : d ≠ .inscriptionsPoint2) : d ∈ manufacturerDuties .regulatedUse c := by
  cases c <;> cases d <;> simp_all [manufacturerDuties]

/-- Art. 10: an importer or distributor placing an instrument under its own name or modifying it
    becomes a manufacturer (same rule as Art. 10 of the Low Voltage Directive). -/
def effectiveRole (r : Role) (ownNameOrMark modifiesAffectingCompliance : Bool) : Role :=
  LowVoltage.effectiveRole r ownNameOrMark modifiesAffectingCompliance

/-- Art. 10: a distributor rebranding scales is a manufacturer. -/
theorem rebrand_manufacturer : effectiveRole .distributor true false = .manufacturer := rfl

/-- Art. 7(1), (2): a valid mandate is written, includes keeping the documents, providing
    information and cooperating, and excludes Art. 6(1) and drawing up the technical
    documentation (same rule as Art. 7 of the Low Voltage Directive). -/
def mandateValid (written : Bool) (tasks : List LowVoltage.ManufacturerTask) : Bool :=
  LowVoltage.mandateValid written tasks

/-- Art. 7(1) second subparagraph: drawing up the technical documentation cannot be delegated. -/
theorem mandate_no_techdoc (w : Bool) (ts : List LowVoltage.ManufacturerTask) :
    mandateValid w (.drawUpTechnicalDocumentation :: ts) = false :=
  LowVoltage.mandate_no_techdoc w ts

/-- Arts. 6(3), 7(2)(a), 8(8): `r` must keep `doc` on `today`; only for regulated uses. -/
def mustKeep (s : Scope) (r : Role) (doc : LowVoltage.Document) (placed today : Date) : Bool :=
  s == .regulatedUse && LowVoltage.mustKeep r doc placed today

/-- Arts. 6(3), 8(8): no retention duty for point (g) instruments. -/
theorem otherUse_no_retention (r : Role) (doc : LowVoltage.Document) (p t : Date) :
    mustKeep .otherUse r doc p t = false := rfl

/-- Art. 11: identification of suppliers and customers, for regulated uses, for 10 years after
    being supplied or supplying (`event`). -/
def mustIdentify (s : Scope) (event today : Date) : Bool :=
  s == .regulatedUse && LowVoltage.mustIdentify event today

/-- Art. 11: the identification period runs from the later event, so it ends no earlier. -/
theorem identification_order {received supplied : Date} (h1 : received.Valid)
    (h2 : supplied.Valid) (h : received ≤ supplied) :
    LowVoltage.identificationEnd received ≤ LowVoltage.identificationEnd supplied :=
  LowVoltage.identification_order h1 h2 h

/-- Art. 8(2): what the importer checks before placing an instrument on the market. -/
structure ImporterChecks where
  /-- Art. 8(2): conformity assessment carried out by the manufacturer (Art. 13). -/
  conformityAssessment : Bool := true
  /-- Art. 8(2): technical documentation drawn up. -/
  technicalDocumentation : Bool := true
  /-- Art. 8(2): CE marking. -/
  ceMarking : Bool := true
  /-- Art. 8(2): supplementary metrology marking. -/
  metrologyMarking : Bool := true
  /-- Art. 8(2): required documents. -/
  requiredDocuments : Bool := true
  /-- Art. 8(2), Art. 6(5): identification element and inscriptions. -/
  manufacturerArt6_5 : Bool := true
  /-- Art. 8(2), Art. 6(6): manufacturer's name and address. -/
  manufacturerArt6_6 : Bool := true
  /-- Art. 8(2) second subparagraph: reason to believe the instrument does not conform to
      Annex I. -/
  reasonToBelieveNonConforming : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(2): the importer may place the instrument on the market; for point (g) instruments
    only Art. 6(5) and (6) are checked (third subparagraph). -/
def ImporterChecks.mayPlace (s : Scope) (c : ImporterChecks) : Bool :=
  match s with
  | .regulatedUse =>
    c.conformityAssessment && c.technicalDocumentation && c.ceMarking && c.metrologyMarking &&
      c.requiredDocuments && c.manufacturerArt6_5 && c.manufacturerArt6_6 &&
      !c.reasonToBelieveNonConforming
  | .otherUse => c.manufacturerArt6_5 && c.manufacturerArt6_6
  | .outside => true

/-- Art. 8(2): the regulated checks include the point (g) checks. -/
theorem importer_regulated_stronger (c : ImporterChecks)
    (h : ImporterChecks.mayPlace .regulatedUse c = true) :
    ImporterChecks.mayPlace .otherUse c = true := by
  simp only [ImporterChecks.mayPlace, Bool.and_eq_true] at h ⊢
  exact ⟨h.1.1.2, h.1.2⟩

/-- Art. 8(2): a CE-marked shop scale without the metrology marking may not be placed. -/
theorem importer_needs_M :
    ImporterChecks.mayPlace .regulatedUse { metrologyMarking := false } = false ∧
      ImporterChecks.mayPlace .otherUse { metrologyMarking := false } = true := by decide

/-- Art. 9(2): what the distributor verifies before making an instrument available. -/
structure DistributorChecks where
  /-- Art. 9(2): CE marking. -/
  ceMarking : Bool := true
  /-- Art. 9(2): supplementary metrology marking. -/
  metrologyMarking : Bool := true
  /-- Art. 9(2): required documents. -/
  requiredDocuments : Bool := true
  /-- Art. 9(2): instructions in a language easily understood by end-users in that Member
      State. -/
  instructionsInLanguage : Bool := true
  /-- Art. 9(2), Art. 6(5), (6): the manufacturer's identification and contact details. -/
  manufacturerArt6_5_6 : Bool := true
  /-- Art. 9(2), Art. 8(3): the importer's contact details (true when there is no importer). -/
  importerArt8_3 : Bool := true
  /-- Art. 9(2) second subparagraph: reason to believe in non-conformity with Annex I. -/
  reasonToBelieveNonConforming : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(2): the distributor may make the instrument available; third subparagraph for point
    (g) instruments. -/
def DistributorChecks.mayMakeAvailable (s : Scope) (c : DistributorChecks) : Bool :=
  match s with
  | .regulatedUse =>
    c.ceMarking && c.metrologyMarking && c.requiredDocuments && c.instructionsInLanguage &&
      c.manufacturerArt6_5_6 && c.importerArt8_3 && !c.reasonToBelieveNonConforming
  | .otherUse => c.manufacturerArt6_5_6 && c.importerArt8_3
  | .outside => true

/-- Art. 9(2): the regulated checks include the point (g) checks. -/
theorem distributor_regulated_stronger (c : DistributorChecks)
    (h : DistributorChecks.mayMakeAvailable .regulatedUse c = true) :
    DistributorChecks.mayMakeAvailable .otherUse c = true := by
  simp only [DistributorChecks.mayMakeAvailable, Bool.and_eq_true] at h ⊢
  exact ⟨h.1.1.2, h.1.2⟩

/-- Arts. 6(8), 8(2), 8(7), 9(2), 9(4): actions of an operator with reason to believe in
    non-conformity, after placing or making available (same rules as Arts. 6(8), 8(7) and 9(4)
    of the Low Voltage Directive). -/
def actionsAfter (r : Role) (presentsRisk : Bool) : List LowVoltage.Action :=
  LowVoltage.actionsAfter r presentsRisk

/-- Arts. 8(2), 9(2) second subparagraphs: actions before placing or making available. -/
def actionsBefore (r : Role) (presentsRisk : Bool) : List LowVoltage.Action :=
  LowVoltage.actionsBefore r presentsRisk

/-! ## Conformity assessment (Art. 13, Annex II) -/

/-- Art. 13(1): the conformity assessment routes. -/
inductive Route where
  /-- Art. 13(1)(a): Module B (EU-type examination) then Module D. -/
  | bThenD
  /-- Art. 13(1)(a): Module B then Module F. -/
  | bThenF
  /-- Art. 13(1)(a) second subparagraph: Module D1. -/
  | d1
  /-- Art. 13(1)(a) second subparagraph: Module F1. -/
  | f1
  /-- Art. 13(1)(b): Module G (unit verification). -/
  | g
  deriving DecidableEq, Repr

/-- Art. 13(1)(a) second subparagraph: Module B is compulsory unless the instrument uses no
    electronic devices and its load-measuring device does not use a spring to balance the load. -/
def moduleBCompulsory (electronic springBalance : Bool) : Bool := electronic || springBalance

/-- Art. 13(1): the routes open to the manufacturer. -/
def routeAllowed (electronic springBalance : Bool) : Route → Bool
  | .bThenD | .bThenF | .g => true
  | .d1 | .f1 => !moduleBCompulsory electronic springBalance

/-- Art. 13(1): the list of all routes. -/
def allRoutes : List Route := [.bThenD, .bThenF, .d1, .f1, .g]

/-- Art. 13(1): an electronic scale has three routes, a mechanical beam balance without spring
    five. -/
theorem route_counts :
    (allRoutes.filter (routeAllowed true false)).length = 3 ∧
      (allRoutes.filter (routeAllowed false false)).length = 5 := by decide

/-- Art. 13(1): Module G is always open. -/
theorem g_always (e s : Bool) : routeAllowed e s .g = true := rfl

/-- Art. 13(1)(a): with electronics, D1 and F1 are excluded. -/
theorem electronic_needs_B (s : Bool) :
    routeAllowed true s .d1 = false ∧ routeAllowed true s .f1 = false := by
  cases s <;> decide

/-- Annex II: whether the route includes Module B, i.e. an EU-type examination certificate. -/
def Route.typeExamination : Route → Bool
  | .bThenD | .bThenF => true
  | _ => false

/-- Annex II points 2 to 6: a notified body intervenes in the production phase of every route
    (quality system approval under D and D1, verification under F, F1 and G). -/
def Route.notifiedBodyInProduction (_r : Route) : Bool := true

/-- Art. 13: there is no route without a notified body (no internal production control). -/
theorem always_notified_body (r : Route) : r.notifiedBodyInProduction = true := rfl

/-- Annex II point 1.6: expiry of an EU-type examination certificate, 10 years from issue, or
    two years where the validity is limited after fundamental changes to the design. -/
def certificateExpiry (issued : Date) (limited : Bool) : Date :=
  if limited then issued.addMonths 24 else issued.addMonths 120

/-- Annex II point 1.6: a renewal adds 10 years; an extension of a limited certificate three
    years. -/
def renewedExpiry (expiry : Date) (limited : Bool) : Date :=
  if limited then expiry.addMonths 36 else expiry.addMonths 120

/-- Annex II point 1.6: the certificate does not expire before its issue. -/
theorem issued_le_expiry {d : Date} (hd : d.Valid) (l : Bool) : d ≤ certificateExpiry d l := by
  show d.toDays ≤ (certificateExpiry d l).toDays
  unfold certificateExpiry
  cases l
  · exact Date.toDays_le_addMonths hd 120
  · exact Date.toDays_le_addMonths hd 24

/-- Annex II point 1.6: a certificate issued 1 March 2020 expires 1 March 2030; a limited one
    1 March 2022, extended to 1 March 2025. -/
theorem certificate_example :
    certificateExpiry ⟨2020, 3, 1⟩ false = ⟨2030, 3, 1⟩ ∧
      certificateExpiry ⟨2020, 3, 1⟩ true = ⟨2022, 3, 1⟩ ∧
      renewedExpiry ⟨2022, 3, 1⟩ true = ⟨2025, 3, 1⟩ := by decide

/-- Annex II point 7.2.3: the production modules used in a two-stage procedure. -/
inductive ProductionModule where
  /-- Module D. -/
  | d
  /-- Module D1. -/
  | d1
  /-- Module F. -/
  | f
  /-- Module F1. -/
  | f1
  /-- Module G. -/
  | g
  deriving DecidableEq, Repr

/-- Annex II point 7.2.3: after D or D1 in the first stage, the second stage uses the same
    module or F (after D) or F1 (after D1); otherwise the same module (see Assumptions). -/
def secondStageAllowed : ProductionModule → ProductionModule → Bool
  | .d, .d | .d, .f | .d1, .d1 | .d1, .f1 => true
  | a, b => a == b

/-- Annex II point 7.2.3: D1 cannot switch to F. -/
theorem d1_not_f : secondStageAllowed .d1 .f = false := rfl

/-- Annex II points 7.1, 7.2: a two-stage procedure is possible where the performance is
    sensitive to gravity; the second stage covers the gravity-dependent tests at the place of
    use. -/
def twoStagePossible (gravitySensitive : Bool) : Bool := gravitySensitive

/-- Art. 13(2): documents in an official language of the Member State where the procedure is
    carried out or a language accepted by the notified body. -/
def languageOk (officialLanguageOfState acceptedByBody : Bool) : Bool :=
  officialLanguageOfState || acceptedByBody

/-! ## Declaration, markings and inscriptions (Arts. 14 to 18, Annexes III and IV) -/

/-- Art. 14(2), (3), Annex IV: the declaration is well formed (reusing the Low Voltage model) and
    names the notified body and its intervention (Annex IV point 7), which every route here
    needs. -/
def declarationOk (d : LowVoltage.Declaration) (notifiedBodyStated : Bool)
    (acts required : List String) : Bool :=
  d.wellFormed acts required && notifiedBodyStated

/-- Art. 14(3): a scale with a radio module needs a single declaration listing both acts. -/
theorem single_declaration :
    declarationOk { unionActs := ["2014/31/EU"] } true ["2014/31/EU", "2014/53/EU"] ["en"]
      = false ∧
    declarationOk { unionActs := ["2014/31/EU", "2014/53/EU"] } true
      ["2014/31/EU", "2014/53/EU"] ["en"] = true := by decide

/-- Art. 16(2): the text of the supplementary metrology marking for a year of affixing: M and the
    last two digits of the year. -/
def metrologyText (year : Nat) : String :=
  "M" ++ (if year % 100 < 10 then "0" else "") ++ toString (year % 100)

/-- Art. 16(2): affixed in 2026 the marking reads M26; in 2005, M05. -/
theorem metrologyText_examples : metrologyText 2026 = "M26" ∧ metrologyText 2005 = "M05" := by
  decide

/-- Arts. 15 to 17: the markings on an instrument. -/
structure Marking where
  /-- Art. 15: the CE marking is present. -/
  ceAffixed : Bool := true
  /-- Art. 16(1): the general principles of Art. 30 of Regulation 765/2008. -/
  ceAffixing : CEAffixing := {}
  /-- Art. 15: the supplementary metrology marking is present. -/
  metrologyAffixed : Bool := true
  /-- Art. 16(2): the two digits shown in the metrology marking. -/
  metrologyDigits : Nat := 26
  /-- Art. 16(2): the year of affixing. -/
  affixingYear : Nat := 2026
  /-- Art. 16(2): capital M in a rectangle as high as the CE marking. -/
  rectangleAsHighAsCE : Bool := true
  /-- Art. 17(3): the metrology marking immediately follows the CE marking. -/
  immediatelyFollowsCE : Bool := true
  /-- Art. 17(1): on the instrument or its data plate. -/
  onInstrumentOrDataPlate : Bool := true
  /-- Art. 17(1): visible, legible and indelible. -/
  visibleLegibleIndelible : Bool := true
  /-- Art. 17(2): affixed before placing on the market. -/
  beforePlacing : Bool := true
  /-- Art. 17(4): identification numbers of notified bodies following the markings. -/
  notifiedBodyNumbers : List Nat := []
  deriving DecidableEq, Repr

/-- Arts. 15 to 17, Annex III point 2: the markings are correct. For regulated uses, both
    markings with the identification numbers of the notified bodies of the production control
    phase (`productionBodies`); for point (g) instruments, no conformity marking. -/
def markingOk (s : Scope) (m : Marking) (productionBodies : List Nat) : Bool :=
  match s with
  | .regulatedUse =>
    m.ceAffixed && m.ceAffixing.lawful && m.metrologyAffixed &&
      m.metrologyDigits == m.affixingYear % 100 && m.rectangleAsHighAsCE &&
      m.immediatelyFollowsCE && m.onInstrumentOrDataPlate && m.visibleLegibleIndelible &&
      m.beforePlacing && productionBodies.all (· ∈ m.notifiedBodyNumbers)
  | .otherUse => !m.ceAffixed && !m.metrologyAffixed
  | .outside => true

/-- Art. 15: a regulated instrument without the metrology marking is not correctly marked. -/
theorem M_required (m : Marking) (b : List Nat) (h : m.metrologyAffixed = false) :
    markingOk .regulatedUse m b = false := by
  simp [markingOk, h]

/-- Annex III point 2: a kitchen scale bearing CE and M under this Directive is wrongly marked. -/
theorem otherUse_no_conformity_marking :
    markingOk .otherUse {} [] = false ∧
      markingOk .otherUse { ceAffixed := false, metrologyAffixed := false } [] = true := by
  decide

/-- Art. 17(4): the notified body number must follow the markings. -/
theorem body_number_required :
    markingOk .regulatedUse {} [1234] = false ∧
      markingOk .regulatedUse { notifiedBodyNumbers := [1234] } [1234] = true := by decide

/-- Annex III point 1.1: the inscriptions of instruments for regulated uses. -/
structure Inscriptions where
  /-- Point 1.1(i): number of the EU-type examination certificate, where appropriate. -/
  certificateNumber : Bool := true
  /-- Point 1.1(ii): the manufacturer's name or trade mark. -/
  manufacturerName : Bool := true
  /-- Point 1.1(iii): accuracy class in an oval or between two lines joined by half circles. -/
  accuracyClass : Bool := true
  /-- Point 1.1(iv): Max. -/
  max : Bool := true
  /-- Point 1.1(v): Min. -/
  min : Bool := true
  /-- Point 1.1(vi): e = ... -/
  e : Bool := true
  /-- Point 1.1(vii): type, batch or serial number. -/
  serial : Bool := true
  /-- Point 1.1(ix): d = ... where d differs from e. -/
  d : Bool := true
  /-- Point 1.4: Max, Min, e and d also near the display. -/
  nearDisplay : Bool := true
  deriving DecidableEq, Repr

/-- Art. 6(5), Annex III points 1 and 2: the inscriptions are complete. For point (g) instruments
    only the manufacturer's name and Max are required. -/
def Inscriptions.ok (s : Scope) (typeExamined dDiffers : Bool) (i : Inscriptions) : Bool :=
  match s with
  | .regulatedUse =>
    (!typeExamined || i.certificateNumber) && i.manufacturerName && i.accuracyClass && i.max &&
      i.min && i.e && i.serial && (!dDiffers || i.d) && i.nearDisplay
  | .otherUse => i.manufacturerName && i.max
  | .outside => true

/-- Annex III point 1.1(i): under Module G no certificate number is needed. -/
theorem moduleG_no_certificate_number :
    Inscriptions.ok .regulatedUse (Route.g.typeExamination) false { certificateNumber := false }
      = true ∧
    Inscriptions.ok .regulatedUse (Route.bThenF.typeExamination) false
      { certificateNumber := false } = false := by decide

/-- Art. 18, Annex III point 3: the restrictive use symbol on connected devices. -/
structure RestrictiveSymbol where
  /-- Point 3: a capital M printed in black on a red background. -/
  blackMOnRed : Bool := true
  /-- Point 3: side of the square, in millimetres. -/
  sideMm : Nat := 25
  /-- Point 3: two intersecting diagonals forming a cross. -/
  diagonals : Bool := true
  /-- Art. 18: clearly visible and indelible. -/
  visibleIndelible : Bool := true
  deriving DecidableEq, Repr

/-- Art. 18, Annex III point 3: the symbol is correct (at least 25 mm x 25 mm). -/
def RestrictiveSymbol.ok (r : RestrictiveSymbol) : Bool :=
  r.blackMOnRed && decide (25 ≤ r.sideMm) && r.diagonals && r.visibleIndelible

/-- Annex III point 3: a 20 mm symbol is too small. -/
theorem symbol_size : ({ sideMm := 20 } : RestrictiveSymbol).ok = false ∧
    ({} : RestrictiveSymbol).ok = true := by decide

/-- Art. 12: instruments conforming to published harmonised standards are presumed to meet the
    essential requirements those standards cover. -/
def presumed (conformsPublishedHarmonised coversRequirement : Bool) : Bool :=
  conformsPublishedHarmonised && coversRequirement

/-! ## Notified bodies (Arts. 23 to 27, 29, 31, 33, in part) -/

/-- Art. 23(2) to (11): the requirements for a conformity assessment body, with the same content
    as Art. 24 of Directive 2014/30/EU (reused). -/
def meetsArt23 (b : EMC.Body) : Bool := b.meetsArt24

/-- Art. 24: presumption from published harmonised standards in so far as they cover Art. 23. -/
def presumedArt23 (conformsHarmonised coverAllRequirements : Bool) : Bool :=
  EMC.presumedArt24 conformsHarmonised coverAllRequirements

/-- Art. 25(1), (3): subcontracting is lawful with the client's agreement, a subcontractor
    meeting Art. 23 and the notifying authority informed. -/
def subcontractingLawful (clientAgrees subcontractorMeets23 authorityInformed : Bool) : Bool :=
  EMC.subcontractingLawful clientAgrees subcontractorMeets23 authorityInformed

/-- Art. 26(2), (3): the application is complete with a description of activities, modules and
    instruments, and either an accreditation certificate or documentary evidence. -/
def applicationComplete (description accreditationCertificate documentaryEvidence : Bool) :
    Bool :=
  description && (accreditationCertificate || documentaryEvidence)

/-- Art. 27(1): only bodies meeting Art. 23 may be notified. -/
def mayNotify (b : EMC.Body) : Bool := meetsArt23 b

/-- Art. 27(5): the body may act as a notified body once two weeks (with accreditation) or two
    months (without) have passed without objection, counted under Regulation 1182/71. -/
def mayActAsNotifiedBody (hol : List Date) (notified today : Date) (accredited objection : Bool) :
    Bool :=
  EMC.mayActAsNotifiedBody hol notified today accredited objection

/-- Art. 27(5): the period is two weeks with accreditation and two months without. -/
theorem objection_periods :
    EMC.objectionPeriod true = .weeks 2 ∧ EMC.objectionPeriod false = .months 2 := by decide

/-- Art. 27(5): accredited, notified on Monday 2 March 2026, no objection: the body may act on
    17 March 2026, not on 16 March. -/
theorem notified_body_example :
    mayActAsNotifiedBody [] ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ true false = true ∧
      mayActAsNotifiedBody [] ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ true false = false := by decide

/-- Art. 29(1): the notifying authority restricts, suspends or withdraws the notification of a
    body that no longer meets Art. 23 or fails its obligations. -/
def notificationActionRequired (meets23 fulfilsObligations : Bool) : Bool :=
  !meets23 || !fulfilsObligations

/-- Art. 29(2): the files of a body whose notification ends are processed by another body or kept
    available. -/
def filesSafeguarded (processedByOther keptAvailable : Bool) : Bool :=
  processedByOther || keptAvailable

/-- Art. 31(3) to (5): certificate decisions (same rules as Art. 32 of Directive 2014/30/EU). -/
def certificateDecision (issued complies correctedEffectively : Bool) : EMC.CertificateDecision :=
  EMC.certificateDecision issued complies correctedEffectively

/-- Art. 31(3): no certificate for a non-compliant manufacturer. -/
theorem no_certificate_if_noncompliant (c : Bool) :
    certificateDecision false false c = .refuse := rfl

/-- Art. 33(1): what notified bodies tell the notifying authority. -/
inductive NotifiedBodyInfo where
  /-- Art. 33(1)(a): refusal, restriction, suspension or withdrawal of a certificate. -/
  | certificateRefusal
  /-- Art. 33(1)(b): circumstances affecting the scope or conditions of notification. -/
  | notificationCircumstances
  /-- Art. 33(1)(c): requests for information from market surveillance authorities. -/
  | surveillanceRequest
  /-- Art. 33(1)(d): activities performed, including cross-border and subcontracting. -/
  | activitiesPerformed
  deriving DecidableEq, Repr

/-- Art. 33(1): points (a) to (c) always, point (d) on request. -/
def mustInform (requested : Bool) : NotifiedBodyInfo → Bool
  | .activitiesPerformed => requested
  | _ => true

/-! ## Safeguard procedure (Arts. 37 to 40) -/

/-- Arts. 37(1), (2), (4) and 39(1), (3): steps of the market surveillance authorities, with the
    same structure as Arts. 19 and 21 of the Low Voltage Directive. -/
def nationalSteps (e : LowVoltage.Evaluation) : List LowVoltage.Step :=
  LowVoltage.nationalSteps e

/-- Art. 37(4): provisional measures only after the operator failed to correct in time. -/
theorem provisional_only_after_failure (e : LowVoltage.Evaluation)
    (h : LowVoltage.Step.provisionalMeasures ∈ nationalSteps e) :
    e.correctedInTime = false ∧ e.nonCompliant = true :=
  LowVoltage.provisional_only_after_failure e h

/-- Art. 37(1) third subparagraph: the notified body is informed of a finding of non-compliance
    (every route involves one, see Assumptions). -/
def informNotifiedBody (e : LowVoltage.Evaluation) : Bool := e.sufficientReason && e.nonCompliant

/-- Art. 37(7): deemed justified after three months from receipt without objection. -/
def deemedJustified (hol : List Date) (received today : Date) (objection : Bool) : Bool :=
  LowVoltage.deemedJustified hol received today objection

/-- Art. 37(7): received 1 June 2026, no objection: still open on 1 September 2026, justified on
    2 September 2026. -/
theorem deemed_example :
    deemedJustified [] ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ false = false ∧
      deemedJustified [] ⟨2026, 6, 1⟩ ⟨2026, 9, 2⟩ false = true := by decide

/-- Art. 38(1): the Union safeguard procedure starts on objections or where the Commission
    considers the national measure contrary to Union legislation. -/
def unionProcedure (objection commissionConsidersContrary : Bool) : Bool :=
  objection || commissionConsidersContrary

/-- Art. 38(2), (3): the outcome; Art. 37(5)(b) knows only shortcomings in harmonised standards
    (Art. 12), which trigger Art. 11 of Regulation 1025/2012. -/
def art38Outcome (justified harmonisedShortcoming : Bool) : LowVoltage.Outcome :=
  LowVoltage.art20Outcome justified
    (if harmonisedShortcoming then .standardShortcoming .harmonised else .failsObjectives)

/-- Art. 38(2): an unjustified measure is withdrawn. -/
theorem unjustified_withdrawn (s : Bool) : art38Outcome false s = .measureWithdrawn := by
  cases s <;> rfl

/-- Art. 40(1): the formal facts. -/
structure FormalFacts where
  /-- Art. 40(1)(b): the CE marking or metrology marking is affixed. -/
  markingsAffixed : Bool := true
  /-- Art. 40(1)(a): affixed in accordance with Art. 30 of Regulation 765/2008 and Art. 17. -/
  markingsLawful : Bool := true
  /-- Art. 40(1)(c): the Art. 6(5) inscriptions are affixed correctly. -/
  inscriptions : Bool := true
  /-- Art. 40(1)(d): the notified body number is affixed correctly. -/
  bodyNumber : Bool := true
  /-- Art. 40(1)(e): the declaration is drawn up. -/
  declarationDrawnUp : Bool := true
  /-- Art. 40(1)(f): correctly. -/
  declarationCorrect : Bool := true
  /-- Art. 40(1)(g): technical documentation available and complete. -/
  technicalDocumentation : Bool := true
  /-- Art. 40(1)(h): the information of Art. 6(6) or 8(3) is present, true and complete. -/
  contactInformation : Bool := true
  /-- Art. 40(1)(i): other administrative requirements of Arts. 6 and 8. -/
  otherAdministrative : Bool := true
  deriving DecidableEq, Repr

/-- Art. 40(1)(a) to (i). -/
inductive Finding where
  /-- Point (a). -/
  | markingViolation
  /-- Point (b). -/
  | markingMissing
  /-- Point (c). -/
  | inscriptions
  /-- Point (d). -/
  | bodyNumber
  /-- Point (e). -/
  | noDeclaration
  /-- Point (f). -/
  | incorrectDeclaration
  /-- Point (g). -/
  | technicalDocumentation
  /-- Point (h). -/
  | contactInformation
  /-- Point (i). -/
  | otherAdministrative
  deriving DecidableEq, Repr

/-- Art. 40(1): the findings; a missing marking is not also an unlawful one, a missing
    declaration not also an incorrect one. -/
def findings (f : FormalFacts) : List Finding :=
  (if f.markingsAffixed then (if f.markingsLawful then [] else [.markingViolation])
    else [.markingMissing]) ++
  (if f.inscriptions then [] else [.inscriptions]) ++
  (if f.bodyNumber then [] else [.bodyNumber]) ++
  (if f.declarationDrawnUp then (if f.declarationCorrect then [] else [.incorrectDeclaration])
    else [.noDeclaration]) ++
  (if f.technicalDocumentation then [] else [.technicalDocumentation]) ++
  (if f.contactInformation then [] else [.contactInformation]) ++
  (if f.otherAdministrative then [] else [.otherAdministrative])

/-- Art. 40(1), (2): require an end to the non-compliance; restrict or prohibit if it persists. -/
def formalResponse (f : FormalFacts) (persists : Bool) : LowVoltage.Art22Response :=
  if (findings f).isEmpty then .none else if persists then .restrict else .requireEnd

/-- Art. 40: a fully documented and marked instrument gives no finding. -/
theorem compliant_no_findings : findings {} = [] := rfl

/-- Art. 40(2): restriction requires a finding. -/
theorem restrict_needs_finding (f : FormalFacts) (p : Bool) (h : formalResponse f p = .restrict) :
    findings f ≠ [] := by
  intro h0
  simp [formalResponse, h0] at h

/-! ## Committee (Art. 41) -/

/-- Art. 41(2), (3): the committee procedures. -/
inductive CommitteeProcedure where
  /-- Art. 41(2): Art. 4 of Regulation 182/2011 (advisory). -/
  | advisory
  /-- Art. 41(3): Art. 5 of Regulation 182/2011 (examination). -/
  | examination
  deriving DecidableEq, Repr

/-- Arts. 30(4), 38(1), 39(4): the implementing acts of the Directive. -/
inductive ImplementingAct where
  /-- Art. 30(4): corrective measures concerning a notified body. -/
  | art30
  /-- Art. 38(1): decision on a national measure against a non-compliant instrument. -/
  | art38
  /-- Art. 39(4): decision on a national measure against a compliant instrument presenting a
      risk. -/
  | art39
  deriving DecidableEq, Repr

/-- Arts. 30(4), 38(1), 39(4): the committee procedure referred to, if any; Art. 38(1) refers to
    none. -/
def committeeProcedure : ImplementingAct → Option CommitteeProcedure
  | .art30 => some .advisory
  | .art38 => none
  | .art39 => some .examination

end EuLaw.InternalMarket.WeighingInstruments
