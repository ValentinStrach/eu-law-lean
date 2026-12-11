import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.Accreditation
import EuLawLean.InternalMarket.LowVoltage

/-!
# Regulation (EU) 2023/1230: machinery

Regulation (EU) 2023/1230 of the European Parliament and of the Council of 14 June 2023 on
machinery and repealing Directive 2006/42/EC of the European Parliament and of the Council and
Council Directive 73/361/EEC, OJ L 165, 29.6.2023, p. 1, ELI
<http://data.europa.eu/eli/reg/2023/1230/oj>, CELEX 32023R1230.

Version used: the consolidated text 02023R1230-20260727, retrieved from CELLAR on 11 December
2026. It includes the corrigendum C1 (OJ L 169, 4.7.2023, p. 35) and the two amending acts
recorded by CELLAR: Regulation (EU) 2024/2748 (M1, Internal Market Emergency and Resilience Act
package: Art. 3(37), (38), Chapter IVa, Arts. 25a to 25e) and Regulation (EU) 2026/1744 (M2,
published on 24 July 2026: Art. 8, third and fourth paragraphs, Art. 20(10) on high-risk AI
systems, Art. 47(2), (3), (6)), as marked in the consolidated text. CELLAR records no amending act
after M2.

Directive 2006/42/EC itself is not modelled here; this module only uses its repeal date and the
transitional rules of Art. 52.

Pending proposals were not checked against their text; none is modelled.

## Modelled

* Scope (Art. 2(1), (2)) with the internal conditions of the exclusions: identical spare safety
  components from the original manufacturer (point (a)), nuclear safety (point (c)), the
  "machinery mounted on" carve-backs (points (e), (g), (h), (i)), aeronautical products only
  insofar as Regulation 2018/1139 covers the requirements (point (f)), the electrical and
  electronic products of point (p) only insofar as Directive 2014/35/EU or 2014/53/EU applies,
  with its two exceptions (electrically operated furniture, additive printing machinery), the
  Low Voltage Directive limb reusing `EuLaw.InternalMarket.LowVoltage.inScope`;
  specific Union harmonisation legislation (Art. 9).
* Definitions: machinery (Art. 3(1)(a), (b), (e), (f)), partly completed machinery (Art. 3(10)),
  substantial modification (Art. 3(16)); the related products of Art. 2(1).
* Free movement and trade fairs (Art. 4).
* Annex I: the six categories of Part A and the nineteen categories of Part B, with the
  quantitative criteria of Part B points 9 (presses: travel over 6 mm and speed over 30 mm/s)
  and 14 (fall from more than 3 m); the inclusion criteria of Art. 6(7).
* Economic operators (Arts. 10 to 19): retention for 10 years (Arts. 10(3), 11(3), 12(2)(a),
  13(8), 14(7)), instructions in digital format and on paper within one month on request
  (Art. 10(7)), assembly instructions (Art. 11(7)), digital declarations (Arts. 10(8), 11(8)),
  the mandate of the authorised representative (Art. 12), the checks of importers (Arts. 13(2),
  14(2)) and distributors (Arts. 15(2), 16(2)), corrective action (Arts. 10(9), 13(7), 15(5)),
  persons treated as manufacturers (Arts. 17, 18) and identification of operators (Art. 19).
* EU declaration of conformity and of incorporation (Arts. 21, 22), CE marking (Arts. 23, 24),
  reusing `CEAffixing.lawful` (Art. 30 of Regulation (EC) No 765/2008) from
  `EuLaw.InternalMarket.Accreditation`, and the notified body number (Art. 24(3)).
* Conformity assessment procedures (Art. 25), with the validity and renewal window of EU
  type-examination certificates (Annex VII, points 6.1 and 7.4).
* Emergency procedures (Arts. 25a, 25c(6)(c), (7), 25d(5), (6)).
* Formal non-compliance (Art. 46).
* Dates: penalties notification (Art. 50(2)), repeals of Directives 73/361/EEC and 2006/42/EC
  and the reading of references (Art. 51), transitional provisions with the safeguard rules of
  Chapter VI from 19 July 2023 (Art. 52), entry into force and staggered application (Art. 54), Member State data
  (Art. 6(9)), AI requirements (Art. 8, fourth paragraph).

Not modelled: subject matter (Art. 1), national rules on the protection of persons (Art. 5),
the delegated acts procedure of Art. 6(2) to (5), (8), (10), (11) and Art. 7 (Annex II, the
indicative list of safety components, is not encoded), the essential health and safety
requirements of Annex III (Art. 8 is reduced to a Boolean), presumption of conformity and
common specifications (Art. 20), notification of conformity assessment bodies (Arts. 26 to 42),
market surveillance (Arts. 43 to 45), delegated powers and committee (Arts. 47, 48),
confidentiality (Art. 49), the qualitative content of penalties (Art. 50(1)), evaluation
(Art. 53), the content of the technical documentation (Annex IV), of the declarations
(Annex V) and of the modules (Annexes VI to X), assembly instructions content (Annex XI).

## Checked figures and rules

* Art. 2(1): five related products (points (a) to (e)) plus partly completed machinery;
  Art. 2(2): seventeen exclusions, points (a) to (q); point (p) lists six product groups, point
  (q) two.
* Art. 3(1): drive system other than directly applied human or animal effort, except lifting
  assemblies powered only by directly applied human effort (point (e)); an assembly missing only
  the components to connect it on site (point (b)) or only the software for the specific
  application (point (f)) is machinery.
* Art. 3(10): partly completed machinery cannot in itself perform a specific application and
  is only intended to be incorporated.
* Art. 3(16): after placing on the market or putting into service, not foreseen or planned by
  the manufacturer, creating a new hazard or increasing an existing risk, and requiring either
  guards whose processing needs a change of the safety control system, or additional measures
  for stability or mechanical strength.
* Art. 4(2): display of non-compliant products at trade fairs with a visible sign.
* Art. 6(1), Art. 25(2) to (4): Annex I Part A: modules B + C, H or G; Part B: module A only if
  harmonised standards or common specifications cover all relevant requirements, otherwise
  B + C, H or G; not listed: module A.
* Art. 6(7): Part A if a serious inherent potential risk and one of the conditions (a) to (d);
  Part B if a serious risk and none of them. Art. 6(9): data by 20 July 2025 and every five
  years.
* Annex I Part A points 1 to 6; Part B points 1 to 19, point 9: travel exceeding 6 mm and speed
  exceeding 30 mm/s; point 14: fall from a vertical height of more than 3 m.
* Arts. 10(3), 11(3), 12(2)(a), 13(8), 14(7): at least 10 years; Art. 19(2): 10 years after
  supplying or being supplied.
* Art. 10(7): digital instructions: access marked, printable and downloadable, online during the
  expected lifetime and at least 10 years after placing on the market; paper on request at the
  time of purchase, free of charge, within one month; paper safety information for products
  foreseeably used by non-professional users. Art. 11(7): digital assembly instructions online
  for at least 10 years. Art. 10(8): digital declaration online for the lifetime and at least
  10 years.
* Art. 12(1): Arts. 10(1), 11(1) and drawing up the technical documentation are not part of the
  mandate; Art. 12(2): at least three tasks.
* Art. 13(2): conformity assessment, technical documentation, CE marking, documents,
  Art. 10(5), (6), (8); Art. 14(2): technical documentation Part B, documents, Art. 11(5), (6),
  (8); Art. 15(2): CE marking, declaration, instructions in a language understood, Art. 10(5),
  (6) and 13(3); Art. 16(2): declaration of incorporation, assembly instructions, Art. 11(5),
  (6) and 14(3).
* Art. 17: own name or trademark, or modification that might affect compliance; Art. 18:
  substantial modification, except a non-professional user for own use.
* Art. 21(3): one declaration for all acts requiring one; Art. 22: declaration of incorporation
  for partly completed machinery (no CE marking: Art. 24 concerns machinery and related
  products).
* Art. 24(1) to (3): visibly on the product, otherwise on the packaging and documents; before
  placing on the market; followed by the notified body number for Art. 25(2)(a) to (c) and
  25(3)(b) to (d).
* Annex VII point 6.1: certificates valid at most five years; point 7.4: renewal only if
  applied for at the earliest 12 months and at the latest 6 months before expiry.
* Art. 25a(1) to (3): three cumulative conditions; Art. 25c(6)(c): the authorisation ends at the
  latest on the last day of the emergency mode; Art. 25c(7): no CE marking.
* Art. 46(1): seven findings (a) to (g) for machinery and related products; Art. 46(2): four for
  partly completed machinery; Art. 46(3): restriction if the non-compliance persists.
* Art. 50(2): notification by 20 October 2026. Art. 51(2): Directive 2006/42/EC repealed with
  effect from 20 January 2027. Art. 52(1): products placed on the market in conformity with the
  Directive before 20 January 2027; Art. 52(2): EC type-examination certificates valid until
  they expire. Art. 54: twentieth day after publication (19 July 2023); application from
  20 January 2027; Arts. 26 to 42 from 20 January 2024; Art. 50(1) from 20 October 2026;
  Art. 6(7), Arts. 48 and 52 from 19 July 2023; Art. 6(2) to (6), (8), (11), Arts. 47 and 53(3)
  from 20 July 2024. Art. 8, fourth paragraph: AI delegated acts apply by 2 August 2028.

## Case law

CELLAR links one judgment to the Regulation: C-10/24 (4 June 2026). It interprets Regulation
(EU) 2017/745 on medical devices and mentions Regulation 2023/1230 only in a footnote recalling
that Directive 2006/42/EC remains applicable until January 2027 (Art. 51(2)). It is not relied on.

## Assumptions

* Art. 3(1): the assembly's features are inputs; "drive system other than directly applied
  human or animal effort" is the `Drive.powered` case. Art. 3(1)(c) (functions only once mounted
  or installed) and (d) (assemblies of machinery) are treated as machinery without a separate
  input. A powered assembly missing a functional part (not only site connection or software)
  is not machinery; it is partly completed machinery only if intended solely for incorporation.
* Art. 2(2): an exclusion is a property of the product assessed; for points (e), (g), (h) and
  (i), the input `mountedMachinery` says that the product is machinery mounted on the vehicle
  or means of transport, which is not excluded. Point (k) has no such carve-back.
* Art. 9: where specific Union legislation wholly covers the risks the Regulation does not
  apply; where it covers them partly, the Regulation applies to the remaining risks only.
* Art. 6(7): a category without a serious inherent potential risk is not included in Annex I.
* Art. 25(4): a category not listed in Annex I can only follow module A; voluntary third-party
  certification is outside the Regulation's procedures.
* Art. 24(3): the notified body number follows the CE marking exactly when a module other than
  A is applied (Art. 24(3) also covers module B + C, although Annex VIII is silent); showing a
  number under module A is treated as unlawful.
* Art. 10(7), Art. 11(7): "within one month" is computed with Regulation 1182/71 (Art. 3(2)(c),
  (4)) from the day of the request; the retention and online periods of 10 years run from the
  placing on the market and are computed as 120 calendar months, the last day included.
* Art. 52(1): before 20 January 2027 a product is placed on the market under Directive
  2006/42/EC; the Regulation has no clause allowing early compliance with it instead. Products
  placed earlier may be made available without end date.
* Art. 54: Art. 51(1) (repeal of Directive 73/361/EEC) has no date of its own and applies from
  20 January 2027.
* Art. 52(1), second sentence: Chapter VI replaces Art. 11 of Directive 2006/42/EC for products
  placed under the Directive from 19 July 2023, whatever their placing date, including pending
  procedures; products placed from 20 January 2027 fall under Chapter VI directly.
* Art. 2(2)(p): "insofar as they fall within the scope of Directive 2014/35/EU" is read with the
  scope test of `LowVoltage.inScope` (voltage bands and Annex II of that Directive); the scope of
  Directive 2014/53/EU is a Boolean input.
* Annex VII point 7.4: "at the earliest 12 months and at the latest 6 months prior to the expiry
  date" is read as: the application date plus 6 months is no later than the expiry date, and the
  application date plus 12 months is no earlier than it.
* Art. 19(1): the request may be made at any time within the 10 years of Art. 19(2), counted from
  the supply.
* Qualitative duties (essential requirements, due care, risk) are Boolean inputs.
-/

namespace EuLaw.InternalMarket.Machinery

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.InternalMarket.Accreditation (Role CEAffixing)

/-! ## Dates (Arts. 6(9), 8, 50(2), 51, 54) -/

/-- Art. 54: publication in OJ L 165 of 29 June 2023. -/
def published : Date := ⟨2023, 6, 29⟩

/-- Art. 54, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 54, first paragraph: the Regulation entered into force on 19 July 2023. -/
theorem inForce_eq : inForce = ⟨2023, 7, 19⟩ := by decide

/-- Art. 54, second paragraph: general application from 20 January 2027. -/
def application : Date := ⟨2027, 1, 20⟩

/-- Art. 51(2): Directive 2006/42/EC is repealed with effect from 20 January 2027. -/
def repeal2006_42 : Date := ⟨2027, 1, 20⟩

/-- Art. 50(2): Member States notify their penalty rules by 20 October 2026. -/
def penaltiesNotification : Date := ⟨2026, 10, 20⟩

/-- Art. 6(9): first deadline for the data of Member States on Annex I categories. -/
def firstDataDeadline : Date := ⟨2025, 7, 20⟩

/-- Art. 6(9): the `k`th data deadline, "every five years thereafter" (k = 0 is the first). -/
def dataDeadline (k : Nat) : Date := firstDataDeadline.addMonths (60 * k)

/-- Art. 8, fourth paragraph (added by Regulation 2026/1744): the delegated acts on high-risk AI
    systems apply by 2 August 2028. -/
def aiRequirementsBy : Date := ⟨2028, 8, 2⟩

/-- Art. 54, third paragraph: groups of provisions with their own application date. -/
inductive Provision where
  /-- Art. 54(a): Arts. 26 to 42 (notification of conformity assessment bodies). -/
  | notification
  /-- Art. 54(b): Art. 50(1) (penalty rules). -/
  | penaltyRules
  /-- Art. 54(c): Art. 6(7), Arts. 48 (committee) and 52 (transitional provisions). -/
  | annexICriteriaCommitteeTransition
  /-- Art. 54(d): Art. 6(2) to (6), (8), (11), Arts. 47 and 53(3). -/
  | delegationAndReview
  /-- Art. 54, second paragraph: every other provision, including Art. 51. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 54: the date from which each group of provisions applies. -/
def Provision.appliesFrom : Provision → Date
  | .notification => ⟨2024, 1, 20⟩
  | .penaltyRules => ⟨2026, 10, 20⟩
  | .annexICriteriaCommitteeTransition => ⟨2023, 7, 19⟩
  | .delegationAndReview => ⟨2024, 7, 20⟩
  | .other => application

/-- Art. 54: a provision applies on day `d`. -/
def Provision.appliesOn (p : Provision) (d : Date) : Bool := decide (p.appliesFrom ≤ d)

/-- Art. 54: no provision applies before entry into force. -/
theorem inForce_le_appliesFrom (p : Provision) : inForce ≤ p.appliesFrom := by
  cases p <;> decide

/-- Art. 54: every early date precedes the general application date. -/
theorem appliesFrom_le_application (p : Provision) : p.appliesFrom ≤ application := by
  cases p <;> decide

/-- Art. 54(c): the transitional provisions applied from the day of entry into force. -/
theorem transition_from_inForce :
    Provision.annexICriteriaCommitteeTransition.appliesFrom = inForce := by decide

/-- Arts. 50(2), 51(2), 54: the dates are in order, and the repeal coincides with application. -/
theorem dates_ordered :
    inForce < firstDataDeadline ∧ firstDataDeadline < penaltiesNotification ∧
      penaltiesNotification < application ∧ repeal2006_42 = application ∧
      application < aiRequirementsBy := by decide

/-- Art. 6(9): the second data deadline is 20 July 2030. -/
theorem dataDeadline_one : dataDeadline 1 = ⟨2030, 7, 20⟩ := by decide

/-! ## Transitional provisions (Art. 52) -/

/-- Art. 52(1): the legal regime under which a product was placed on the market. -/
inductive Regime where
  /-- Directive 2006/42/EC, before 20 January 2027. -/
  | directive2006_42
  /-- This Regulation, from 20 January 2027. -/
  | regulation2023_1230
  deriving DecidableEq, Repr

/-- Arts. 51(2), 52(1), 54: the regime for a product placed on the market on `placed`. -/
def regimeAt (placed : Date) : Regime :=
  if placed < application then .directive2006_42 else .regulation2023_1230

/-- Art. 52(1): Member States may not impede the making available of a product placed on the
    market under the applicable regime (see Assumptions). -/
def mayBeMadeAvailable (placed : Date) (compliesDirective compliesRegulation : Bool) : Bool :=
  match regimeAt placed with
  | .directive2006_42 => compliesDirective
  | .regulation2023_1230 => compliesRegulation

/-- Art. 52(1): on 20 January 2027 conformity with the Directive no longer suffices. -/
theorem directive_cutoff : mayBeMadeAvailable application true false = false := by decide

/-- Art. 52(1): a product placed on 19 January 2027 under the Directive may still be made
    available. -/
theorem directive_day_before : mayBeMadeAvailable ⟨2027, 1, 19⟩ true false = true := by decide

/-- Art. 52(1), second sentence: the safeguard rules for a product placed on the market under
    Directive 2006/42/EC. -/
inductive SafeguardRules where
  /-- Art. 11 of Directive 2006/42/EC. -/
  | directiveArt11
  /-- Chapter VI of this Regulation (Arts. 43 to 46), mutatis mutandis. -/
  | regulationChapterVI
  deriving DecidableEq, Repr

/-- Arts. 52(1), 54(c): the safeguard rules applicable on `today` to a product placed on the
    market under the Directive, including pending procedures. -/
def safeguardRules (today : Date) : SafeguardRules :=
  if Provision.annexICriteriaCommitteeTransition.appliesFrom ≤ today then .regulationChapterVI
  else .directiveArt11

/-- Art. 52(1): from 19 July 2023 Chapter VI applies, also to procedures already initiated under
    Art. 11 of the Directive. -/
theorem chapterVI_from_inForce (today : Date) (h : inForce ≤ today) :
    safeguardRules today = .regulationChapterVI := by
  have h' : Provision.annexICriteriaCommitteeTransition.appliesFrom ≤ today := by
    rw [transition_from_inForce]; exact h
  unfold safeguardRules
  split
  · rfl
  · next hn => exact absurd h' hn

/-- Art. 51: the acts repealed by the Regulation. -/
inductive RepealedAct where
  /-- Art. 51(1): Council Directive 73/361/EEC. -/
  | dir73_361
  /-- Art. 51(2): Directive 2006/42/EC. -/
  | dir2006_42
  deriving DecidableEq, Repr

/-- Art. 51(1), (2), Art. 54: the date from which each repeal takes effect (see Assumptions for
    Directive 73/361/EEC). -/
def RepealedAct.repealedFrom : RepealedAct → Date
  | .dir73_361 => application
  | .dir2006_42 => repeal2006_42

/-- Art. 51, second subparagraphs: references to a repealed act are read as references to this
    Regulation; for Directive 2006/42/EC, in accordance with the correlation table of Annex XII. -/
def RepealedAct.readWithCorrelationTable : RepealedAct → Bool
  | .dir73_361 => false
  | .dir2006_42 => true

/-- Art. 51: a reference to a repealed act made on `d` is read as a reference to this
    Regulation once the repeal has taken effect. -/
def referenceToRegulation (a : RepealedAct) (d : Date) : Bool := decide (a.repealedFrom ≤ d)

/-- Art. 51: both repeals take effect on 20 January 2027. -/
theorem repeals_same_day : RepealedAct.dir73_361.repealedFrom = RepealedAct.dir2006_42.repealedFrom
    := rfl

/-- Art. 52(2): an EC type-examination certificate issued under Art. 12 of Directive 2006/42/EC
    remains valid until its own expiry date, not until 20 January 2027. -/
def ecCertificateValid (expiry today : Date) : Bool := decide (today ≤ expiry)

/-- Art. 52(2): a certificate expiring in 2029 is still valid in 2028, after the repeal. -/
theorem ecCertificate_survives_repeal : ecCertificateValid ⟨2029, 3, 1⟩ ⟨2028, 1, 1⟩ = true := by
  decide

/-! ## Products within the scope (Arts. 2(1), 3) -/

/-- Art. 2(1): machinery, the five related products and partly completed machinery. -/
inductive ProductKind where
  /-- Art. 3(1). -/
  | machinery
  /-- Art. 2(1)(a), Art. 3(2). -/
  | interchangeableEquipment
  /-- Art. 2(1)(b), Art. 3(3). -/
  | safetyComponent
  /-- Art. 2(1)(c), Art. 3(5). -/
  | liftingAccessory
  /-- Art. 2(1)(d), Art. 3(6) to (8). -/
  | chainRopeWebbing
  /-- Art. 2(1)(e), Art. 3(9). -/
  | transmissionDevice
  /-- Art. 2(1), second subparagraph, Art. 3(10). -/
  | partlyCompleted
  deriving DecidableEq, Repr

/-- Art. 2(1)(a) to (e): the related products. -/
def ProductKind.isRelated : ProductKind → Bool
  | .machinery | .partlyCompleted => false
  | _ => true

/-- Arts. 8, 10, 25: machinery and related products (as opposed to partly completed
    machinery), which need a conformity assessment procedure and the CE marking. -/
def ProductKind.machineryOrRelated (k : ProductKind) : Bool := k != .partlyCompleted

/-- Art. 3(1): the drive of an assembly. -/
inductive Drive where
  /-- Art. 3(1)(a): a drive system other than directly applied human or animal effort. -/
  | powered
  /-- Art. 3(1)(e): directly applied human effort. -/
  | humanDirect
  /-- Directly applied animal effort. -/
  | animalDirect
  deriving DecidableEq, Repr

/-- Art. 3(1)(b), (f), Art. 3(10): what the assembly lacks. -/
inductive Missing where
  /-- Complete. -/
  | nothing
  /-- Art. 3(1)(b): only the components to connect it on site or to sources of energy and
      motion. -/
  | siteConnection
  /-- Art. 3(1)(f): only the uploading of the software for the specific application. -/
  | applicationSoftware
  /-- Art. 3(10): it cannot in itself perform a specific application. -/
  | functionalPart
  deriving DecidableEq, Repr

/-- Art. 3(1), (10): the facts of an assembly. -/
structure Assembly where
  /-- Art. 3(1)(a), (e): linked parts or components, at least one of which moves. -/
  linkedPartsOneMoves : Bool := true
  /-- Art. 3(1)(a), (e): the drive. -/
  drive : Drive := .powered
  /-- Art. 3(1)(e): intended for lifting loads. -/
  liftingLoads : Bool := false
  /-- Art. 3(1)(b), (f), (10): what is missing. -/
  missing : Missing := .nothing
  /-- Art. 3(10): only intended to be incorporated into or assembled with machinery. -/
  onlyForIncorporation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1)(a), (b), (e), (f): the assembly is machinery. -/
def Assembly.isMachinery (a : Assembly) : Bool :=
  a.linkedPartsOneMoves && a.missing != .functionalPart &&
    (a.drive == .powered || (a.drive == .humanDirect && a.liftingLoads))

/-- Art. 3(10): the assembly is partly completed machinery. -/
def Assembly.isPartlyCompleted (a : Assembly) : Bool :=
  a.missing == .functionalPart && a.onlyForIncorporation

/-- Art. 3(1), (10): no assembly is both machinery and partly completed machinery. -/
theorem machinery_partlyCompleted_exclusive (a : Assembly) :
    ¬ (a.isMachinery = true ∧ a.isPartlyCompleted = true) := by
  rcases a with ⟨l, d, li, m, o⟩
  cases l <;> cases d <;> cases li <;> cases m <;> cases o <;> decide

/-- Art. 3(1)(b), (f): missing only the site connection or the application software does not
    prevent an assembly from being machinery. -/
theorem missing_connection_or_software (a : Assembly) (h : a.isMachinery = true)
    (m : Missing) (hm : m = .siteConnection ∨ m = .applicationSoftware) :
    ({ a with missing := m } : Assembly).isMachinery = true := by
  rcases a with ⟨l, d, li, m0, o⟩
  rcases hm with rfl | rfl <;>
    cases l <;> cases d <;> cases li <;> cases m0 <;> cases o <;> simp_all [Assembly.isMachinery]

/-- Art. 3(1)(e) counterexample: a hand-operated assembly is machinery only for lifting loads; a
    hand-cranked meat mincer is not, a manual chain hoist is. -/
theorem manual_only_for_lifting :
    ({ drive := .humanDirect } : Assembly).isMachinery = false ∧
      ({ drive := .humanDirect, liftingLoads := true } : Assembly).isMachinery = true := by
  decide

/-- Art. 3(1)(a) counterexample: animal effort never makes an assembly machinery. -/
theorem animal_not_machinery (a : Assembly) (h : a.drive = .animalDirect) :
    a.isMachinery = false := by
  simp [Assembly.isMachinery, h]

/-! ## Exclusions (Arts. 2(2), 9) -/

/-- Art. 2(2)(p)(i) to (vi): the electrical and electronic product groups. -/
inductive ElectricalGroup where
  /-- Point (i): household appliances for domestic use; `furniture` marks electrically operated
      furniture, which is not excluded. -/
  | householdAppliance (furniture : Bool)
  /-- Point (ii). -/
  | audioVideo
  /-- Point (iii). -/
  | informationTechnology
  /-- Point (iv): ordinary office machinery; `additive3D` marks additive printing machinery for
      three-dimensional products, which is not excluded. -/
  | officeMachinery (additive3D : Bool)
  /-- Point (v). -/
  | lowVoltageSwitchgear
  /-- Point (vi). -/
  | electricMotor
  deriving DecidableEq, Repr

/-- Art. 2(2)(p): the group is excludable (the two exceptions removed). -/
def ElectricalGroup.excludable : ElectricalGroup → Bool
  | .householdAppliance furniture => !furniture
  | .officeMachinery additive3D => !additive3D
  | _ => true

/-- Art. 2(2)(a) to (q): the exclusions, with the facts on which some of them depend. -/
inductive Exclusion where
  /-- Point (a): safety component as spare part, replacing an identical component and supplied
      by the manufacturer of the original product. -/
  | spareSafetyComponent (identical byOriginalManufacturer : Bool)
  /-- Point (b). -/
  | fairgroundEquipment
  /-- Point (c): specially designed for or used in a nuclear installation; `undermines` says
      that conformity with the Regulation may undermine nuclear safety. -/
  | nuclear (undermines : Bool)
  /-- Point (d). -/
  | weapon
  /-- Point (e): means of transport by air, on water and on rail networks. -/
  | airWaterRailTransport
  /-- Point (f): aeronautical products; `easaCovers` says that Regulation 2018/1139 covers the
      relevant essential requirements. -/
  | aeronautical (easaCovers : Bool)
  /-- Point (g): vehicles within Regulation 2018/858. -/
  | motorVehicle
  /-- Point (h): vehicles within Regulation 168/2013. -/
  | lCategoryVehicle
  /-- Point (i): tractors within Regulation 167/2013. -/
  | tractor
  /-- Point (j). -/
  | competitionVehicle
  /-- Point (k): seagoing vessels, mobile offshore units and machinery on board. -/
  | seagoingVessel
  /-- Point (l). -/
  | militaryOrPolice
  /-- Point (m). -/
  | laboratoryResearch
  /-- Point (n). -/
  | mineWindingGear
  /-- Point (o). -/
  | movingPerformers
  /-- Point (p): `inLvdOrRed` says that Directive 2014/35/EU or 2014/53/EU covers it. -/
  | electrical (g : ElectricalGroup) (inLvdOrRed : Bool)
  /-- Point (q): high-voltage switchgear, control gear and transformers. -/
  | highVoltage
  deriving DecidableEq, Repr

/-- Art. 2(2): whether the exclusion takes the product out of the Regulation; `mountedMachinery`
    says that the product is machinery mounted on the vehicle or means of transport. -/
def Exclusion.applies (mountedMachinery : Bool) : Exclusion → Bool
  | .spareSafetyComponent identical byOriginal => identical && byOriginal
  | .nuclear undermines => undermines
  | .airWaterRailTransport | .motorVehicle | .lCategoryVehicle | .tractor => !mountedMachinery
  | .aeronautical easaCovers => easaCovers
  | .electrical g inLvdOrRed => inLvdOrRed && g.excludable
  | _ => true

/-- Art. 2(2)(p): the exclusion of an electrical or electronic product of group `g`, with the
    Low Voltage Directive limb computed by `LowVoltage.inScope` and the Radio Equipment Directive
    limb given as `inRed`. -/
def electricalExclusion (g : ElectricalGroup) (e : LowVoltage.Equipment) (inRed : Bool) :
    Exclusion :=
  .electrical g (LowVoltage.inScope e || inRed)

/-- Art. 2(2)(p)(vi): a 400 V electric motor is within the Low Voltage Directive and outside this
    Regulation; a 6 kV motor is outside that Directive and within this Regulation. -/
theorem motor_voltage :
    (electricalExclusion .electricMotor { ratings := [LowVoltage.volts .ac 400] } false).applies
        false = true ∧
      (electricalExclusion .electricMotor { ratings := [LowVoltage.volts .ac 6000] } false).applies
        false = false := by decide

/-- Art. 9: how far more specific Union harmonisation legislation covers the risks. -/
inductive SpecificCoverage where
  /-- No specific legislation. -/
  | none
  /-- Some of the risks. -/
  | partly
  /-- All the risks. -/
  | wholly
  deriving DecidableEq, Repr

/-- Arts. 2, 9: the facts determining scope. -/
structure Product where
  /-- Art. 2(1). -/
  kind : ProductKind := .machinery
  /-- Art. 2(2): the exclusion invoked, if any. -/
  exclusion : Option Exclusion := none
  /-- Art. 2(2)(e), (g), (h), (i): the product is machinery mounted on the vehicle. -/
  mountedMachinery : Bool := false
  /-- Art. 9. -/
  specific : SpecificCoverage := .none
  deriving DecidableEq, Repr

/-- Arts. 2, 9: outcome of the scope test. -/
inductive Scope where
  /-- Art. 2(2) or Art. 9 (risks wholly covered): outside. -/
  | outside
  /-- Art. 2(1): within. -/
  | within
  /-- Art. 9: within only for the risks not covered by specific legislation. -/
  | residualRisksOnly
  deriving DecidableEq, Repr

/-- Arts. 2 and 9: the scope of the Regulation for a product. -/
def scope (p : Product) : Scope :=
  if (p.exclusion.map (·.applies p.mountedMachinery)).getD false then .outside
  else match p.specific with
    | .none => .within
    | .partly => .residualRisksOnly
    | .wholly => .outside

/-- Art. 2(2)(e), (g), (h), (i): machinery mounted on a lorry (for example a loader crane) is
    not excluded, whatever the exclusion invoked among these four. -/
theorem mounted_not_excluded (e : Exclusion)
    (he : e = .airWaterRailTransport ∨ e = .motorVehicle ∨ e = .lCategoryVehicle ∨ e = .tractor) :
    scope { exclusion := some e, mountedMachinery := true } = .within := by
  rcases he with rfl | rfl | rfl | rfl <;> decide

/-- Art. 2(2)(k) counterexample: machinery installed on board a seagoing vessel stays excluded. -/
theorem seagoing_no_carveback :
    scope { exclusion := some .seagoingVessel, mountedMachinery := true } = .outside := by decide

/-- Art. 2(2)(p): a 3D printer that is office machinery under the Low Voltage Directive is
    within the Regulation; an ordinary printer is not. -/
theorem printer_3d :
    scope { exclusion := some (.electrical (.officeMachinery true) true) } = .within ∧
      scope { exclusion := some (.electrical (.officeMachinery false) true) } = .outside := by
  decide

/-- Art. 2(2)(a) counterexample: a spare safety component from a third-party supplier is
    within the Regulation. -/
theorem thirdParty_spare_within :
    scope { kind := .safetyComponent,
            exclusion := some (.spareSafetyComponent true false) } = .within := by decide

/-- Art. 9: specific legislation never widens the scope; without an exclusion, the product is
    within at least for some risks unless that legislation covers all of them. -/
theorem specific_only_narrows (p : Product) (h : p.exclusion = none) :
    scope p = .outside ↔ p.specific = .wholly := by
  rcases p with ⟨k, e, m, s⟩
  subst h
  cases s <;> simp [scope]

/-! ## Substantial modification (Arts. 3(16), 17, 18) -/

/-- Art. 3(16): the facts of a modification. -/
structure Modification where
  /-- Made after placing on the market or putting into service. -/
  afterPlacing : Bool := true
  /-- Foreseen or planned by the manufacturer. -/
  foreseenByManufacturer : Bool := false
  /-- Creates a new hazard or increases an existing risk. -/
  newHazardOrHigherRisk : Bool := true
  /-- Point (a): requires guards or protective devices whose processing needs a modification of
      the existing safety control system. -/
  guardsChangingControlSystem : Bool := false
  /-- Point (b): requires additional measures for stability or mechanical strength. -/
  stabilityOrStrengthMeasures : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(16): the modification is substantial. -/
def Modification.substantial (m : Modification) : Bool :=
  m.afterPlacing && !m.foreseenByManufacturer && m.newHazardOrHigherRisk &&
    (m.guardsChangingControlSystem || m.stabilityOrStrengthMeasures)

/-- Art. 3(16): a modification foreseen by the manufacturer is never substantial. -/
theorem foreseen_not_substantial (m : Modification) (h : m.foreseenByManufacturer = true) :
    m.substantial = false := by
  simp [Modification.substantial, h]

/-- Art. 3(16) counterexample: a new hazard that only needs a simple fixed guard, without
    touching the safety control system or the stability, is not substantial. -/
theorem new_hazard_not_enough : ({} : Modification).substantial = false := by decide

/-- Art. 3(16)(a): a robot retrofitted with a light curtain wired into its safety control
    system has been substantially modified. -/
theorem light_curtain_substantial :
    ({ guardsChangingControlSystem := true } : Modification).substantial = true := by decide

/-- Art. 3(16): a substantial modification creates a new hazard or increases a risk. -/
theorem substantial_needs_risk (m : Modification) (h : m.substantial = true) :
    m.newHazardOrHigherRisk = true := by
  simp only [Modification.substantial, Bool.and_eq_true] at h
  exact h.1.2

/-- Arts. 17 and 18: the facts about a person dealing with a product. -/
structure Person where
  /-- Art. 3(18) to (21), as in Regulation 765/2008; `.other` for users. -/
  role : Role := .other
  /-- Art. 17: places the product on the market under its own name or trademark. -/
  ownNameOrMark : Bool := false
  /-- Art. 17: modifies a product already placed on the market so that compliance might be
      affected. -/
  modifiesAffectingCompliance : Bool := false
  /-- Art. 18: carries out a substantial modification (Art. 3(16)). -/
  substantialModification : Bool := false
  /-- Art. 18, third paragraph: a non-professional user modifying his or her own machinery for
      own use. -/
  nonProfessionalOwnUse : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 3(18), 17, 18: the person has the obligations of a manufacturer. -/
def Person.isManufacturer (p : Person) : Bool :=
  p.role == .manufacturer ||
    ((p.role == .importer || p.role == .distributor) &&
      (p.ownNameOrMark || p.modifiesAffectingCompliance)) ||
    (p.substantialModification && !p.nonProfessionalOwnUse)

/-- Art. 18, third paragraph: a hobbyist who substantially modifies his own machine for his own
    use is not a manufacturer. -/
theorem hobbyist_not_manufacturer :
    ({ substantialModification := true, nonProfessionalOwnUse := true } : Person).isManufacturer
      = false := by decide

/-- Art. 18, first paragraph: an employer substantially modifying a machine in its own factory
    becomes its manufacturer, although it is not an economic operator. -/
theorem employer_manufacturer :
    ({ substantialModification := true } : Person).isManufacturer = true := by decide

/-- Art. 17 counterexample: an authorised representative is never requalified under Art. 17. -/
theorem rep_not_requalified (a b : Bool) :
    ({ role := .authorisedRepresentative, ownNameOrMark := a, modifiesAffectingCompliance := b }
      : Person).isManufacturer = false := by
  cases a <;> cases b <;> decide

/-! ## Annex I and the inclusion criteria (Art. 6) -/

/-- Annex I, Part A: categories subject to third-party assessment (Art. 25(2)). -/
inductive PartACategory where
  /-- Point 1: removable mechanical transmission devices including their guards. -/
  | transmissionDevice
  /-- Point 2: guards for removable mechanical transmission devices. -/
  | transmissionGuard
  /-- Point 3: vehicle servicing lifts. -/
  | vehicleServicingLift
  /-- Point 4: portable cartridge-operated fixing and other impact machinery. -/
  | cartridgeImpact
  /-- Point 5: safety components with self-evolving behaviour using machine learning. -/
  | mlSafetyComponent
  /-- Point 6: machinery with embedded self-evolving machine learning systems ensuring safety
      functions, not placed independently on the market, for those systems only. -/
  | mlEmbeddedSystem
  deriving DecidableEq, Repr

/-- Annex I, Part B: categories subject to Art. 25(3). -/
inductive PartBCategory where
  /-- Point 1 (types 1.1 to 1.4). -/
  | circularSaw
  /-- Point 2. -/
  | surfacePlaning
  /-- Point 3. -/
  | thicknesser
  /-- Point 4 (types 4.1 and 4.2). -/
  | bandSaw
  /-- Point 5. -/
  | combinedWoodworking
  /-- Point 6. -/
  | tenoning
  /-- Point 7. -/
  | spindleMoulding
  /-- Point 8. -/
  | portableChainsaw
  /-- Point 9 (see `pressListed`). -/
  | press
  /-- Point 10. -/
  | plasticsMoulding
  /-- Point 11. -/
  | rubberMoulding
  /-- Point 12 (types 12.1 and 12.2). -/
  | underground
  /-- Point 13. -/
  | refuseTruck
  /-- Point 14 (see `personLiftListed`). -/
  | personLift
  /-- Point 15. -/
  | presenceDetection
  /-- Point 16. -/
  | interlockingGuard
  /-- Point 17. -/
  | logicUnit
  /-- Point 18. -/
  | rops
  /-- Point 19. -/
  | fops
  deriving DecidableEq, Repr

/-- Art. 6(1), Annex I: the listing of a category. -/
inductive Listing where
  /-- Annex I, Part A. -/
  | partA (c : PartACategory)
  /-- Annex I, Part B. -/
  | partB (c : PartBCategory)
  /-- Not listed. -/
  | notListed
  deriving DecidableEq, Repr

/-- Annex I, Part B, point 9: presses for the cold working of metals with manual loading or
    unloading, whose movable parts may travel more than 6 mm at more than 30 mm/s. -/
def pressListed (manualLoading : Bool) (travelMm speedMmPerS : Nat) : Bool :=
  manualLoading && decide (6 < travelMm) && decide (30 < speedMmPerS)

/-- Annex I, Part B, point 14: devices for lifting persons with a hazard of falling from more
    than 3 m (heights in mm). -/
def personLiftListed (fallHeightMm : Nat) : Bool := decide (3000 < fallHeightMm)

/-- Annex I, Part B, point 9: the listing of a press. -/
def pressListing (manualLoading : Bool) (travelMm speedMmPerS : Nat) : Listing :=
  if pressListed manualLoading travelMm speedMmPerS then .partB .press else .notListed

/-- Annex I, Part B, point 14: the listing of a device for lifting persons. -/
def personLiftListing (fallHeightMm : Nat) : Listing :=
  if personLiftListed fallHeightMm then .partB .personLift else .notListed

/-- Annex I, Part B, point 9: the thresholds are strict: 6 mm and 30 mm/s are not enough. -/
theorem press_boundaries :
    pressListed true 6 31 = false ∧ pressListed true 7 30 = false ∧
      pressListed true 7 31 = true ∧ pressListed false 100 100 = false := by decide

/-- Annex I, Part B, point 14: monotone in the fall height. -/
theorem personLift_mono {a b : Nat} (h : a ≤ b) (ha : personLiftListed a = true) :
    personLiftListed b = true := by
  simp only [personLiftListed, decide_eq_true_eq] at *
  omega

/-- Art. 6(4), (7): the Commission's assessment of a category. -/
structure RiskAssessment where
  /-- Art. 6(7): serious inherent potential risk. -/
  seriousRisk : Bool := true
  /-- Art. 6(7)(a): lack of harmonised standards or common specifications. -/
  lackOfStandards : Bool := false
  /-- Art. 6(7)(b): residual risks with recurring serious or fatal accidents. -/
  recurringAccidents : Bool := false
  /-- Art. 6(7)(c): recurring wrongful application of standards without improvement. -/
  wrongfulApplication : Bool := false
  /-- Art. 6(7)(d): uncertainty in risk assessment methods for new categories. -/
  uncertainMethods : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(7): the Part of Annex I. -/
inductive AnnexPart where
  /-- Part A. -/
  | a
  /-- Part B. -/
  | b
  /-- Not listed. -/
  | unlisted
  deriving DecidableEq, Repr

/-- Art. 6(7): Part A if a serious risk and one of conditions (a) to (d); Part B if a serious risk
    and none of them (see Assumptions for the case without a serious risk). -/
def RiskAssessment.part (r : RiskAssessment) : AnnexPart :=
  if !r.seriousRisk then .unlisted
  else if r.lackOfStandards || r.recurringAccidents || r.wrongfulApplication || r.uncertainMethods
    then .a else .b

/-- Art. 6(1): the Part of a listing. -/
def Listing.part : Listing → AnnexPart
  | .partA _ => .a
  | .partB _ => .b
  | .notListed => .unlisted

/-- Art. 6(7)(d): a new technology with uncertain risk methods goes to Part A (as did the machine
    learning safety components of points 5 and 6). -/
theorem uncertain_goes_to_A : ({ uncertainMethods := true } : RiskAssessment).part = .a := by
  decide

/-- Art. 6(7), second subparagraph: serious risk alone gives Part B. -/
theorem serious_only_B : ({} : RiskAssessment).part = .b := by decide

/-! ## Conformity assessment procedures (Art. 25, Annex VII) -/

/-- Art. 25(2), (3), (4): the modules. -/
inductive Module where
  /-- Internal production control (Annex VI). -/
  | a
  /-- EU type-examination (Annex VII) followed by conformity to type based on internal
      production control (Annex VIII). -/
  | bPlusC
  /-- Full quality assurance (Annex IX). -/
  | h
  /-- Unit verification (Annex X). -/
  | g
  deriving DecidableEq, Repr

/-- Art. 24(3), Annexes VII, IX, X: a notified body is involved. -/
def Module.notifiedBody : Module → Bool
  | .a => false
  | _ => true

/-- Art. 25(2) to (4): module `m` may be applied to a category in `part`; `standardsCoverAll`
    says that the product was designed and constructed in accordance with harmonised standards
    or common specifications specific to the category covering all the relevant essential
    requirements. -/
def allowed (part : AnnexPart) (standardsCoverAll : Bool) (m : Module) : Bool :=
  match part with
  | .a => m.notifiedBody
  | .b => m.notifiedBody || standardsCoverAll
  | .unlisted => m == .a

/-- Art. 25: the modules available. -/
def allowedModules (part : AnnexPart) (standardsCoverAll : Bool) : List Module :=
  [Module.a, .bPlusC, .h, .g].filter (allowed part standardsCoverAll)

/-- Art. 25(2): Annex I Part A always requires a notified body. -/
theorem partA_needs_notifiedBody (s : Bool) (m : Module) (h : allowed .a s m = true) :
    m.notifiedBody = true := by
  simpa [allowed] using h

/-- Art. 25(3), third subparagraph: Part B without full standards requires a notified body. -/
theorem partB_without_standards (m : Module) (h : allowed .b false m = true) :
    m.notifiedBody = true := by
  simpa [allowed] using h

/-- Art. 25(3)(a), second subparagraph: Part B with full standards may use module A. -/
theorem partB_standards_moduleA : allowed .b true .a = true := rfl

/-- Art. 25(4): unlisted categories follow module A only. -/
theorem unlisted_only_A (s : Bool) (m : Module) : allowed .unlisted s m = true ↔ m = .a := by
  cases m <;> simp [allowed]

/-- Art. 25: applying harmonised standards never removes an option. -/
theorem allowed_mono_standards (p : AnnexPart) (m : Module) (h : allowed p false m = true) :
    allowed p true m = true := by
  cases p <;> cases m <;> simp_all [allowed, Module.notifiedBody]

/-- Art. 25: every option for Part A is open for Part B. -/
theorem partA_options_open_for_B (s : Bool) (m : Module) (h : allowed .a s m = true) :
    allowed .b s m = true := by
  cases m <;> simp_all [allowed, Module.notifiedBody]

/-- Art. 25(1): some procedure is always available (non-vacuity). -/
theorem some_procedure (p : AnnexPart) (s : Bool) : (allowedModules p s).length ≥ 1 := by
  cases p <;> cases s <;> decide

/-- Art. 25: the options in the three cases. -/
theorem allowedModules_values :
    allowedModules .a true = [.bPlusC, .h, .g] ∧ allowedModules .b false = [.bPlusC, .h, .g] ∧
      allowedModules .b true = [.a, .bPlusC, .h, .g] ∧ allowedModules .unlisted false = [.a] := by
  decide

/-- Arts. 10(2), 11(2), 25: partly completed machinery is not subject to a conformity
    assessment procedure; its manufacturer draws up the technical documentation (Annex IV,
    Part B) and the declaration of incorporation. -/
def needsProcedure (k : ProductKind) : Bool := k.machineryOrRelated

/-- Annex VII, point 6.1: an EU type-examination certificate is valid for at most five years. -/
def certificateValidityOk (issued expiry : Date) : Bool :=
  decide (issued ≤ expiry) && decide (expiry ≤ issued.addMonths 60)

/-- Annex VII, point 7.4, second subparagraph: the review can lead to a renewal only if the
    application is lodged at the earliest 12 months and at the latest 6 months before expiry. -/
def renewalPossible (applied expiry : Date) : Bool :=
  decide (applied.addMonths 6 ≤ expiry) && decide (expiry ≤ applied.addMonths 12)

/-- Annex VII, point 7.4: an application three months before expiry is too late for a
    renewal; nine months before is in time; fifteen months before is too early. -/
theorem renewal_window :
    renewalPossible ⟨2031, 10, 1⟩ ⟨2032, 1, 1⟩ = false ∧
      renewalPossible ⟨2031, 4, 1⟩ ⟨2032, 1, 1⟩ = true ∧
      renewalPossible ⟨2030, 10, 1⟩ ⟨2032, 1, 1⟩ = false := by decide

/-! ## Economic operators (Arts. 10 to 16, 19) -/

/-- Arts. 10(3), 11(3), 12(2)(a), 13(8), 14(7): the documents kept for the market surveillance
    authorities. -/
inductive Document where
  /-- Annex IV, Part A or Part B. -/
  | technicalDocumentation
  /-- Art. 21, Annex V, Part A. -/
  | declarationOfConformity
  /-- Art. 22, Annex V, Part B. -/
  | declarationOfIncorporation
  deriving DecidableEq, Repr

/-- Arts. 10(2), 11(2): the declaration drawn up for a kind of product. -/
def declarationFor (k : ProductKind) : Document :=
  if k.machineryOrRelated then .declarationOfConformity else .declarationOfIncorporation

/-- Arts. 10(3), 11(3) (manufacturer), 12(2)(a) (authorised representative), 13(8), 14(7)
    (importer: a copy of the declaration; it only ensures that the technical documentation can be
    made available). Distributors keep neither. -/
def keeps (r : Role) (k : ProductKind) : List Document :=
  match r with
  | .manufacturer | .authorisedRepresentative => [.technicalDocumentation, declarationFor k]
  | .importer => [declarationFor k]
  | _ => []

/-- Arts. 10(3), 11(3), 12(2)(a), 13(8), 14(7): end of the 10-year retention period. -/
def retentionEnd (placed : Date) : Date := placed.addMonths 120

/-- Arts. 10(3), 11(3), 12(2)(a), 13(8), 14(7): `r` must hold `doc` on `today`. -/
def mustKeep (r : Role) (k : ProductKind) (doc : Document) (placed today : Date) : Bool :=
  decide (doc ∈ keeps r k) && decide (today ≤ retentionEnd placed)

/-- Art. 10(3): the retention period never ends before placing on the market. -/
theorem placed_le_retentionEnd {placed : Date} (h : placed.Valid) :
    placed ≤ retentionEnd placed :=
  Date.toDays_le_addMonths h 120

/-- Arts. 13(8), 14(7): an importer keeps a copy of the declaration, not the technical
    documentation. -/
theorem importer_keeps (k : ProductKind) :
    declarationFor k ∈ keeps .importer k ∧ Document.technicalDocumentation ∉ keeps .importer k := by
  cases k <;> decide

/-- Arts. 11(3), 22: for partly completed machinery the manufacturer keeps a declaration of
    incorporation, never a declaration of conformity. -/
theorem partlyCompleted_incorporation :
    keeps .manufacturer .partlyCompleted =
      [.technicalDocumentation, .declarationOfIncorporation] := by decide

/-- Art. 19(1), (2): on a request of a market surveillance authority made on `request`, the
    operator must identify the operator who supplied it, or to whom it supplied, on `event`. -/
def mustIdentify (event request : Date) : Bool := decide (request ≤ event.addMonths 120)

/-- Art. 19(2): end of the period to identify a supplier or a customer (10 years after being
    supplied or supplying). -/
def identificationEnd (event : Date) : Date := event.addMonths 120

/-- Art. 19(2): the period for customers ends no earlier than that for suppliers, since an
    operator supplies after being supplied. -/
theorem identification_order {received supplied : Date} (h1 : received.Valid)
    (h2 : supplied.Valid) (h : received ≤ supplied) :
    identificationEnd received ≤ identificationEnd supplied :=
  Date.addMonths_mono h1 h2 h 120

/-- Arts. 10(7)(c), 10(8): the later of two dates. -/
def laterOf (a b : Date) : Date := if a.toDays ≤ b.toDays then b else a

/-- Art. 10(7)(c): digital instructions stay online during the expected lifetime and at least
    10 years after placing on the market. -/
def instructionsOnlineUntil (placed lifetimeEnd : Date) : Date :=
  laterOf (placed.addMonths 120) lifetimeEnd

/-- Art. 11(7)(c): digital assembly instructions stay online at least 10 years. -/
def assemblyInstructionsOnlineUntil (placed : Date) : Date := placed.addMonths 120

/-- Art. 10(7)(c): never shorter than 10 years. -/
theorem online_at_least_ten_years (placed life : Date) :
    placed.addMonths 120 ≤ instructionsOnlineUntil placed life := by
  show (placed.addMonths 120).toDays ≤ (instructionsOnlineUntil placed life).toDays
  unfold instructionsOnlineUntil laterOf
  split <;> omega

/-- Art. 10(7)(c): never shorter than the expected lifetime. -/
theorem online_covers_lifetime (placed life : Date) :
    life ≤ instructionsOnlineUntil placed life := by
  show life.toDays ≤ (instructionsOnlineUntil placed life).toDays
  unfold instructionsOnlineUntil laterOf
  split <;> omega

/-- Art. 10(8), second subparagraph: a digital EU declaration of conformity stays online for the
    expected lifetime and at least 10 years after placing on the market or putting into service. -/
def declarationOnlineUntil (placed lifetimeEnd : Date) : Date :=
  laterOf (placed.addMonths 120) lifetimeEnd

/-- Art. 11(8), second subparagraph: a digital EU declaration of incorporation stays online for at
    least 10 years after placing on the market. -/
def incorporationOnlineUntil (placed : Date) : Date := placed.addMonths 120

/-- Art. 10(7): how the instructions for use are provided. -/
structure Instructions where
  /-- Art. 10(7), first subparagraph: provided in digital format. -/
  digital : Bool := false
  /-- Art. 10(7)(a): how to access them is marked on the product, packaging or a document. -/
  accessMarked : Bool := true
  /-- Art. 10(7)(b): printable, downloadable and savable. -/
  printableDownloadable : Bool := true
  /-- Art. 10(7)(c): last day on which they are planned to be online. -/
  onlineUntil : Date := ⟨2100, 1, 1⟩
  /-- Art. 10(7), fourth subparagraph: the essential safety information is on paper. -/
  paperSafetyInformation : Bool := true
  deriving DecidableEq, Repr

/-- Art. 10(7): the instructions meet the format rules; `nonProfessionalForeseeable` says that
    the product is intended for or may foreseeably be used by non-professional users. -/
def Instructions.ok (i : Instructions) (placed lifetimeEnd : Date)
    (nonProfessionalForeseeable : Bool) : Bool :=
  (!i.digital || (i.accessMarked && i.printableDownloadable &&
      decide (instructionsOnlineUntil placed lifetimeEnd ≤ i.onlineUntil))) &&
    (!nonProfessionalForeseeable || i.paperSafetyInformation)

/-- Art. 10(7), third subparagraph: a request for paper instructions binds the manufacturer only
    if made at the time of the purchase. -/
def paperDue (requestedAtPurchase : Bool) : Bool := requestedAtPurchase

/-- Art. 10(7), third subparagraph, and Art. 11(7): last day (day number) for supplying the paper
    instructions, one month from the request (Regulation 1182/71). -/
def paperDeadline (hol : List Date) (request : Date) : Nat := periodEnd hol request (.months 1)

/-- Art. 10(7), third subparagraph: paper instructions supplied on `delivered` are in time. -/
def paperInTime (hol : List Date) (request delivered : Date) : Bool :=
  decide (delivered.toDays ≤ paperDeadline hol request)

/-- Art. 10(7): the paper deadline is never before the same date next month. -/
theorem paperDeadline_ge (hol : List Date) (request : Date) :
    (request.addMonths 1).toDays ≤ paperDeadline hol request :=
  lastDay_le_periodEnd hol request (.months 1)

/-- Art. 10(7) counterexample: digital-only instructions without paper safety information are
    unlawful for a consumer product, lawful for a professional-only product. -/
theorem consumer_needs_paper :
    ({ digital := true, paperSafetyInformation := false } : Instructions).ok
        ⟨2027, 3, 1⟩ ⟨2035, 1, 1⟩ true = false ∧
      ({ digital := true, paperSafetyInformation := false } : Instructions).ok
        ⟨2027, 3, 1⟩ ⟨2035, 1, 1⟩ false = true := by decide

/-- Art. 12(1), (2): the tasks of a manufacturer, for the mandate. -/
inductive ManufacturerTask where
  /-- Arts. 10(1), 11(1): design and construction in accordance with Annex III. -/
  | designConstruction
  /-- Arts. 10(2), 11(2): drawing up the technical documentation. -/
  | drawUpTechnicalDocumentation
  /-- Art. 12(2)(a): keeping the documents for 10 years. -/
  | keepDocuments
  /-- Art. 12(2)(b): information on reasoned request. -/
  | provideInformation
  /-- Art. 12(2)(c): cooperation with authorities. -/
  | cooperate
  /-- Arts. 10(2), 24: affixing the CE marking (delegable). -/
  | affixCE
  deriving DecidableEq, Repr

/-- Art. 12(1), second subparagraph: the tasks that cannot form part of the mandate. -/
def ManufacturerTask.delegable : ManufacturerTask → Bool
  | .designConstruction | .drawUpTechnicalDocumentation => false
  | _ => true

/-- Art. 12(2): the tasks the mandate must at least allow. -/
def mandateMinimum : List ManufacturerTask := [.keepDocuments, .provideInformation, .cooperate]

/-- Art. 12(1), (2): the mandate is valid. -/
def mandateValid (written : Bool) (tasks : List ManufacturerTask) : Bool :=
  written && tasks.all (·.delegable) && mandateMinimum.all (· ∈ tasks)

/-- Art. 12(1): a mandate including the technical documentation is invalid. -/
theorem mandate_no_techdoc (w : Bool) (ts : List ManufacturerTask)
    (h : ManufacturerTask.drawUpTechnicalDocumentation ∈ ts) : mandateValid w ts = false := by
  have : ts.all (·.delegable) = false := by
    rw [List.all_eq_false]
    exact ⟨_, h, by decide⟩
  simp [mandateValid, this]

/-- Art. 12(2): non-vacuity: the minimum written mandate is valid. -/
theorem mandateMinimum_valid : mandateValid true mandateMinimum = true := by decide

/-- Arts. 13(2), 14(2), 15(2), 16(2): what an importer or distributor checks. -/
structure SupplyChecks where
  /-- Art. 13(2): the conformity assessment procedure was carried out. -/
  conformityAssessment : Bool := true
  /-- Arts. 13(2), 14(2): the technical documentation was drawn up. -/
  technicalDocumentation : Bool := true
  /-- Arts. 13(2), 15(2)(a): the CE marking. -/
  ceMarking : Bool := true
  /-- Arts. 15(2)(b), 16(2)(a): the declaration (of conformity or incorporation) accompanies
      the product or is reachable (Arts. 10(8), 11(8)). -/
  declaration : Bool := true
  /-- Arts. 15(2)(c), 16(2)(b): instructions (or assembly instructions) accompany the product,
      in a language easily understood as determined by the Member State. -/
  instructionsInLanguage : Bool := true
  /-- Arts. 10(5), (6), 11(5), (6): the manufacturer's identification and contact details. -/
  manufacturerIdentification : Bool := true
  /-- Arts. 13(3), 14(3): the importer's contact details. -/
  importerIdentification : Bool := true
  /-- Arts. 13(2), 14(2), 15(3), 16(3): the operator considers or has reason to believe that the
      product is not in conformity. -/
  reasonToDoubt : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 13(2), 14(2): an importer may place the product on the market. -/
def importerMayPlace (k : ProductKind) (c : SupplyChecks) : Bool :=
  (!k.machineryOrRelated || (c.conformityAssessment && c.ceMarking)) &&
    c.technicalDocumentation && c.declaration && c.instructionsInLanguage &&
    c.manufacturerIdentification && !c.reasonToDoubt

/-- Arts. 15(2), 16(2): a distributor may make the product available. -/
def distributorMayMakeAvailable (k : ProductKind) (c : SupplyChecks) : Bool :=
  (!k.machineryOrRelated || c.ceMarking) && c.declaration && c.instructionsInLanguage &&
    c.manufacturerIdentification && c.importerIdentification && !c.reasonToDoubt

/-- Art. 15(2) counterexample: a distributor need not verify the technical documentation, an
    importer must (Art. 13(2)). -/
theorem distributor_not_techdoc :
    distributorMayMakeAvailable .machinery { technicalDocumentation := false } = true ∧
      importerMayPlace .machinery { technicalDocumentation := false } = false := by decide

/-- Arts. 14(2), 16(2): partly completed machinery bears no CE marking and needs none. -/
theorem partlyCompleted_no_ce :
    distributorMayMakeAvailable .partlyCompleted { ceMarking := false } = true := by decide

/-- Arts. 15(2)(a), 13(2): the CE marking is required for machinery at both stages. -/
theorem machinery_needs_ce (c : SupplyChecks) (h : c.ceMarking = false) :
    distributorMayMakeAvailable .machinery c = false ∧ importerMayPlace .machinery c = false := by
  simp [distributorMayMakeAvailable, importerMayPlace, ProductKind.machineryOrRelated, h]

/-- Arts. 10(9), 13(7), 15(5): what each operator does on a non-conformity. -/
inductive Action where
  /-- Take the corrective action itself (conformity, withdrawal or recall). -/
  | takeCorrective
  /-- Make sure that corrective action is taken (distributors). -/
  | ensureCorrective
  /-- Inform the competent national authorities immediately. -/
  | informAuthorities
  deriving DecidableEq, Repr

/-- Arts. 10(9), 11(9), 13(7), 14(6), 15(5), 16(5): the actions after placing on the market;
    the authorities are informed only if the product presents a risk. -/
def actionsAfter (r : Role) (presentsRisk : Bool) : List Action :=
  let base := match r with
    | .manufacturer | .importer => [Action.takeCorrective]
    | .distributor => [.ensureCorrective]
    | _ => []
  if presentsRisk && !base.isEmpty then base ++ [.informAuthorities] else base

/-- Art. 15(5): distributors make sure that corrective action is taken, without taking it. -/
theorem distributor_ensures (risk : Bool) :
    Action.ensureCorrective ∈ actionsAfter .distributor risk ∧
      Action.takeCorrective ∉ actionsAfter .distributor risk := by
  cases risk <;> decide

/-! ## Declarations and CE marking (Arts. 4(2), 21 to 24) -/

/-- Art. 21(3): a single EU declaration of conformity covers every Union act requiring one; the
    number of declarations for a product subject to `n` such acts. -/
def declarationsNeeded (n : Nat) : Nat := if n = 0 then 0 else 1

/-- Art. 21(3): a robot subject to this Regulation and to Directive 2014/30/EU has one
    declaration. -/
theorem one_declaration (n : Nat) (h : 1 ≤ n) : declarationsNeeded n = 1 := by
  unfold declarationsNeeded
  split <;> omega

/-- Art. 24: the facts of the CE marking of machinery or a related product. -/
structure Marking where
  /-- Art. 23: the general principles of Art. 30 of Regulation 765/2008 and its Annex II. -/
  affixing : CEAffixing := {}
  /-- Art. 24(1): affixed to the product. -/
  onProduct : Bool := true
  /-- Art. 24(1): affixing to the product is possible and warranted. -/
  productAllows : Bool := true
  /-- Art. 24(1): affixed to the packaging and to the accompanying documents. -/
  onPackagingAndDocuments : Bool := false
  /-- Art. 24(1): visible, legible and indelible. -/
  visibleLegibleIndelible : Bool := true
  /-- Art. 24(2): affixed before placing on the market or putting into service. -/
  beforePlacing : Bool := true
  /-- Art. 24(3): followed by the identification number of the notified body. -/
  notifiedBodyNumber : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 23, 24, 25c(7): the CE marking is lawful for a product of kind `k` assessed under
    module `m`; `emergencyAuthorisation` says that the product was authorised under Art. 25c(1). -/
def Marking.lawful (mk : Marking) (k : ProductKind) (m : Module)
    (emergencyAuthorisation : Bool := false) : Bool :=
  k.machineryOrRelated && !emergencyAuthorisation && mk.affixing.lawful &&
    (mk.onProduct || (!mk.productAllows && mk.onPackagingAndDocuments)) &&
    mk.visibleLegibleIndelible && mk.beforePlacing && (mk.notifiedBodyNumber == m.notifiedBody)

/-- Art. 24(3): under a module involving a notified body, the marking without its number is
    unlawful. -/
theorem nb_number_required (mk : Marking) (k : ProductKind) (m : Module)
    (hm : m.notifiedBody = true) (h : mk.notifiedBodyNumber = false) : mk.lawful k m = false := by
  simp [Marking.lawful, hm, h]

/-- Art. 24: partly completed machinery never bears the CE marking. -/
theorem partlyCompleted_never_ce (mk : Marking) (m : Module) (e : Bool) :
    mk.lawful .partlyCompleted m e = false := by
  simp [Marking.lawful, ProductKind.machineryOrRelated]

/-- Art. 25c(7): a product authorised under the emergency derogation bears no CE marking. -/
theorem emergency_no_ce (mk : Marking) (k : ProductKind) (m : Module) :
    mk.lawful k m true = false := by
  simp [Marking.lawful]

/-- Art. 24(1) counterexample: a marking only on the packaging is unlawful when the product can
    carry it. -/
theorem packaging_only_unlawful :
    ({ onProduct := false, onPackagingAndDocuments := true } : Marking).lawful .machinery .a
      = false := by decide

/-- Arts. 23, 24: non-vacuity: a CE marking on a module A machine, without number, is lawful. -/
theorem marking_witness : ({} : Marking).lawful .machinery .a = true := by decide

/-- Art. 4(2): a non-compliant product may be displayed at a trade fair only with a visible sign
    of its non-compliance. -/
def mayDisplay (complies visibleSign : Bool) : Bool := complies || visibleSign

/-! ## Emergency procedures (Arts. 25a to 25d) -/

/-- Art. 25a(1) to (3): the conditions for the emergency procedures. -/
structure Emergency where
  /-- Art. 25a(1): implementing act under Art. 28 of Regulation 2024/2747. -/
  implementingAct : Bool := false
  /-- Art. 25a(2): designated as crisis-relevant goods under Art. 18(4) of Regulation 2024/2747. -/
  crisisRelevant : Bool := false
  /-- Art. 25a(3): internal market emergency mode activated. -/
  emergencyMode : Bool := false
  deriving DecidableEq, Repr

/-- Art. 25a(1) to (3): Arts. 25b to 25e apply only if the three conditions are met. -/
def Emergency.applies (e : Emergency) : Bool :=
  e.implementingAct && e.crisisRelevant && e.emergencyMode

/-- Art. 25a: any missing condition prevents the emergency procedures. -/
theorem emergency_cumulative (e : Emergency) (h : e.emergencyMode = false) :
    e.applies = false := by
  simp [Emergency.applies, h]

/-- Art. 25c(6)(c): the end date of an authorisation cannot go beyond the last day of the
    emergency mode. -/
def authorisationEndValid (authorisationEnd modeEnd : Date) : Bool :=
  decide (authorisationEnd ≤ modeEnd)

/-- Art. 25d(5), (6): reliance on the emergency standards or common specifications; a product
    placed on the market while they applied stays deemed in conformity unless there is sufficient
    reason to believe it presents a risk. -/
def emergencyPresumption (placed modeEnd today : Date) (riskSuspected : Bool) : Bool :=
  if today ≤ modeEnd then true
  else decide (placed ≤ modeEnd) && !riskSuspected

/-- Art. 25d(5): from the day after the end of the emergency mode, a new product cannot rely on
    the emergency standards. -/
theorem no_presumption_after_mode (placed modeEnd today : Date) (h1 : modeEnd < today)
    (h2 : modeEnd < placed) (r : Bool) : emergencyPresumption placed modeEnd today r = false := by
  unfold emergencyPresumption
  have h1' : ¬ (today ≤ modeEnd) := by
    show ¬ (today.toDays ≤ modeEnd.toDays)
    have : modeEnd.toDays < today.toDays := h1
    omega
  have h2' : ¬ (placed ≤ modeEnd) := by
    show ¬ (placed.toDays ≤ modeEnd.toDays)
    have : modeEnd.toDays < placed.toDays := h2
    omega
  simp [h1', h2']

/-! ## Formal non-compliance (Art. 46) -/

/-- Art. 46(1), (2): the findings of formal non-compliance. -/
inductive FormalFinding where
  /-- Art. 46(1)(a): CE marking affixed in breach of Art. 30 of Regulation 765/2008 or Art. 24. -/
  | ceViolation
  /-- Art. 46(1)(b): CE marking not affixed. -/
  | ceMissing
  /-- Art. 46(1)(c): notified body number wrong or missing. -/
  | notifiedBodyNumber
  /-- Art. 46(1)(d): EU declaration of conformity missing or incorrect. -/
  | declarationOfConformity
  /-- Art. 46(2)(a): EU declaration of incorporation missing or incorrect. -/
  | declarationOfIncorporation
  /-- Art. 46(1)(e), (2)(b): technical documentation unavailable or incomplete. -/
  | technicalDocumentation
  /-- Art. 46(1)(f), (2)(c): identification or contact information absent, false or incomplete. -/
  | identification
  /-- Art. 46(1)(g), (2)(d): any other administrative requirement. -/
  | otherAdministrative
  deriving DecidableEq, Repr

/-- Art. 46(1), (2): the findings available for each kind of product. -/
def FormalFinding.appliesTo (f : FormalFinding) (k : ProductKind) : Bool :=
  match f with
  | .ceViolation | .ceMissing | .notifiedBodyNumber | .declarationOfConformity =>
    k.machineryOrRelated
  | .declarationOfIncorporation => !k.machineryOrRelated
  | _ => true

/-- Art. 46: the measure required of the Member State. -/
inductive FormalMeasure where
  /-- Art. 46(1), (2): require the operator to put an end to the non-compliance. -/
  | requireEnd
  /-- Art. 46(3): restrict, prohibit, recall or withdraw. -/
  | restrict
  /-- No finding: no measure under Art. 46. -/
  | noMeasure
  deriving DecidableEq, Repr

/-- Art. 46: the measure, given the findings and whether the non-compliance persists. -/
def formalMeasure (k : ProductKind) (fs : List FormalFinding) (persists : Bool) : FormalMeasure :=
  if fs.any (·.appliesTo k) then (if persists then .restrict else .requireEnd) else .noMeasure

/-- Art. 46(1)(b), (3): a missing CE marking on machinery that persists leads to restriction. -/
theorem missing_ce_persists : formalMeasure .machinery [.ceMissing] true = .restrict := by decide

/-- Art. 46(2): a missing CE marking is no finding for partly completed machinery. -/
theorem pcm_no_ce_finding : formalMeasure .partlyCompleted [.ceMissing] true = .noMeasure := by
  decide

end EuLaw.InternalMarket.Machinery
