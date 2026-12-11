import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.Accreditation
import EuLawLean.InternalMarket.Standardisation
import EuLawLean.Finance.CrossBorderPayments

/-!
# Regulation (EU) No 305/2011: marketing of construction products (CPR 2011)

Regulation (EU) No 305/2011 of the European Parliament and of the Council of 9 March 2011
laying down harmonised conditions for the marketing of construction products and repealing
Council Directive 89/106/EEC, OJ L 88, 4.4.2011, p. 5, ELI
<http://data.europa.eu/eli/reg/2011/305/oj>, CELEX 32011R0305.

Version used: the consolidated text 02011R0305-20260529, retrieved from CELLAR on 11 December
2026. It includes Commission Delegated Regulations (EU) No 568/2014 (M1, Annex V) and
No 574/2014 (M2, Annex III), Regulation (EU) 2019/1020 (M3), Commission Delegated Regulation
(EU) 2024/2769 (M4, Annex V: system 3+ and the assessment validation body), Regulation (EU)
2024/2748 (M5, emergency procedures, Arts. 2(29), (30), 38a to 38d, 64(2a)) and Regulation (EU)
2024/3110 (M6, deletion of the provisions repealed on 8 January 2026). CELLAR records no
amending act dated after the consolidated version.

## Repeal in stages by Regulation (EU) 2024/3110

Regulation (EU) 2024/3110 of the European Parliament and of the Council of 27 November 2024
laying down harmonised rules for the marketing of construction products and repealing
Regulation (EU) No 305/2011 (OJ L, 2024/3110, 18.12.2024, CELEX 32024R3110). Read in this run:

* Art. 94: Regulation 305/2011 is repealed from 8 January 2026, except Art. 2, Arts. 4 to 9,
  11 to 18, 27, 28, 36 to 40, 47 to 49, 52, 53, 55, 60 to 64 and Annexes III and V, which are
  repealed from 8 January 2040;
* Art. 95(2): notified bodies under 305/2011 are deemed notified under 2024/3110 but must be
  assessed and designated anew by 8 January 2030 at the latest;
* Art. 95(3): harmonised standards listed under Art. 17(5) of 305/2011 and in force on
  8 January 2026 stay valid under 305/2011 until withdrawn or otherwise repealed;
* Art. 95(4): European Assessment Documents listed by 8 January 2026 remain valid until
  9 January 2031; products shall not be placed on the market on the basis of European Technical
  Assessments issued under them after 9 January 2036;
* Art. 95(5): an EAD superseded by a harmonised technical specification of 2024/3110 for the
  same product and intended use is no longer used;
* Art. 95(8): the retained articles of 305/2011 apply only to products covered by the standards
  of Art. 95(3) or the EADs of Art. 95(4);
* Art. 95(9): the obligations of economic operators under 2024/3110 apply to a product family
  one year after the adoption of the implementing act under its Art. 5(8) or 6(1), unless a
  later date is set (voluntary earlier application allowed);
* Art. 95(10): within one year following that date the Commission withdraws the references of
  the 305/2011 standards and EADs covering the same family;
* Art. 96: entry into force on the twentieth day following publication (7 January 2025).

Only this switch is modelled; the substantive rules of Regulation 2024/3110 are not.

Pending proposals were not checked against their text; none is modelled.

## Modelled

* Definitions (Art. 2(1), (2), (18) to (22), (27)), reusing the roles of Regulation (EC)
  No 765/2008 (`EuLaw.InternalMarket.Accreditation.Role`) and its micro-enterprise test
  (Recommendation 2003/361/EC, as encoded in `EuLaw.Finance.CrossBorderPayments`).
* Declaration of performance: when it is required (Art. 4(1)), performance information only in
  it (Art. 4(2)), the presumption of accuracy (Art. 4(3)), the three derogations (Art. 5),
  content (Art. 6(2), (3), (4), (5)), supply (Art. 7).
* CE marking: affixed if and only if a declaration of performance has been drawn up (Art. 8(2)),
  the general principles of Art. 30 of Regulation 765/2008 (Art. 8(1)), the only marking
  attesting declared performance (Art. 8(3)), free movement (Art. 8(4)), affixing rules
  (Art. 9).
* Obligations of economic operators: manufacturers (Art. 11(1), (2)), the 10-year retention
  period, authorised representatives (Art. 12), importers (Art. 13(2), (8)), distributors
  (Art. 14(2)), importers and distributors treated as manufacturers (Art. 15), identification
  of economic operators (Art. 16).
* Harmonised standards: coexistence period (Art. 17(5)), using the European standardisation
  organisations of `EuLaw.InternalMarket.Standardisation` (Art. 17(1)).
* Assessment and verification of constancy of performance: Art. 28(1) and Annex V (systems 1+,
  1, 2+, 3, 3+, 4, the tasks of manufacturers and notified bodies, the four kinds of notified
  body, the effect of a European Technical Assessment under point 1.6).
* Simplified procedures: Appropriate Technical Documentation (Art. 36), micro-enterprises
  (Art. 37), individually manufactured products (Art. 38).
* Emergency procedures (Arts. 38a, 38c(5), (6)).
* Notified bodies: the objection window (Art. 48(5)), certificate decisions (Art. 52(3) to (5))
  and information duties (Art. 53(1)(a)).
* Delegation of power (Arts. 61(1), 63(1)).
* The repeal and transitional provisions of Regulation 2024/3110 (Arts. 94 to 96).

Not modelled: the delegated acts on classes of performance and on website publication
(Arts. 7(3), 27, 60), the content of Arts. 12(2)(b), (c), 13 and 14 other than the checks
listed, the instructions and language duties (Arts. 7(4), 11(3) to (8), 13(3) to (7), (9),
14(1), (3) to (5)), formal objections (Art. 18), notifying authorities and notification
procedure other than Art. 48(5) (Arts. 39, 40, 47, 48(1) to (4), (6), 49), Arts. 38b, 38d, 55,
62, 64, and the instructions of Annex III. The articles deleted by Regulation 2024/3110 (Art. 1,
3, 10, 19 to 26, 29 to 35, 41 to 46, 50, 51, 54, 56 to 59, 65 to 68, Annexes I, II, IV) are not
in the consolidated text and are not modelled.

## Case law

* C-630/16 Anstar (14 December 2017), operative part read: products intended to be fixed into
  concrete before it sets fall within the scope of harmonised standard EN 1090-1:2009+A1:2011 if
  they have a structural function, in the sense that their removal from a structure would
  immediately reduce its resistance (`en1090Covers`).
* C-613/14 James Elliott (27 October 2016), operative part read: it interprets Directive
  89/106/EEC, the predecessor; the Court has jurisdiction to interpret a harmonised standard,
  and a national court need not apply the presumption of fitness for use of the Directive under
  general sales law. It is not relied on for any rule here.
* C-100/13 could not be retrieved from CELLAR in this run and is not cited for any rule.

## Checked figures and rules

* Art. 2(2): a kit is a set of at least two separate components from a single manufacturer.
* Art. 4(1): a declaration of performance is drawn up when a product covered by a harmonised
  standard, or conforming to a European Technical Assessment issued for it, is placed on the
  market.
* Art. 5: the derogation is available only for products covered by a harmonised standard,
  absent Union or national provisions requiring the declaration where they are used, on one of
  three grounds (a), (b), (c).
* Art. 6(3)(c): at least one essential characteristic declared; Art. 6(3)(f): "NPD" for the
  others; Art. 6(3)(g): all characteristics of the European Technical Assessment declared.
* Art. 7(1): one copy per product, a single copy for a batch supplied to a single user;
  Art. 7(2): paper on request; Art. 7(3): website as a derogation from Art. 7(1) and (2).
* Art. 8(2): CE marking affixed to products with a declaration of performance, and not
  otherwise.
* Art. 9(2): CE marking followed by the last two digits of the year of first affixing, the
  manufacturer, the product-type code, the declaration reference, the performance, the
  specification, the notified body number if applicable and the intended use; Art. 9(3):
  affixed before placing on the market.
* Art. 11(2): technical documentation and declaration of performance kept for 10 years after
  placing on the market; the same period in Arts. 7(3), 12(2)(a), 13(8), 16.
* Art. 17(5): a harmonised standard may be used from the beginning of the coexistence period
  and is the only means from its end.
* Annex V: systems 1+ and 1 (notified product certification body), 2+ (notified factory
  production control certification body), 3 (notified laboratory), 3+ (notified assessment
  validation body), 4 (no notified body); audit testing only in system 1+.
* Art. 36(2), Art. 38(2): verification by a notified product certification body in systems 1+
  and 1.
* Art. 37: micro-enterprises, products covered by a harmonised standard, systems 3 and 4; system
  3 may be treated as system 4.
* Art. 48(5): no objection within 2 weeks (accreditation certificate) or 2 months (none).
* Art. 61(1): delegation for 5 years from 24 April 2011, extended for identical periods; report
  6 months before the end. Art. 63(1): objection within 3 months, extended by 3 months.

## Assumptions

* Art. 5 is read literally: the derogation is open to any product covered by a harmonised
  standard, even if a European Technical Assessment has also been issued for it; a product
  covered only by a European Technical Assessment cannot use it.
* Art. 6(3)(e): the characteristics "related to the intended use" that must be declared are
  those for which provisions exist where the product is intended to be made available; this is
  an input.
* Art. 9(1): the packaging or accompanying documents may carry the marking only when affixing
  to the product or to a label is not possible or not warranted.
* Art. 94 of Regulation 2024/3110: Arts. 38a to 38d, inserted by Regulation 2024/2748, are
  within "Articles 36 to 40" and survive until 8 January 2040, as the consolidated text shows.
* Art. 95(3) of Regulation 2024/3110: a product "covered by a harmonised standard" after
  8 January 2026 is covered by a standard listed under Art. 17(5) and in force on that date.
* Art. 95(4) of Regulation 2024/3110: "until 9 January 2031" and "after 9 January 2036" are read
  inclusively of the named day.
* Art. 95(9) of Regulation 2024/3110: "one year after" is computed with calendar months; a later
  date set in the implementing act applies only when it is later.
* Art. 48(5): periods are computed under Regulation 1182/71; the body may act from the day after
  the period ends.
* Annex V, point 1.4: no certificate is named for system 3; the laboratory's assessment is not
  modelled as a certificate.
-/

namespace EuLaw.InternalMarket.ConstructionProducts

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Dates -/

/-- Art. 61(1): the period runs from the entry into force, which follows the publication of
    Regulation 305/2011 in OJ L 88, 4.4.2011. -/
def published : Date := ⟨2011, 4, 4⟩

/-- Art. 61(1): the delegation runs from 24 April 2011, the twentieth day following
    publication. -/
def inForce : Date := entryIntoForce published none

/-- Art. 61(1): the entry into force falls on 24 April 2011. -/
theorem inForce_eq : inForce = ⟨2011, 4, 24⟩ := by decide

/-- Art. 96 of Regulation 2024/3110: publication on 18 December 2024. -/
def r3110Published : Date := ⟨2024, 12, 18⟩

/-- Art. 96 of Regulation 2024/3110: entry into force on the twentieth day following
    publication. -/
def r3110InForce : Date := entryIntoForce r3110Published none

/-- Art. 96 of Regulation 2024/3110: 7 January 2025, the date from which its Arts. 1 to 4 and
    the other listed provisions apply. -/
theorem r3110InForce_eq : r3110InForce = ⟨2025, 1, 7⟩ := by decide

/-- Art. 94 of Regulation 2024/3110: first stage of the repeal, 8 January 2026. -/
def firstRepeal : Date := ⟨2026, 1, 8⟩

/-- Art. 94 of Regulation 2024/3110: final stage of the repeal, 8 January 2040. -/
def finalRepeal : Date := ⟨2040, 1, 8⟩

/-- Art. 95(2) of Regulation 2024/3110: notified bodies re-designated by 8 January 2030. -/
def redesignationDeadline : Date := ⟨2030, 1, 8⟩

/-- Art. 95(4) of Regulation 2024/3110: last day of validity of the listed EADs. -/
def eadValidUntil : Date := ⟨2031, 1, 9⟩

/-- Art. 95(4) of Regulation 2024/3110: last day for placing products on the market on the basis
    of European Technical Assessments issued under the listed EADs. -/
def etaPlacingUntil : Date := ⟨2036, 1, 9⟩

/-- Arts. 94, 95 of Regulation 2024/3110: the dates are in order. -/
theorem transition_dates_ordered :
    r3110InForce < firstRepeal ∧ firstRepeal < redesignationDeadline ∧
      redesignationDeadline < eadValidUntil ∧ eadValidUntil < etaPlacingUntil ∧
      etaPlacingUntil < finalRepeal := by decide

/-! ## Repeal in stages (Art. 94 of Regulation 2024/3110) -/

/-- Art. 94 of Regulation 2024/3110: a provision of Regulation 305/2011. -/
inductive Provision where
  /-- An article, by number (1 to 68). -/
  | art (n : Nat)
  /-- Arts. 38a to 38d, inserted by Regulation 2024/2748. -/
  | emergencyArt
  /-- An annex, by number (I to V). -/
  | annex (n : Nat)
  deriving DecidableEq, Repr

/-- Art. 94 of Regulation 2024/3110: the provisions repealed only on 8 January 2040. -/
def Provision.retained : Provision → Bool
  | .art n => n == 2 || (decide (4 ≤ n) && decide (n ≤ 9)) || (decide (11 ≤ n) && decide (n ≤ 18))
      || n == 27 || n == 28 || (decide (36 ≤ n) && decide (n ≤ 40))
      || (decide (47 ≤ n) && decide (n ≤ 49)) || n == 52 || n == 53 || n == 55
      || (decide (60 ≤ n) && decide (n ≤ 64))
  | .emergencyArt => true
  | .annex n => n == 3 || n == 5

/-- Art. 94 of Regulation 2024/3110: the date of repeal of a provision. -/
def Provision.repealDate (p : Provision) : Date :=
  if p.retained then finalRepeal else firstRepeal

/-- Art. 94 of Regulation 2024/3110: the provision is in force on day `d`. -/
def Provision.inForceOn (p : Provision) (d : Date) : Bool :=
  decide (inForce ≤ d) && decide (d < p.repealDate)

/-- Art. 94 of Regulation 2024/3110: no provision survives 8 January 2040. -/
theorem nothing_after_final (p : Provision) (d : Date) (h : finalRepeal ≤ d) :
    p.inForceOn d = false := by
  unfold Provision.inForceOn Provision.repealDate
  have h1 : ¬ (d.toDays < finalRepeal.toDays) := Nat.not_lt.mpr h
  have h2 : ¬ (d.toDays < firstRepeal.toDays) := by
    have : firstRepeal.toDays < finalRepeal.toDays := by decide
    show ¬ (d.toDays < firstRepeal.toDays)
    have h' : finalRepeal.toDays ≤ d.toDays := h
    omega
  by_cases hr : p.retained = true
  · simp only [hr, ↓reduceIte]
    exact Bool.and_eq_false_iff.mpr (Or.inr (decide_eq_false h1))
  · simp only [hr]
    exact Bool.and_eq_false_iff.mpr (Or.inr (decide_eq_false h2))

/-! ## Applicability after 8 January 2026 (Art. 95 of Regulation 2024/3110) -/

/-- Art. 95(3) to (5), (8) of Regulation 2024/3110: the specification covering a product. -/
structure Coverage where
  /-- Art. 95(3): covered by a harmonised standard listed under Art. 17(5) of 305/2011 and in
      force on 8 January 2026. -/
  coveredByHEN : Bool := true
  /-- Art. 95(3), (10): date from which the reference of that standard is withdrawn, if any. -/
  henWithdrawnOn : Option Date := none
  /-- Art. 95(4): the product conforms to a European Technical Assessment issued under an EAD
      listed under Art. 22 of 305/2011 by 8 January 2026. -/
  conformsToETA : Bool := false
  /-- Art. 95(5): a harmonised technical specification of 2024/3110 covers the same product and
      intended use as the EAD. -/
  eadSuperseded : Bool := false
  deriving DecidableEq, Repr

/-- Art. 95(3) of Regulation 2024/3110: the harmonised standard is still valid on `d`. -/
def Coverage.henValid (c : Coverage) (d : Date) : Bool :=
  c.coveredByHEN && match c.henWithdrawnOn with
    | none => true
    | some w => decide (d < w)

/-- Art. 95(4), (5) of Regulation 2024/3110: the product may be placed on the market on `d` on
    the basis of its European Technical Assessment. -/
def Coverage.etaRoute (c : Coverage) (d : Date) : Bool :=
  c.conformsToETA && !c.eadSuperseded && decide (d ≤ etaPlacingUntil)

/-- Art. 95(8) of Regulation 2024/3110 with Art. 94: the retained provisions of 305/2011 apply
    to the product on `d`. -/
def cpr2011Applies (c : Coverage) (d : Date) : Bool :=
  decide (d < finalRepeal) && (c.henValid d || c.etaRoute d)

/-- Art. 95(4) of Regulation 2024/3110: an EAD listed by 8 January 2026 is valid on `d`. -/
def eadValid (d : Date) : Bool := decide (d ≤ eadValidUntil)

/-- Art. 94 of Regulation 2024/3110: from 8 January 2040 no product is under 305/2011. -/
theorem cpr2011_ends (c : Coverage) (d : Date) (h : finalRepeal ≤ d) :
    cpr2011Applies c d = false := by
  unfold cpr2011Applies
  have h1 : ¬ (d.toDays < finalRepeal.toDays) := Nat.not_lt.mpr h
  exact Bool.and_eq_false_iff.mpr (Or.inl (decide_eq_false h1))

/-- Art. 95(4) of Regulation 2024/3110: after 9 January 2036 the ETA route is closed. -/
theorem eta_route_closed (c : Coverage) (d : Date) (h : etaPlacingUntil < d) :
    c.etaRoute d = false := by
  unfold Coverage.etaRoute
  have h1 : ¬ (d.toDays ≤ etaPlacingUntil.toDays) := Nat.not_le.mpr h
  exact Bool.and_eq_false_iff.mpr (Or.inr (decide_eq_false h1))

/-- Art. 95(3) of Regulation 2024/3110: once the reference is withdrawn the standard no longer
    serves. -/
theorem withdrawn_hen_invalid (c : Coverage) (w d : Date) (hw : c.henWithdrawnOn = some w)
    (h : w ≤ d) : c.henValid d = false := by
  unfold Coverage.henValid
  rw [hw]
  have h1 : ¬ (d.toDays < w.toDays) := Nat.not_lt.mpr h
  exact Bool.and_eq_false_iff.mpr (Or.inr (decide_eq_false h1))

/-- Art. 95(9) of Regulation 2024/3110: the obligations of 2024/3110 apply to a product family
    one year after the implementing act, or from a later date set in it. -/
def newRulesApplyFrom (actAdopted : Date) : Option Date → Date
  | none => actAdopted.addMonths 12
  | some l => if actAdopted.addMonths 12 ≤ l then l else actAdopted.addMonths 12

/-- Art. 95(10) of Regulation 2024/3110: the Commission withdraws the old references within one
    year following that date. -/
def withdrawalDeadline (actAdopted : Date) (later : Option Date) : Date :=
  (newRulesApplyFrom actAdopted later).addMonths 12

/-- Art. 95(9) of Regulation 2024/3110: never earlier than one year after adoption. -/
theorem newRules_not_before_year (a : Date) (l : Option Date) :
    a.addMonths 12 ≤ newRulesApplyFrom a l := by
  cases l with
  | none => exact Nat.le_refl _
  | some x =>
    show a.addMonths 12 ≤ (if a.addMonths 12 ≤ x then x else a.addMonths 12)
    split
    · assumption
    · exact Nat.le_refl _

/-- Art. 95(9), (10) of Regulation 2024/3110: the withdrawal deadline does not precede the date
    of application of the new rules. -/
theorem application_before_withdrawal (a : Date) (l : Option Date)
    (hv : (newRulesApplyFrom a l).Valid) :
    newRulesApplyFrom a l ≤ withdrawalDeadline a l :=
  Date.toDays_le_addMonths hv 12

/-! ## Definitions (Art. 2) -/

/-- Art. 2(1), (2): the facts about a product. -/
structure Product where
  /-- Art. 2(1): produced and placed on the market for incorporation in a permanent manner in
      construction works. -/
  permanentIncorporation : Bool := true
  /-- Art. 2(1): its performance has an effect on the performance of the works with respect to
      the basic requirements for construction works. -/
  affectsWorks : Bool := true
  /-- Art. 2(2): number of separate components placed on the market as a set. -/
  components : Nat := 1
  /-- Art. 2(2): placed on the market by a single manufacturer. -/
  singleManufacturer : Bool := true
  deriving DecidableEq, Repr

/-- Art. 2(1): construction product. -/
def Product.isConstructionProduct (p : Product) : Bool :=
  p.permanentIncorporation && p.affectsWorks

/-- Art. 2(2): kit, a construction product from a single manufacturer as a set of at least two
    separate components. -/
def Product.isKit (p : Product) : Bool :=
  p.isConstructionProduct && p.singleManufacturer && decide (2 ≤ p.components)

/-- Art. 2(18) to (22): the roles, as in Regulation (EC) No 765/2008. -/
abbrev Role := EuLaw.InternalMarket.Accreditation.Role

/-- Art. 2(27): micro-enterprise within Recommendation 2003/361/EC (staff, turnover and balance
    sheet in cents), reusing `EuLaw.Finance.CrossBorderPayments.isMicroEnterprise`. -/
def isMicroEnterprise (staff turnoverCents balanceSheetCents : Nat) : Bool :=
  EuLaw.Finance.CrossBorderPayments.isMicroEnterprise staff turnoverCents balanceSheetCents

/-! ## Assessment and verification of constancy of performance (Art. 28, Annex V) -/

/-- Annex V, point 1: the systems of assessment and verification of constancy of performance
    (system 3+ inserted by Delegated Regulation 2024/2769). -/
inductive AVCPSystem where
  /-- Annex V, point 1.1. -/
  | s1plus
  /-- Annex V, point 1.2. -/
  | s1
  /-- Annex V, point 1.3. -/
  | s2plus
  /-- Annex V, point 1.4. -/
  | s3
  /-- Annex V, point 1.4a. -/
  | s3plus
  /-- Annex V, point 1.5. -/
  | s4
  deriving DecidableEq, Repr

/-- Annex V, point 1: all systems. -/
def AVCPSystem.all : List AVCPSystem := [.s1plus, .s1, .s2plus, .s3, .s3plus, .s4]

/-- Annex V, point 2: the kinds of notified body. -/
inductive NotifiedBodyKind where
  /-- Point 2(1): product certification body. -/
  | productCertification
  /-- Point 2(2): factory production control certification body. -/
  | fpcCertification
  /-- Point 2(3): laboratory. -/
  | laboratory
  /-- Point 2(4): assessment validation body. -/
  | assessmentValidation
  deriving DecidableEq, Repr

/-- Annex V, points 1.1 to 1.5: the notified body involved in each system, if any. -/
def AVCPSystem.notifiedBody : AVCPSystem → Option NotifiedBodyKind
  | .s1plus | .s1 => some .productCertification
  | .s2plus => some .fpcCertification
  | .s3 => some .laboratory
  | .s3plus => some .assessmentValidation
  | .s4 => none

/-- Annex V: a notified body is involved. -/
def AVCPSystem.involvesNotifiedBody (s : AVCPSystem) : Bool := s.notifiedBody.isSome

/-- Annex V, point 1: the tasks of the assessment and verification. -/
inductive Task where
  /-- Factory production control. -/
  | fpc
  /-- Testing of samples taken at the plant by the manufacturer under the test plan. -/
  | sampleTesting
  /-- Assessment of the performance of the product. -/
  | performanceAssessment
  /-- Initial inspection of the manufacturing plant (and of factory production control). -/
  | initialInspection
  /-- Continuing surveillance, assessment and evaluation of factory production control. -/
  | continuingSurveillance
  /-- Audit testing of samples taken by the notified body. -/
  | auditTesting
  /-- Point 1.4a(b)(i) to (iv): validation of input values, the assessment, the process and the
      software. -/
  | validation
  deriving DecidableEq, Repr

/-- Annex V, points 1.1(a) to 1.5(a): tasks of the manufacturer. -/
def manufacturerTasks : AVCPSystem → List Task
  | .s1plus | .s1 => [.fpc, .sampleTesting]
  | .s2plus => [.performanceAssessment, .fpc, .sampleTesting]
  | .s3 => [.fpc]
  | .s3plus => [.performanceAssessment, .fpc]
  | .s4 => [.performanceAssessment, .fpc]

/-- Annex V, points 1.1(b) to 1.5(b): tasks of the notified body. -/
def bodyTasks : AVCPSystem → List Task
  | .s1plus => [.performanceAssessment, .initialInspection, .continuingSurveillance, .auditTesting]
  | .s1 => [.performanceAssessment, .initialInspection, .continuingSurveillance]
  | .s2plus => [.initialInspection, .continuingSurveillance]
  | .s3 => [.performanceAssessment]
  | .s3plus => [.validation, .initialInspection]
  | .s4 => []

/-- Annex V, point 1.6: where a European Technical Assessment has been issued, it is the
    assessment of performance and nobody repeats that task. -/
def withETA (eta : Bool) (ts : List Task) : List Task :=
  if eta then ts.filter (· != .performanceAssessment) else ts

/-- Annex V, point 1: the document the notified body decides on. -/
inductive Deliverable where
  /-- Points 1.1(b), 1.2(b): certificate of constancy of performance. -/
  | constancyCertificate
  /-- Point 1.3(b): certificate of conformity of the factory production control. -/
  | fpcCertificate
  /-- Point 1.4a(b): validation report of constancy of performance. -/
  | validationReport
  deriving DecidableEq, Repr

/-- Annex V, point 1: the certificate or report of each system (none named for 3 and 4). -/
def AVCPSystem.deliverable : AVCPSystem → Option Deliverable
  | .s1plus | .s1 => some .constancyCertificate
  | .s2plus => some .fpcCertificate
  | .s3plus => some .validationReport
  | .s3 | .s4 => none

/-- Annex V, point 1.5(b): only system 4 needs no notified body. -/
theorem no_body_iff_s4 (s : AVCPSystem) : s.involvesNotifiedBody = false ↔ s = .s4 := by
  cases s <;> decide

/-- Annex V, point 1: the manufacturer always carries out factory production control. -/
theorem fpc_always (s : AVCPSystem) : Task.fpc ∈ manufacturerTasks s := by
  cases s <;> decide

/-- Annex V, points 1.1(b)(iv), 1.2(b): audit testing only in system 1+. -/
theorem audit_only_1plus (s : AVCPSystem) : Task.auditTesting ∈ bodyTasks s ↔ s = .s1plus := by
  cases s <;> decide

/-- Annex V, points 1.1, 1.2: system 1+ includes every task of the body under system 1. -/
theorem s1_within_s1plus : (bodyTasks .s1).all (· ∈ bodyTasks .s1plus) = true := by decide

/-- Annex V, points 1.3, 1.4: counterexample, the systems are not ordered by the body's tasks:
    under 2+ it inspects the plant, under 3 it assesses performance. -/
theorem s2plus_s3_incomparable :
    (bodyTasks .s2plus).all (· ∈ bodyTasks .s3) = false ∧
      (bodyTasks .s3).all (· ∈ bodyTasks .s2plus) = false := by decide

/-- Annex V, point 1: the performance is assessed exactly once, by the manufacturer or by the
    body, in every system except 3+, where the body validates the manufacturer's assessment. -/
theorem assessment_once (s : AVCPSystem) :
    ((manufacturerTasks s).count .performanceAssessment +
      (bodyTasks s).count .performanceAssessment) = 1 := by
  cases s <;> decide

/-- Annex V, point 1.6: with a European Technical Assessment the notified laboratory of system 3
    has no task left. -/
theorem s3_eta_no_lab_task : withETA true (bodyTasks .s3) = [] := by decide

/-- Annex V, point 1.6: the European Technical Assessment does not remove factory production
    control or the body's inspection tasks. -/
theorem eta_keeps_fpc (s : AVCPSystem) : Task.fpc ∈ withETA true (manufacturerTasks s) := by
  cases s <;> decide

/-! ## Declaration of performance (Arts. 4 and 5) -/

/-- Art. 5(a) to (c): the grounds for refraining from a declaration of performance. -/
inductive Art5Ground where
  /-- Art. 5(a): individually manufactured or custom-made, single identified work. -/
  | customMade
  /-- Art. 5(b): manufactured on the construction site. -/
  | onSite
  /-- Art. 5(c): traditional or heritage manufacture for protected works. -/
  | heritage
  deriving DecidableEq, Repr

/-- Art. 5: the facts relevant to the derogation (qualitative conditions as inputs). -/
structure Art5Facts where
  /-- Art. 5(a): individually manufactured or custom-made in a non-series process. -/
  nonSeries : Bool := false
  /-- Art. 5(a): in response to a specific order. -/
  specificOrder : Bool := false
  /-- Art. 5(a): installed in a single identified construction work. -/
  singleWork : Bool := false
  /-- Art. 5(a): by a manufacturer responsible for the safe incorporation of the product. -/
  responsibleForIncorporation : Bool := false
  /-- Art. 5(b): manufactured on the construction site for incorporation in those works. -/
  onSite : Bool := false
  /-- Art. 5(c): traditional or heritage-conservation manufacture in a non-industrial process. -/
  traditional : Bool := false
  /-- Art. 5(c): for renovating works officially protected. -/
  protectedWorks : Bool := false
  /-- Art. 5(a) to (c): in compliance with the applicable national rules (and, for (a) and (b),
      under the responsibility of those designated for the safe execution of the works). -/
  nationalRules : Bool := true
  deriving DecidableEq, Repr

/-- Art. 5(a) to (c): the grounds met. -/
def Art5Facts.grounds (f : Art5Facts) : List Art5Ground :=
  if !f.nationalRules then [] else
    (if f.nonSeries && f.specificOrder && f.singleWork && f.responsibleForIncorporation
      then [.customMade] else []) ++
    (if f.onSite then [.onSite] else []) ++
    (if f.traditional && f.protectedWorks then [.heritage] else [])

/-- Arts. 4 and 5: placing a product on the market. -/
structure Placing where
  /-- Art. 4(1): covered by a harmonised standard. -/
  coveredByHEN : Bool := true
  /-- Art. 4(1): conforms to a European Technical Assessment issued for it. -/
  etaIssued : Bool := false
  /-- Art. 5: Union or national provisions require the declaration of essential
      characteristics where the product is intended to be used. -/
  declarationRequiredWhereUsed : Bool := false
  /-- Art. 5: the facts for the derogation. -/
  facts : Art5Facts := {}
  /-- Art. 5: the manufacturer chooses to refrain ("may refrain"). -/
  refrains : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(1): the product falls under the duty to draw up a declaration of performance. -/
def Placing.triggered (p : Placing) : Bool := p.coveredByHEN || p.etaIssued

/-- Art. 5: the derogation is available. -/
def Placing.derogationAvailable (p : Placing) : Bool :=
  p.coveredByHEN && !p.declarationRequiredWhereUsed && !p.facts.grounds.isEmpty

/-- Arts. 4(1) and 5: a declaration of performance must be drawn up. -/
def Placing.dopRequired (p : Placing) : Bool :=
  p.triggered && !(p.derogationAvailable && p.refrains)

/-- Art. 4(2): information about performance in relation to essential characteristics may be
    given only if included in the declaration, except where none was drawn up under Art. 5. -/
def Placing.mayGivePerformanceInfo (p : Placing) (dopDrawnUp includedInDoP : Bool) : Bool :=
  !p.triggered || includedInDoP || (!dopDrawnUp && p.derogationAvailable)

/-- Art. 4(3): Member States presume the declaration accurate and reliable absent objective
    indications to the contrary. -/
def presumedAccurate (objectiveContraryIndications : Bool) : Bool := !objectiveContraryIndications

/-- Art. 4(1): without a harmonised standard or a European Technical Assessment no declaration
    is required. -/
theorem no_spec_no_dop (p : Placing) (h1 : p.coveredByHEN = false) (h2 : p.etaIssued = false) :
    p.dopRequired = false := by
  simp [Placing.dopRequired, Placing.triggered, h1, h2]

/-- Art. 5: a product covered only by a European Technical Assessment cannot use the
    derogation. -/
theorem eta_only_no_derogation (p : Placing) (h1 : p.coveredByHEN = false)
    (h2 : p.etaIssued = true) : p.dopRequired = true := by
  simp [Placing.dopRequired, Placing.triggered, Placing.derogationAvailable, h1, h2]

/-- Art. 5: a Union or national provision requiring the declaration where the product is used
    excludes the derogation. -/
theorem requirement_blocks_derogation (p : Placing) (h : p.declarationRequiredWhereUsed = true) :
    p.dopRequired = p.triggered := by
  simp [Placing.dopRequired, Placing.derogationAvailable, h]

/-- Art. 5(a) to (c): without compliance with national rules there is no ground. -/
theorem no_ground_without_national_rules (f : Art5Facts) (h : f.nationalRules = false) :
    f.grounds = [] := by
  simp [Art5Facts.grounds, h]

/-- Art. 5(b): non-vacuity, a product made on site may be placed without a declaration. -/
theorem onSite_witness :
    ∃ p : Placing, p.triggered = true ∧ p.dopRequired = false :=
  ⟨{ facts := { onSite := true }, refrains := true }, by decide⟩

/-! ## Content and supply of the declaration (Arts. 6 and 7) -/

/-- Art. 2(5), Art. 6(3)(d), (f): a declared performance. -/
inductive Performance where
  /-- Art. 2(6): a level (numerical value, here scaled to a natural number). -/
  | level (v : Nat)
  /-- Art. 2(7): a class. -/
  | cls (name : String)
  /-- Art. 2(5): a description. -/
  | description (text : String)
  /-- Art. 6(3)(f): "NPD", no performance determined. -/
  | npd
  deriving DecidableEq, Repr

/-- Art. 6(3)(f): a performance is declared unless it is "NPD". -/
def Performance.declared : Performance → Bool
  | .npd => false
  | _ => true

/-- Art. 6(3)(b): an essential characteristic listed in the declaration. -/
structure Characteristic where
  /-- Name of the characteristic. -/
  name : String
  /-- Art. 6(3)(d), (f): its declared performance or "NPD". -/
  performance : Performance := .npd
  /-- Art. 6(3)(e): provisions exist for it where the product is to be made available. -/
  requiredWhereMadeAvailable : Bool := false
  /-- Art. 6(3)(g): it is contained in the European Technical Assessment. -/
  inETA : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6: a declaration of performance. -/
structure Declaration where
  /-- Art. 6(2)(a): reference of the product-type. -/
  productType : String
  /-- Art. 6(2)(b): system or systems under Annex V. -/
  systems : List AVCPSystem
  /-- Art. 6(2)(c): reference and date of the harmonised standard or ETA used. -/
  specification : String
  /-- Art. 6(2)(d): Specific Technical Documentation used, where applicable. -/
  std : Option String := none
  /-- Art. 6(3)(a): intended use or uses. -/
  intendedUses : List String
  /-- Art. 6(3)(b): the essential characteristics. -/
  characteristics : List Characteristic
  /-- Art. 6(3)(g): a European Technical Assessment has been issued for the product. -/
  etaIssued : Bool := false
  /-- Art. 6(4): drawn up using the model of Annex III. -/
  annexIIIModel : Bool := true
  /-- Art. 6(5): REACH Art. 31 or 33 information supplied with it. -/
  reachInfo : Bool := true
  deriving Repr

/-- Art. 6(2) to (5): the declaration has the required content. -/
def Declaration.valid (d : Declaration) : Bool :=
  d.productType != "" && !d.systems.isEmpty && d.specification != "" &&
    !d.intendedUses.isEmpty &&
    d.characteristics.any (·.performance.declared) &&
    d.characteristics.all (fun c => !c.requiredWhereMadeAvailable || c.performance.declared) &&
    (!d.etaIssued || d.characteristics.all (fun c => !c.inETA || c.performance.declared)) &&
    d.annexIIIModel && d.reachInfo

/-- Art. 6(3)(c): a declaration with "NPD" for every characteristic is not valid. -/
theorem all_npd_invalid (d : Declaration)
    (h : d.characteristics.all (fun c => c.performance == .npd) = true) : d.valid = false := by
  have hany : d.characteristics.any (·.performance.declared) = false := by
    rw [List.all_eq_true] at h
    rw [List.any_eq_false]
    intro c hc
    have := h c hc
    simp only [beq_iff_eq] at this
    simp [this, Performance.declared]
  simp [Declaration.valid, hany]

/-- Art. 7(1): copies of the declaration to supply for `units` products, a single copy for a
    batch supplied to a single user. -/
def copiesToSupply (units : Nat) (batchToSingleUser : Bool) : Nat :=
  if units = 0 then 0 else if batchToSingleUser then 1 else units

/-- Art. 7: how the declaration was supplied. -/
structure Supply where
  /-- Art. 7(1): products made available. -/
  units : Nat
  /-- Art. 7(1): a batch of the same product supplied to a single user. -/
  batchToSingleUser : Bool := false
  /-- Art. 7(1): copies supplied on paper or electronically. -/
  copies : Nat
  /-- Art. 7(2): the recipient requested paper. -/
  paperRequested : Bool := false
  /-- Art. 7(2): a paper copy was supplied. -/
  paperSupplied : Bool := false
  /-- Art. 7(3): made available on a website under the delegated act conditions. -/
  website : Bool := false
  /-- Art. 7(4): in the language or languages required where made available. -/
  language : Bool := true
  deriving DecidableEq, Repr

/-- Art. 7(1) to (4): the declaration has been supplied correctly. -/
def Supply.compliant (s : Supply) : Bool :=
  s.language && (s.website ||
    (decide (copiesToSupply s.units s.batchToSingleUser ≤ s.copies) &&
      (!s.paperRequested || s.paperSupplied)))

/-- Art. 7(3): a website publication derogates from the paper copy on request. -/
theorem website_no_paper (s : Supply) (hw : s.website = true) (hl : s.language = true) :
    s.compliant = true := by
  simp [Supply.compliant, hw, hl]

/-- Art. 7(1): never more copies than products. -/
theorem copies_le_units (u : Nat) (b : Bool) : copiesToSupply u b ≤ u := by
  unfold copiesToSupply
  split
  · omega
  · split <;> omega

/-! ## CE marking (Arts. 8 and 9) -/

/-- Art. 9(1): where the CE marking is affixed. -/
inductive Placement where
  /-- On the product. -/
  | product
  /-- On a label attached to it. -/
  | label
  /-- On the packaging. -/
  | packaging
  /-- On the accompanying documents. -/
  | documents
  deriving DecidableEq, Repr

/-- Art. 9(2): the particulars following the CE marking. -/
structure Particulars where
  /-- Last two digits of the year of first affixing. -/
  year : Bool := true
  /-- Name and registered address, or identifying mark, of the manufacturer. -/
  manufacturer : Bool := true
  /-- Unique identification code of the product-type. -/
  productTypeCode : Bool := true
  /-- Reference number of the declaration of performance. -/
  dopReference : Bool := true
  /-- Level or class of the performance declared. -/
  performance : Bool := true
  /-- Reference to the harmonised technical specification applied. -/
  specification : Bool := true
  /-- Intended use as laid down in the specification. -/
  intendedUse : Bool := true
  deriving DecidableEq, Repr

/-- Art. 9(2): all particulars present. -/
def Particulars.complete (p : Particulars) : Bool :=
  p.year && p.manufacturer && p.productTypeCode && p.dopReference && p.performance &&
    p.specification && p.intendedUse

/-- Arts. 8 and 9: an affixing of the CE marking to a construction product. -/
structure CEMarking where
  /-- Art. 8(2): the manufacturer has drawn up a declaration of performance under Arts. 4
      and 6. -/
  dopDrawnUp : Bool := true
  /-- Art. 8(1): the affixing as seen by Art. 30 of Regulation 765/2008 and its Annex II. -/
  general : EuLaw.InternalMarket.Accreditation.CEAffixing := {}
  /-- Art. 9(3): affixed before the product is placed on the market. -/
  beforePlacing : Bool := true
  /-- Art. 9(1): where it is affixed. -/
  placement : Placement := .product
  /-- Art. 9(1): affixing on the product or a label is possible and warranted. -/
  productOrLabelPossible : Bool := true
  /-- Art. 9(1): visible, legible and indelible. -/
  visibleLegibleIndelible : Bool := true
  /-- Art. 9(2): the particulars. -/
  particulars : Particulars := {}
  /-- Art. 6(2)(b): the systems applied. -/
  systems : List AVCPSystem := [.s4]
  /-- Art. 9(2): identification number of the notified body, if any. -/
  notifiedBodyNumber : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 9(1): the placement is allowed. -/
def CEMarking.placementOK (m : CEMarking) : Bool :=
  match m.placement with
  | .product | .label => m.productOrLabelPossible
  | .packaging | .documents => !m.productOrLabelPossible

/-- Art. 9(2): the notified body number is required when a system involves a notified body. -/
def CEMarking.needsBodyNumber (m : CEMarking) : Bool :=
  m.systems.any AVCPSystem.involvesNotifiedBody

/-- Arts. 8(1), (2) and 9: the CE marking is lawfully affixed. -/
def CEMarking.lawful (m : CEMarking) : Bool :=
  m.dopDrawnUp && (m.general.lawful && (m.beforePlacing && (m.placementOK &&
    (m.visibleLegibleIndelible && (m.particulars.complete &&
      (!m.needsBodyNumber || m.notifiedBodyNumber.isSome))))))

/-- Art. 8(2): the CE marking is affixed if and only if a declaration of performance has been
    drawn up. -/
def ceToBeAffixed (dopDrawnUp : Bool) : Bool := dopDrawnUp

/-- Art. 8(2), second subparagraph: CE marking requires a declaration of performance. -/
theorem ce_requires_dop (m : CEMarking) (h : m.lawful = true) : m.dopDrawnUp = true := by
  simp only [CEMarking.lawful, Bool.and_eq_true] at h
  exact h.1

/-- Art. 8(1): a lawful CE marking under this Regulation also respects Art. 30 of Regulation
    765/2008. -/
theorem ce_respects_765 (m : CEMarking) (h : m.lawful = true) : m.general.lawful = true := by
  simp only [CEMarking.lawful, Bool.and_eq_true] at h
  exact h.2.1

/-- Art. 8(1) with Art. 30(1) of Regulation 765/2008: only the manufacturer or the authorised
    representative affixes it. -/
theorem ce_affixer (m : CEMarking) (h : m.lawful = true) :
    m.general.affixedBy = .manufacturer ∨ m.general.affixedBy = .authorisedRepresentative :=
  EuLaw.InternalMarket.Accreditation.ce_affixer m.general (ce_respects_765 m h)

/-- Arts. 4(1), 5 and 8(2): a product whose manufacturer refrains under Art. 5 cannot bear the
    CE marking. -/
theorem art5_no_ce (m : CEMarking) (hd : m.dopDrawnUp = false) : m.lawful = false := by
  simp [CEMarking.lawful, hd]

/-- Art. 9(2): with a system involving a notified body its number must follow the marking. -/
theorem body_number_needed (m : CEMarking) (h : m.lawful = true)
    (hs : m.needsBodyNumber = true) : m.notifiedBodyNumber.isSome = true := by
  simp only [CEMarking.lawful, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true'] at h
  rcases h.2.2.2.2.2.2 with h' | h'
  · rw [hs] at h'; exact absurd h' (by decide)
  · exact h'

/-- Arts. 8, 9: non-vacuity, the default marking is lawful. -/
theorem ce_witness : ({} : CEMarking).lawful = true := by decide

/-- Art. 8(3): a Member State may refer to a marking other than CE for declared performance in
    relation to essential characteristics only if no harmonised standard or ETA covers them. -/
def nationalMarkingAllowed (coveredByHENorETA : Bool) : Bool := !coveredByHENorETA

/-- Art. 8(4): a Member State may prohibit or impede a CE-marked product only where the declared
    performances do not correspond to its requirements for that use. -/
def mayImpede (ceMarked performancesMeetRequirements : Bool) : Bool :=
  !(ceMarked && performancesMeetRequirements)

/-! ## Economic operators (Arts. 11 to 16) -/

/-- Art. 11(2): retention period in years (amendable by delegated act for families). -/
def retentionYears : Nat := 10

/-- Art. 11(2): end of the retention period of the technical documentation and the declaration
    of performance. -/
def retentionEnd (placed : Date) (years : Nat := retentionYears) : Date :=
  placed.addMonths (12 * years)

/-- Art. 11(2): the retention period ends after the placing on the market. -/
theorem placed_le_retentionEnd {placed : Date} (h : placed.Valid) (years : Nat) :
    placed ≤ retentionEnd placed years :=
  Date.toDays_le_addMonths h _

/-- Art. 11(2): a later placing never shortens the retention period. -/
theorem retentionEnd_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) (y : Nat) :
    retentionEnd a y ≤ retentionEnd b y :=
  Date.addMonths_mono ha hb h _

/-- Art. 11(2), Art. 12(2)(a), Art. 13(8): who keeps the declaration of performance for the
    period of Art. 11(2). -/
def keepsDoP : Role → Bool
  | .manufacturer | .authorisedRepresentative | .importer => true
  | _ => false

/-- Art. 16: every economic operator identifies its suppliers and customers for the period of
    Art. 11(2). -/
def mustIdentifyChain (r : Role) : Bool := r.isEconomicOperator

/-- Arts. 13(8), 16: distributors keep no declaration but must still identify the chain. -/
theorem distributor_identifies_only : keepsDoP .distributor = false ∧
    mustIdentifyChain .distributor = true := by decide

/-- Art. 12: the mandate of an authorised representative. -/
structure Mandate where
  /-- Art. 12(1): in writing. -/
  written : Bool := true
  /-- Art. 12(1): drawing up the technical documentation (not allowed). -/
  technicalDocumentation : Bool := false
  /-- Art. 12(2)(a): keeping the declaration and documentation for the Art. 11(2) period. -/
  keepDocuments : Bool := true
  /-- Art. 12(2)(b): providing information on reasoned request. -/
  provideInformation : Bool := true
  /-- Art. 12(2)(c): cooperating with authorities. -/
  cooperate : Bool := true
  deriving DecidableEq, Repr

/-- Art. 12(1), (2): the mandate is lawful. -/
def Mandate.lawful (m : Mandate) : Bool :=
  m.written && !m.technicalDocumentation && m.keepDocuments && m.provideInformation && m.cooperate

/-- Art. 15: an importer or distributor is treated as a manufacturer when it places a product
    under its own name or trademark or modifies it so that conformity may be affected. -/
def treatedAsManufacturer (r : Role) (ownName modifies : Bool) : Bool :=
  r == .manufacturer || ((r == .importer || r == .distributor) && (ownName || modifies))

/-- Art. 15: an authorised representative is never turned into a manufacturer. -/
theorem representative_not_manufacturer (o m : Bool) :
    treatedAsManufacturer .authorisedRepresentative o m = false := by
  cases o <;> cases m <;> decide

/-- Art. 13(2): the checks an importer makes before placing a product on the market. -/
structure ImporterChecks where
  /-- The assessment and verification of constancy of performance has been carried out. -/
  avcpDone : Bool := true
  /-- The technical documentation and the declaration of performance have been drawn up. -/
  documentation : Bool := true
  /-- The product bears the CE marking where required. -/
  ceWhereRequired : Bool := true
  /-- The required documents accompany it. -/
  documents : Bool := true
  /-- Art. 11(4), (5): identification and manufacturer contact. -/
  identification : Bool := true
  /-- Second subparagraph: the importer believes the product does not conform. -/
  suspectsNonConformity : Bool := false
  deriving DecidableEq, Repr

/-- Art. 13(2): the importer may place the product on the market. -/
def ImporterChecks.mayPlace (c : ImporterChecks) : Bool :=
  c.avcpDone && c.documentation && c.ceWhereRequired && c.documents && c.identification &&
    !c.suspectsNonConformity

/-- Art. 14(2): the distributor may make the product available (CE where required, documents,
    instructions, Arts. 11(4), (5), 13(3), and no suspicion of non-conformity). -/
def distributorMayMakeAvailable (ceWhereRequired documents instructions identification
    suspects : Bool) : Bool :=
  ceWhereRequired && documents && instructions && identification && !suspects

/-! ## Harmonised standards (Art. 17) -/

/-- Art. 17(1): harmonised standards are established by the European standardisation
    organisations (Annex I to Directive 98/34, now Regulation 1025/2012). -/
def mayEstablishHEN (_e : EuLaw.InternalMarket.Standardisation.ESO) : Bool := true

/-- Art. 17(5): the basis of a declaration of performance. -/
inductive DoPBasis where
  /-- The harmonised standard. -/
  | harmonisedStandard
  /-- A conflicting national standard or provision it supersedes. -/
  | nationalStandard
  deriving DecidableEq, Repr

/-- Art. 17(5): the basis may be used on `d`, given the coexistence period. -/
def basisAllowed (b : DoPBasis) (coexStart coexEnd d : Date) : Bool :=
  match b with
  | .harmonisedStandard => decide (coexStart ≤ d)
  | .nationalStandard => decide (d < coexEnd)

/-- Art. 17(5): after the coexistence period the harmonised standard is the only means. -/
theorem only_hen_after_coexistence (s e d : Date) (h : e ≤ d) :
    basisAllowed .nationalStandard s e d = false := by
  simp only [basisAllowed]
  exact decide_eq_false (Nat.not_lt.mpr h)

/-- Art. 17(5): during the coexistence period both bases may be used. -/
theorem both_during_coexistence (s e d : Date) (h1 : s ≤ d) (h2 : d < e) :
    basisAllowed .harmonisedStandard s e d = true ∧ basisAllowed .nationalStandard s e d = true :=
  ⟨decide_eq_true h1, decide_eq_true h2⟩

/-- C-630/16 Anstar, operative part: products fixed into concrete before it sets fall within
    EN 1090-1:2009+A1:2011 if they have a structural function (removal would immediately reduce
    the resistance of the structure); otherwise the ruling does not decide (`none`). -/
def en1090Covers (fixedIntoFreshConcrete structuralFunction : Bool) : Option Bool :=
  if fixedIntoFreshConcrete && structuralFunction then some true else none

/-! ## Simplified procedures (Arts. 36 to 38) -/

/-- Art. 36(1)(a) to (c): grounds for Appropriate Technical Documentation. -/
inductive ATDGround where
  /-- Art. 36(1)(a): deemed to achieve the performance without (further) testing. -/
  | withoutTesting
  /-- Art. 36(1)(b): same product-type as another manufacturer's tested product. -/
  | sharedResults
  /-- Art. 36(1)(c): a system of components assembled following the provider's instructions. -/
  | systemOfComponents
  deriving DecidableEq, Repr

/-- Art. 36: use of Appropriate Technical Documentation. -/
structure ATDUse where
  /-- The ground relied on. -/
  ground : ATDGround
  /-- Art. 36(1)(b): covered by a harmonised standard. -/
  coveredByHEN : Bool := true
  /-- Art. 36(1)(c): covered by a harmonised technical specification. -/
  coveredByHTS : Bool := true
  /-- Art. 36(1)(a): conditions set in the specification or a Commission decision are met. -/
  conditionsMet : Bool := true
  /-- Art. 36(1)(b), (c): the other product or system was tested under the specification. -/
  otherTested : Bool := true
  /-- Art. 36(1)(b), (c): authorisation of the other manufacturer or system provider. -/
  authorisation : Bool := true
  /-- Art. 36(1)(c): assembled duly following the provider's precise instructions. -/
  followsInstructions : Bool := true
  /-- Art. 36(2): the system applicable to the family. -/
  system : AVCPSystem := .s4
  /-- Art. 36(2): verified by a notified product certification body. -/
  verified : Bool := false
  deriving DecidableEq, Repr

/-- Art. 36(1): the ground is met. -/
def ATDUse.groundMet (u : ATDUse) : Bool :=
  match u.ground with
  | .withoutTesting => u.conditionsMet
  | .sharedResults => u.coveredByHEN && u.otherTested && u.authorisation
  | .systemOfComponents => u.coveredByHTS && u.otherTested && u.authorisation &&
      u.followsInstructions

/-- Art. 36(2), Art. 38(2): systems 1+ and 1 need verification by a notified product
    certification body. -/
def needsVerification (s : AVCPSystem) : Bool := s == .s1plus || s == .s1

/-- Art. 36: the Appropriate Technical Documentation may replace type-testing. -/
def ATDUse.lawful (u : ATDUse) : Bool :=
  u.groundMet && (!needsVerification u.system || u.verified)

/-- Art. 36(2), Annex V point 2(1): the verifier is the body of the system itself. -/
theorem verifier_is_product_certifier (s : AVCPSystem) (h : needsVerification s = true) :
    s.notifiedBody = some .productCertification := by
  cases s <;> simp_all [needsVerification, AVCPSystem.notifiedBody]

/-- Art. 36(1)(b): test results of another manufacturer cannot be used without its
    authorisation. -/
theorem shared_needs_authorisation (u : ATDUse) (hg : u.ground = .sharedResults)
    (ha : u.authorisation = false) : u.lawful = false := by
  simp [ATDUse.lawful, ATDUse.groundMet, hg, ha]

/-- Art. 37: the simplified procedure is open to micro-enterprises for products covered by a
    harmonised standard under systems 3 and 4. -/
def art37Available (micro coveredByHEN : Bool) (s : AVCPSystem) : Bool :=
  micro && coveredByHEN && (s == .s3 || s == .s4)

/-- Art. 37: the procedure is used lawfully, with Specific Technical Documentation and a
    demonstration of equivalence. -/
def art37Lawful (micro coveredByHEN : Bool) (s : AVCPSystem) (std equivalence : Bool) : Bool :=
  art37Available micro coveredByHEN s && std && equivalence

/-- Art. 37, second sentence: system 3 may be treated as system 4. -/
def effectiveSystem (micro coveredByHEN treatAs4 : Bool) (s : AVCPSystem) : AVCPSystem :=
  if micro && coveredByHEN && treatAs4 && s == .s3 then .s4 else s

/-- Art. 37: the system changes only from 3 to 4. -/
theorem art37_only_s3 (m c t : Bool) (s : AVCPSystem) (h : s ≠ .s3) :
    effectiveSystem m c t s = s := by
  cases s <;> simp_all [effectiveSystem] <;> rfl

/-- Art. 37: the procedure never adds a notified body. -/
theorem art37_no_new_body (m c t : Bool) (s : AVCPSystem)
    (h : s.involvesNotifiedBody = false) :
    (effectiveSystem m c t s).involvesNotifiedBody = false := by
  cases s <;> cases m <;> cases c <;> cases t <;> simp_all [effectiveSystem] <;> rfl

/-- Art. 37: non-vacuity, a micro-enterprise under system 3 can do without the notified
    laboratory. -/
theorem micro_drops_lab :
    (effectiveSystem true true true .s3).involvesNotifiedBody = false := by decide

/-- Art. 37: system 3+ (assessment validation) is not covered. -/
theorem art37_not_s3plus (m c : Bool) : art37Available m c .s3plus = false := by
  cases m <;> cases c <;> decide

/-- Art. 38: individually manufactured or custom-made products. -/
structure Art38Use where
  /-- Art. 38(1): covered by a harmonised standard. -/
  coveredByHEN : Bool := true
  /-- Art. 38(1): individually manufactured or custom-made in a non-series process. -/
  nonSeries : Bool := true
  /-- Art. 38(1): in response to a specific order. -/
  specificOrder : Bool := true
  /-- Art. 38(1): installed in a single identified construction work. -/
  singleWork : Bool := true
  /-- Art. 38(1): Specific Technical Documentation demonstrating compliance and equivalence. -/
  std : Bool := true
  /-- Art. 38(2): the system applicable to the family. -/
  system : AVCPSystem := .s4
  /-- Art. 38(2): verification by a notified product certification body. -/
  verified : Bool := false
  deriving DecidableEq, Repr

/-- Art. 38(1), (2): the performance assessment part may be replaced. -/
def Art38Use.lawful (u : Art38Use) : Bool :=
  u.coveredByHEN && u.nonSeries && u.specificOrder && u.singleWork && u.std &&
    (!needsVerification u.system || u.verified)

/-- Art. 38(2): under system 1+ an unverified Specific Technical Documentation is not enough. -/
theorem art38_s1plus_needs_verification (u : Art38Use) (hs : u.system = .s1plus)
    (hv : u.verified = false) : u.lawful = false := by
  simp [Art38Use.lawful, hs, hv, needsVerification]

/-! ## Emergency procedures (Arts. 38a to 38d) -/

/-- Art. 38a(1) to (3): the conditions for the emergency procedures. -/
structure Emergency where
  /-- Art. 38a(1): implementing act under Art. 28 of Regulation 2024/2747. -/
  implementingAct : Bool := true
  /-- Art. 38a(2): the product is designated as a crisis-relevant good. -/
  crisisRelevant : Bool := true
  /-- Art. 38a(3): the internal market emergency mode is active. -/
  emergencyMode : Bool := true
  deriving DecidableEq, Repr

/-- Art. 38a: Arts. 38b to 38d apply. -/
def Emergency.applies (e : Emergency) : Bool :=
  e.implementingAct && e.crisisRelevant && e.emergencyMode

/-- Art. 38c(5): a declaration based on emergency standards or common specifications may be
    drawn up only while the emergency mode is active. -/
def emergencyDoPMayBeDrawnUp (e : Emergency) : Bool := e.applies

/-- Art. 38c(6): declarations of products placed under them stay valid after the emergency,
    unless there is sufficient reason to believe in a risk or a failure to achieve the declared
    performance. -/
def emergencyDoPRemainsValid (placedUnderEmergency riskOrFailure : Bool) : Bool :=
  placedUnderEmergency && !riskOrFailure

/-- Art. 38c(5): no new emergency declaration after the emergency mode ends. -/
theorem no_emergency_dop_after (e : Emergency) (h : e.emergencyMode = false) :
    emergencyDoPMayBeDrawnUp e = false := by
  simp [emergencyDoPMayBeDrawnUp, Emergency.applies, h]

/-! ## Notified bodies (Arts. 48, 52, 53) -/

/-- Art. 48(5): the body may act from the day after the objection window (2 weeks with an
    accreditation certificate, 2 months without), computed under Regulation 1182/71. -/
def mayActFrom (hol : List Date) (notified : Date) (accredited : Bool) : Nat :=
  periodEnd hol notified (if accredited then .weeks 2 else .months 2) + 1

/-- Art. 48(5): the accredited body waits at least 2 weeks. -/
theorem accredited_waits (hol : List Date) (n : Date) :
    n.toDays + 14 < mayActFrom hol n true := by
  unfold mayActFrom
  have := lastDay_le_periodEnd hol n (.weeks 2)
  simp only [Period.lastDay] at this
  simp only [↓reduceIte]
  omega

/-- Art. 52(3) to (5): findings of a notified body. -/
inductive Finding where
  /-- Art. 52(3): initial inspection shows constancy of performance ensured. -/
  | initialOK
  /-- Art. 52(3): initial inspection shows it is not ensured. -/
  | initialFailed
  /-- Art. 52(4): monitoring shows the product no longer has the product-type performance. -/
  | deviation
  /-- Art. 52(5): corrective measures not taken or without effect. -/
  | correctiveFailed
  deriving DecidableEq, Repr

/-- Art. 52(3) to (5): the body's decision on the certificate. -/
inductive CertAction where
  /-- Issue the certificate. -/
  | issue
  /-- Require corrective measures and not issue the certificate. -/
  | refuse
  /-- Require corrective measures, suspending or withdrawing if necessary. -/
  | correctiveMeasures
  /-- Restrict, suspend or withdraw the certificate. -/
  | restrictSuspendWithdraw
  deriving DecidableEq, Repr

/-- Art. 52(3) to (5): the decision for each finding. -/
def certificateAction : Finding → CertAction
  | .initialOK => .issue
  | .initialFailed => .refuse
  | .deviation => .correctiveMeasures
  | .correctiveFailed => .restrictSuspendWithdraw

/-- Art. 53(1)(a): the notifying authority is informed of refusals, restrictions, suspensions
    and withdrawals (a suspension under Art. 52(4) only if it happens, an input). -/
def informAuthority (a : CertAction) (suspendedOrWithdrawn : Bool := false) : Bool :=
  match a with
  | .refuse | .restrictSuspendWithdraw => true
  | .correctiveMeasures => suspendedOrWithdrawn
  | .issue => false

/-- Art. 52(3): a failed initial inspection never yields a certificate. -/
theorem failed_no_certificate : certificateAction .initialFailed ≠ .issue := by decide

/-! ## Delegated acts (Arts. 61 and 63) -/

/-- Art. 61(1): end of the `k`-th five-year delegation period (from 0), periods extended
    automatically unless revoked. -/
def delegationPeriodEnd (k : Nat) : Date := inForce.addMonths (60 * (k + 1))

/-- Art. 61(1): the report is due 6 months before the end of each period. -/
def delegationReportDue (k : Nat) : Date := inForce.addMonths (60 * (k + 1) - 6)

/-- Art. 63(1): end of the objection period (3 months, extended by 3 months), as a day number
    under Regulation 1182/71. -/
def objectionPeriodEnd (hol : List Date) (notification : Date) (extended : Bool) : Nat :=
  periodEnd hol notification (.months (if extended then 6 else 3))

end EuLaw.InternalMarket.ConstructionProducts
