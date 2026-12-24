import EuLawLean.InternalMarket.ToySafety
import EuLawLean.Time.Reg1182_71Periods

/-!
# Regulation (EU) 2025/2509: safety of toys

Regulation (EU) 2025/2509 of the European Parliament and of the Council of 26 November 2025 on
the safety of toys and repealing Directive 2009/48/EC, OJ L, 2025/2509, 12.12.2025, ELI
<http://data.europa.eu/eli/reg/2025/2509/oj>, CELEX 32025R2509 (the Toy Safety Regulation).

This module builds on `EuLaw.InternalMarket.ToySafety`, which models Directive 2009/48/EC, the
act this Regulation repeals. It reuses that module's dates, Annex I products, elements and
material categories, migration table, certificates, warning categories and safeguard outcome,
and proves where the rules changed.

## Version used

The text read on EUR-Lex on 24 December 2026 (status "In force"). EUR-Lex lists one
consolidated version, 02025R2509-20251212, which is the original text; it is the version used.
EUR-Lex records two corrigenda: 32025R2509R(01), in German only, and 32025R2509R(02), in
Bulgarian, Danish, Croatian, Polish, Slovak, Spanish and Swedish only. Neither has an English
version, so neither changes the English text modelled here (a third corrigendum,
32025R2509R(03), does not exist on EUR-Lex). Pending proposals were not checked; none is
modelled. No judgment of the Court of Justice is relied on.

## Staged application: what applies on 24 December 2026

Art. 59: the Regulation entered into force on 1 January 2026 (the twentieth day after
publication on 12 December 2025). It applies from 1 August 2030, except Arts. 28 to 44
(notification of conformity assessment bodies) and Arts. 49 to 55 (delegated powers, ECHA,
committee, confidentiality and penalties), which apply from 1 January 2026. On 24 December
2026 therefore:

* toys are placed on the market under Directive 2009/48/EC, which stays in force until its
  repeal on 1 August 2030 (Art. 56); the obligations of economic operators, the essential safety
  requirements, the digital product passport and market surveillance of the Regulation do not
  yet bind anyone (`applicableArticles`, `regime_today`);
* the rules on notifying authorities and notified bodies (Arts. 28 to 44), the delegation of
  power and ECHA procedure (Arts. 49 to 52), the committee (Art. 53), confidentiality (Art. 54)
  and penalties (Art. 55) do apply: for example the two-month objection period for a new
  notification (Art. 36(4)), the five-year delegation from 1 January 2026 (Art. 50(2)) and
  ECHA's duty to publish the request format before 2 February 2027 (Art. 51(3));
* Member States must notify their penalty rules by 1 August 2028 (Art. 55), the Commission must
  issue guidelines for SMEs by 1 August 2029 (Art. 24, which itself applies only from 1 August
  2030; the date is modelled as written).

All other rules are modelled as written, with the date from which they apply; the theorems
comparing them with the Directive describe the law from 1 August 2030.

## Checked figures and rules

* Art. 2(1): toys are products for use in play by children under 14; Art. 2(2), Annex I
  Part I: four excluded toys (slings and catapults, excluded by Art. 2(2)(e) of the Directive,
  are no longer excluded); Part II: 21 products that are not toys, with the Directive's
  thresholds (14 years for collectors, 20 kg, 435 mm, 500 pieces, 120 cm, 24 V) and two new
  entries, paint ball equipment (point 20) and reading and educational books for children older
  than 36 months without play value (point 21).
* Art. 3(8): five economic operators, including the fulfilment service provider.
* Art. 7(3), Art. 8(3)(a), Art. 9(8), Art. 19(2)(g), Annex IV Part II: 10 years after placing
  on the market; Art. 13(2): 10 years after placing (manufacturer) or after being supplied
  (others); Art. 7(14), Art. 9(12): personal data in the complaints register at most 5 years
  after entry.
* Art. 8(2): Art. 7(1) and drawing up the technical documentation are not delegable; Art. 8(3):
  four minimum mandate tasks; Art. 8(5): the authorised representative informs the authorities.
* Art. 9(2)(a) to (g), Art. 10(2)(a) to (d): the importer and distributor checks, including the
  digital product passport, the data carrier and the registry upload.
* Art. 12: any person who markets under its own name or trademark, or substantially modifies a
  toy already placed and makes it available, is a manufacturer; Art. 12(2) definition of
  substantial modification; Art. 12(3): not a consumer modifying their own toy.
* Art. 14(3), (4): online interfaces; dangerous product.
* Arts. 15, 16(2): presumption by harmonised standards or common specifications; conditions
  for common specifications.
* Art. 19(12)(b): digital copy within 5 working days; Annex VI Part I points (a) to (n).
* Art. 23(3), (4): release for free circulation only after verifying the unique registration
  identifier and the commodity code; verification from the later of the interconnection and
  1 August 2030.
* Art. 25(2)(a): seven hazard categories of the safety assessment.
* Art. 26: internal production control where published harmonised standards or common
  specifications covering all relevant requirements were applied; EU-type examination with
  conformity to type in the four cases of Art. 26(3); review every five years (Art. 26(4)).
* Art. 27(3): 30 days for the technical documentation, shorter for serious and immediate risk;
  Annex V points (1) to (7).
* Art. 36(4): two months for objections to a notification.
* Art. 45(7): three months for objections to a provisional national measure; Art. 47(1)(a) to
  (e): formal non-compliance.
* Art. 49(1), Art. 2(3): delegated and implementing acts apply 18 months after entry into force
  at the earliest; Art. 50(2): delegation for five years from 1 January 2026, report nine
  months before the end, opposition three months before the end; Art. 50(6): objection period
  of three months, extendable by three months; Art. 51(3): ECHA format before 2 February 2027;
  Art. 52(3), (4): ECHA opinion within 12 months, extendable once by up to 6 months; Art. 52(5):
  re-evaluation at least every 5 years; Art. 52(8): at least 4 weeks for comments.
* Art. 55: penalties notified by 1 August 2028; Art. 56: repeal on 1 August 2030; Art. 57:
  toys placed under the Directive before 1 August 2030 stay lawful, certificates valid until
  1 February 2031; Art. 58: evaluation by 1 November 2033 and every 5 years.
* Annex II Part I point 4(d): small parts also for toys resembling food; point 4(h): toys firmly
  attached to food prohibited. Part III point 4: prohibited classes (CMR 1A, 1B, 2; endocrine
  disruption 1, 2; STOT 1 single or repeated; respiratory sensitisation 1; skin sensitisation
  1A); point 5: intentional PFAS; point 6: ten bisphenols of Part D; points 7 to 11:
  non-intended presence, Part C, exemptions of point 9, conditions of point 10, precedence of
  REACH and POPs PFAS restrictions; points 13 and 14: biocides and preservatives. Part IV
  point 1: 24 V; point 10: small-part batteries only with a tool. Part V point 2: cleanable,
  now also for toys to be put in the mouth.
* Appendix Part A point 1: 19 elements, the Directive's values unchanged; point 2: five
  nitrosamine categories (0,01 and 0,1; 0,05 and 1; 0,05 and 1; 0,05 and 1; 0,02 and 1 mg/kg);
  point 3: 22 limits for 14 substances, for all toys, bisphenol A 0,005 mg/l; point 4: 59
  prohibited fragrances, traces up to 10 mg/kg; point 5: Part B fragrances in toys for under
  36 months or for the mouth up to 10 mg/kg; Part B point 1: 65 fragrances named above
  10 mg/kg; point 2: entries 41 to 51 and 53 to 55 of Part A point 4 and 1 to 9 of Part B in
  games. Part C: nickel and cobalt uses. Part D: ten bisphenols.
* Annex III: pictograms at least 10 mm, x-height at least 1,2 mm, 0,9 mm on packaging whose
  largest surface is under 80 cm2; the eleven warnings.

## Assumptions

* Periods of years and months run with `Date.addMonths`; a retention period "of 10 years
  after" and the 5-year cap on personal data include the anniversary date. "Before 2 February
  2027" is strict; "by" a date includes it.
* Art. 59 is read article by article: an article applies from 1 January 2026 if its number is
  in 28 to 44 or 49 to 55, otherwise from 1 August 2030. Art. 24 and Art. 51(3) are modelled as
  dates even where the article itself is not yet applicable.
* Annex I Part II is read as a closed list for the new entries; "play value" and "intended for
  children older than 36 months" are Boolean inputs.
* Art. 12(1) is read as applying to any person, including an authorised representative or a
  fulfilment service provider; the consumer exception of Art. 12(3) is a separate actor.
* Annex II Part III: the prohibition of point 4 is read per substance by its harmonised
  classification, without any concentration threshold; point 7 (non-intended, technically
  unavoidable presence, general safety requirement still met) is a Boolean input; point 9(d)
  includes the proviso on more protective restrictions in the Appendix as an input. Point 11 is
  read as displacing point 5 where a REACH or POPs restriction on the PFAS exists. Point 10 is
  the condition for a Part C listing, modelled as a separate check.
* Part A point 2: a toy may fall in several categories (a balloon for a child under 36 months);
  each applicable limit must be met. "Higher than" is strict, so a value equal to the limit is
  allowed (the Directive prohibited a value equal to 0,05 mg/kg).
* Part A point 3 entries are in thousandths of the unit; the unit is recorded per entry.
* Fragrances: a fragrance of Part A point 4 is acceptable only if technically unavoidable and at
  most 10 mg/kg, unless the games derogation applies. The labelling duty of Part B point 1
  applies above 10 mg/kg.

Not modelled: the definitions not used below (Art. 3), the qualitative obligations of
Arts. 4(2) second subparagraph, 5, 7(4), 7(7), 7(10) to (13), 9(5), (6), (9) to (11), 10(1),
(4), (6), 11(1) to (3) (Boolean inputs at most), Art. 14(1), (2), (5), the procedure for
adopting common specifications (Art. 16(3) to (5)), Art. 18(4), the technical design of the
digital product passport (Arts. 20, 21 beyond Art. 20(4)), Art. 22(3), Art. 23(5), (6) and
Annex VII, the content of Annex IV, the requirements for notified bodies (Arts. 29 to 35, 37 to
44 beyond Arts. 34(4) and 36(4)), Art. 45(1) to (6), (8), (9) beyond the objection period,
Art. 48(2), the subject matter of delegated acts (Art. 49(2) to (10)), Art. 50(3) to (5),
Art. 51(1), (2), Art. 52(1), (2), (6), (7), Arts. 53 and 54, the qualitative requirements of
Annex II Parts I, II, IV and VI, the classification of individual substances, the list of the
65 labelled fragrances by name, and Annex VIII.
-/

namespace EuLaw.InternalMarket.ToySafetyRegulation

open EuLaw.Time
open EuLaw.Chemicals.CLP (CmrKind CmrCat)

/-! ## Dates and staged application (Arts. 24, 50, 51, 55 to 59) -/

/-- Art. 59: published in the Official Journal on 12 December 2025 (reused from the Directive's
    module). -/
def published : Date := ToySafety.regPublished

/-- Art. 59 first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := ToySafety.regInForce

/-- Art. 59 third paragraph: Arts. 28 to 44 and 49 to 55 apply from 1 January 2026. -/
def earlyApplication : Date := ⟨2026, 1, 1⟩

/-- Art. 59 second paragraph, Art. 56: general application and repeal of the Directive on
    1 August 2030. -/
def application : Date := ToySafety.repealDate

/-- Art. 59: the Regulation entered into force on the very day its early articles started to
    apply. -/
theorem inForce_eq_earlyApplication : inForce = earlyApplication := by decide

/-- Art. 59 third paragraph: the articles that apply from 1 January 2026. -/
def earlyArticles : List Nat := (List.range 17).map (· + 28) ++ (List.range 7).map (· + 49)

/-- Art. 59: the early articles are Arts. 28 to 44 and 49 to 55. -/
theorem earlyArticles_eq : earlyArticles =
    [28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44,
      49, 50, 51, 52, 53, 54, 55] := by decide

/-- Art. 59: the date from which Article `n` applies. -/
def appliesFrom (n : Nat) : Date := if n ∈ earlyArticles then earlyApplication else application

/-- Art. 59: whether Article `n` applies on day `d`. -/
def articleApplies (n : Nat) (d : Date) : Bool := decide (appliesFrom n ≤ d)

/-- Art. 59: the articles of the Regulation (1 to 59) that apply on day `d`. -/
def applicableArticles (d : Date) : List Nat :=
  ((List.range 59).map (· + 1)).filter (fun n => articleApplies n d)

/-- The reference date of this module: 24 December 2026. -/
def today : Date := ⟨2026, 12, 24⟩

/-- Art. 59: on 24 December 2026 exactly Arts. 28 to 44 and 49 to 55 apply. -/
theorem applicable_today : applicableArticles today = earlyArticles := by decide

/-- Art. 59: from 1 August 2030 every article applies. -/
theorem all_apply_from_application (n : Nat) (d : Date) (h : application ≤ d) :
    articleApplies n d = true := by
  have e : earlyApplication.toDays ≤ application.toDays := by decide
  have h' : application.toDays ≤ d.toDays := h
  unfold articleApplies appliesFrom
  split
  · exact decide_eq_true (show earlyApplication.toDays ≤ d.toDays by omega)
  · exact decide_eq_true h

/-- Arts. 56, 57(1), 59, read with Art. 54 of the Directive: on 24 December 2026 a toy placed
    on the market must conform to Directive 2009/48/EC, not to this Regulation. -/
theorem regime_today :
    ToySafety.acceptedRegimes today = [ToySafety.Regime.dir2009_48] := by decide

/-- Arts. 56, 59: a toy placed on or after 1 August 2030 must conform to this Regulation. -/
theorem regime_from_application (placed : Date) (h : application ≤ placed) :
    ToySafety.acceptedRegimes placed = [ToySafety.Regime.reg2025_2509] :=
  ToySafety.after_repeal placed h

/-- Art. 24: SME guidelines on the digital product passport no later than 1 August 2029. -/
def smeGuidelinesDeadline : Date := ⟨2029, 8, 1⟩

/-- Art. 51(3): ECHA publishes the request format and guidance before 2 February 2027. -/
def echaFormatBefore : Date := ⟨2027, 2, 2⟩

/-- Art. 51(3): ECHA is still in time on `d` (strictly before 2 February 2027). -/
def echaFormatInTime (d : Date) : Bool := decide (d < echaFormatBefore)

/-- Art. 55: Member States notify their penalty rules by 1 August 2028. -/
def penaltiesNotification : Date := ⟨2028, 8, 1⟩

/-- Art. 58(1): the `k`-th evaluation (k = 0 for the first) is due by 1 November 2033 plus
    5 k years. -/
def evaluationDue (k : Nat) : Date := ⟨2033 + 5 * k, 11, 1⟩

/-- Art. 50(2): end of the `k`-th five-year period of delegation from 1 January 2026 (k = 0 for
    the first), with tacit extension. -/
def delegationEnd (k : Nat) : Date := earlyApplication.addMonths (60 * (k + 1))

/-- Art. 50(2): report on the first period of delegation not later than nine months before its
    end. -/
def delegationReportDeadline : Date := ⟨2030, 4, 1⟩

/-- Art. 50(2): Parliament or Council may oppose the first tacit extension not later than three
    months before the end of the period. -/
def oppositionDeadline : Date := ⟨2030, 10, 1⟩

/-- Art. 50(2): the first period ends on 1 January 2031; the report is due nine months, and the
    opposition three months, before that day. -/
theorem delegation_dates :
    delegationEnd 0 = ⟨2031, 1, 1⟩ ∧
      delegationReportDeadline.addMonths 9 = delegationEnd 0 ∧
      oppositionDeadline.addMonths 3 = delegationEnd 0 := by decide

/-- Arts. 24, 51(3), 55, 56, 57(3), 58: the dates of the Regulation are in order. -/
theorem dates_ordered :
    published < inForce ∧ inForce ≤ today ∧ today < echaFormatBefore ∧
      echaFormatBefore < penaltiesNotification ∧ penaltiesNotification < smeGuidelinesDeadline ∧
      smeGuidelinesDeadline < application ∧ application < ToySafety.certificateCap ∧
      ToySafety.certificateCap < evaluationDue 0 := by decide

/-- Art. 50(6): end of the period for objections to a delegated act, three months after its
    notification, or six where Parliament or Council extends it. -/
def delegatedObjectionEnd (hol : List Date) (notified : Date) (extended : Bool) : Date :=
  Reg1182_71.periodEndDate hol notified (.months (if extended then 6 else 3))

/-- Art. 50(6): a delegated act enters into force only if no objection was raised within the
    period, or if both Parliament and Council said early that they will not object. -/
def delegatedActMayEnterIntoForce (hol : List Date) (notified : Date) (extended : Bool)
    (objection : Option Date) (bothWaived : Bool) (d : Date) : Bool :=
  objection.isNone && (bothWaived || decide (delegatedObjectionEnd hol notified extended < d))

/-- Art. 49(1) fourth subparagraph, Art. 2(3): earliest date of application of a delegated act
    on the passport (or an implementing act on whether a product is a toy): 18 months after its
    entry into force, unless an earlier date is duly justified. -/
def earliestActApplication (actInForce : Date) (dulyJustified : Bool) (proposed : Date) :
    Date :=
  if dulyJustified then proposed else
    if actInForce.addMonths 18 ≤ proposed then proposed else actInForce.addMonths 18

/-- Art. 52(3), (4): deadline for an ECHA opinion on a request for assessment: 12 months from
    receipt, extended once by up to 6 months where information is needed from a third party or
    requests are numerous. -/
def echaOpinionDeadline (hol : List Date) (received : Date) (extensionMonths : Nat) : Date :=
  Reg1182_71.periodEndDate hol received (.months (12 + min extensionMonths 6))

/-- Art. 52(3), (4): the ECHA opinion is never due later than 18 months after receipt (before
    the Art. 3(4) adjustment of Regulation 1182/71). -/
theorem echa_extension_capped (e : Nat) : 12 + min e 6 ≤ 18 := by omega

/-- Art. 52(5): ECHA re-evaluates a Part C listing at least every 5 years from the entry into
    force of the delegated act. -/
def reEvaluationDue (delegatedActInForce : Date) (k : Nat) : Date :=
  delegatedActInForce.addMonths (60 * (k + 1))

/-- Art. 52(8): the comment period on a draft ECHA opinion is valid if at least 4 weeks. -/
def commentPeriodOk (days : Nat) : Bool := decide (28 ≤ days)

/-- Art. 36(4): end of the two-month period for objections to the notification of a conformity
    assessment body (applicable since 1 January 2026). -/
def notificationObjectionEnd (hol : List Date) (notified : Date) : Date :=
  Reg1182_71.periodEndDate hol notified (.months 2)

/-- Art. 36(4): the body may act as a notified body on day `d` only if no objection was raised
    within two months and that period has expired. -/
def mayActAsNotifiedBody (hol : List Date) (notified : Date) (objection : Option Date)
    (d : Date) : Bool :=
  let timely := match objection with
    | some o => decide (o ≤ notificationObjectionEnd hol notified)
    | none => false
  !timely && decide (notificationObjectionEnd hol notified < d)

/-- Art. 34(4): subcontracting or recourse to a subsidiary only with the agreement of the
    client. -/
def maySubcontract (clientAgreed : Bool) : Bool := clientAgreed

/-! ## Scope (Art. 2, Annex I) -/

/-- Annex I Part II: products that are not toys. Points 1 to 19 repeat Annex I of the
    Directive with the same criteria (`ToySafety.AnnexIProduct`); points 20 and 21 are new. -/
inductive NotAToy where
  /-- Annex I Part II points 1 to 19, as in Annex I of the Directive. -/
  | asInDirective (p : ToySafety.AnnexIProduct)
  /-- Annex I Part II point 20: paint ball equipment. -/
  | paintBall
  /-- Annex I Part II point 21: reading and educational books, by whether they are intended for
      children older than 36 months and have a play value. -/
  | book (forOver36Months playValue : Bool)
  deriving DecidableEq, Repr

/-- Annex I Part II: whether the product is excluded as not being a toy. -/
def NotAToy.excluded : NotAToy → Bool
  | .asInDirective p => p.excluded
  | .paintBall => true
  | .book o v => o && !v

/-- Annex I Part I: excluded toys, by the categories of Art. 2(2) of the Directive. Slings and
    catapults are not listed in Part I and are now within scope. -/
def excludedToy : ToySafety.ExcludedToy → Bool
  | .slingOrCatapult => false
  | _ => true

/-- Art. 2: facts on a product. -/
structure Product where
  /-- Art. 2(1): designed or intended for use in play by children under 14. -/
  forPlayUnder14 : Bool := true
  /-- Annex I Part II entry, if any. -/
  annexII : Option NotAToy := none
  /-- Annex I Part I entry, if any (by the Directive's categories). -/
  annexIPartI : Option ToySafety.ExcludedToy := none
  deriving DecidableEq, Repr

/-- Art. 2(1), (2) and Annex I. -/
def scope (p : Product) : ToySafety.Scope :=
  if !p.forPlayUnder14 then .notAToy
  else if (p.annexII.map NotAToy.excluded).getD false then .notAToy
  else if (p.annexIPartI.map excludedToy).getD false then .excludedToy
  else .covered

/-- A product described under the Directive, read under the Regulation. -/
def Product.ofDirective (p : ToySafety.Product) : Product :=
  { forPlayUnder14 := p.forPlayUnder14, annexII := p.annexI.map .asInDirective,
    annexIPartI := p.excludedToy }

/-- Art. 2, Annex I: slings and catapults, excluded by Art. 2(2)(e) of the Directive, are toys
    covered by the Regulation. -/
theorem sling_now_covered :
    ToySafety.scope { excludedToy := some .slingOrCatapult } = .excludedToy ∧
      scope (.ofDirective { excludedToy := some .slingOrCatapult }) = .covered := by decide

/-- Art. 2, Annex I: apart from slings and catapults, every product described under the
    Directive has the same scope under the Regulation. -/
theorem scope_unchanged (p : ToySafety.Product)
    (h : p.excludedToy ≠ some .slingOrCatapult) :
    scope (.ofDirective p) = ToySafety.scope p := by
  rcases p with ⟨f, a, e⟩
  cases f <;> cases a <;> (rcases e with _ | e) <;> (try cases e) <;>
    simp_all [scope, ToySafety.scope, Product.ofDirective, NotAToy.excluded, excludedToy] <;>
    (try split) <;> simp_all

/-- Annex I Part II point 21: a picture book with play value is still a toy, a reading book
    without play value for children older than 36 months is not. -/
theorem books :
    scope { annexII := some (.book true true) } = .covered ∧
      scope { annexII := some (.book true false) } = .notAToy ∧
      scope { annexII := some (.book false false) } = .covered := by decide

/-! ## Economic operators (Arts. 3 and 7 to 13) -/

/-- Art. 3(3) to (8): economic operators. -/
inductive Operator where
  /-- Art. 3(3). -/
  | manufacturer
  /-- Art. 3(4). -/
  | authorisedRepresentative
  /-- Art. 3(5). -/
  | importer
  /-- Art. 3(6). -/
  | distributor
  /-- Art. 3(7), new: fulfilment service provider (Art. 3(11) of Regulation 2019/1020). -/
  | fulfilmentServiceProvider
  deriving DecidableEq, Repr

/-- Art. 3(8): the operator roles of the Directive map onto the Regulation's. -/
def Operator.ofDirective : ToySafety.Operator → Operator
  | .manufacturer => .manufacturer
  | .authorisedRepresentative => .authorisedRepresentative
  | .importer => .importer
  | .distributor => .distributor

/-- Art. 3(7), (8): the fulfilment service provider is the one new economic operator. -/
theorem fulfilment_new (o : ToySafety.Operator) :
    Operator.ofDirective o ≠ .fulfilmentServiceProvider := by cases o <;> decide

/-- Art. 12(2): a modification after placing on the market, physical or digital, is
    substantial where not foreseen or planned by the manufacturer and it affects safety by
    creating a new hazard or increasing an existing risk. -/
def substantialModification (foreseenByManufacturer newHazard increasedRisk : Bool) : Bool :=
  !foreseenByManufacturer && (newHazard || increasedRisk)

/-- Art. 12: who acts. -/
inductive Actor where
  /-- An economic operator, or another natural or legal person acting commercially. -/
  | operator (o : Operator)
  /-- Art. 12(3): a consumer or other end user modifying their own toy. -/
  | consumer
  deriving DecidableEq, Repr

/-- Art. 12(1), (3): the role a person has for the purposes of the Regulation; `none` for a
    consumer, who never becomes a manufacturer. -/
def effectiveRole (a : Actor) (ownNameOrMark substantialModAndMakesAvailable : Bool) :
    Option Operator :=
  match a with
  | .consumer => none
  | .operator o =>
    if ownNameOrMark || substantialModAndMakesAvailable then some .manufacturer else some o

/-- Art. 12(1), compared with Art. 8 of the Directive: an authorised representative that
    places a toy under its own name was not requalified by the Directive but is a manufacturer
    under the Regulation. -/
theorem art12_wider :
    ToySafety.effectiveRole .authorisedRepresentative true false = .authorisedRepresentative ∧
      effectiveRole (.operator .authorisedRepresentative) true false = some .manufacturer :=
  ⟨rfl, rfl⟩

/-- Art. 12(3): a consumer who substantially modifies their own toy is never a manufacturer. -/
theorem consumer_never_manufacturer (a b : Bool) : effectiveRole .consumer a b = none := rfl

/-- Arts. 7(3), 8(3)(a), 9(8): what each operator keeps or makes available for 10 years. -/
inductive Record where
  /-- Art. 27, Annex V. -/
  | technicalDocumentation
  /-- Art. 19. -/
  | digitalProductPassport
  /-- Art. 9(8): the unique product identifier. -/
  | uniqueProductIdentifier
  deriving DecidableEq, Repr

/-- Art. 7(3) (manufacturer), Art. 8(3)(a) (authorised representative), Art. 9(8) (importer:
    the unique product identifier, and it ensures the technical documentation can be made
    available). The EU declaration of conformity of the Directive has no counterpart: the
    passport replaces it. -/
def keeps : Operator → List Record
  | .manufacturer => [.technicalDocumentation, .digitalProductPassport]
  | .authorisedRepresentative => [.technicalDocumentation, .digitalProductPassport]
  | .importer => [.uniqueProductIdentifier]
  | _ => []

/-- Arts. 7(3), 8(3)(a), 9(8), 19(2)(g): whether `op` must hold `r` on `today`; the period of
    10 years after placing is `ToySafety.retentionEnd`. -/
def mustKeep (op : Operator) (r : Record) (placed today : Date) : Bool :=
  decide (r ∈ keeps op) && decide (today ≤ ToySafety.retentionEnd placed)

/-- Art. 9(8), compared with Art. 6(8) of the Directive: the importer kept a copy of the EU
    declaration of conformity; now it keeps the unique product identifier. -/
theorem importer_keeps_identifier :
    ToySafety.Document.declarationOfConformity ∈ ToySafety.keeps .importer ∧
      keeps .importer = [.uniqueProductIdentifier] := by decide

/-- Art. 13(2): end of the period during which suppliers and customers must be identified: 10
    years after placing (manufacturer) or after being supplied (other operators). -/
def identificationEnd (op : Operator) (placed supplied : Date) : Date :=
  match op with
  | .manufacturer => ToySafety.identificationEnd .manufacturer placed supplied
  | _ => ToySafety.identificationEnd .distributor placed supplied

/-- Art. 13(2), compared with Art. 9 of the Directive: the periods are unchanged for the four
    roles of the Directive. -/
theorem identification_unchanged (o : ToySafety.Operator) (p s : Date) :
    identificationEnd (.ofDirective o) p s = ToySafety.identificationEnd o p s := by
  cases o <;> rfl

/-- Art. 7(14), Art. 9(12): personal data in the internal register of complaints are kept only
    as long as necessary and no longer than 5 years after entry. -/
def mayKeepPersonalData (entered today : Date) (stillNecessary : Bool) : Bool :=
  stillNecessary && decide (today ≤ entered.addMonths 60)

/-- Art. 8(3): the tasks the mandate of an authorised representative must at least allow. -/
inductive MandateTask where
  /-- Art. 8(3)(a): keep the technical documentation and ensure the passport is available. -/
  | keepDocumentationAndPassport
  /-- Art. 8(3)(b). -/
  | provideInformation
  /-- Art. 8(3)(c). -/
  | cooperate
  /-- Art. 8(3)(d), new: inform authorities through the Safety Business Gateway. -/
  | informThroughGateway
  deriving DecidableEq, Repr

/-- Art. 8(3): the minimum content of the mandate. -/
def mandateMinimum : List MandateTask :=
  [.keepDocumentationAndPassport, .provideInformation, .cooperate, .informThroughGateway]

/-- Art. 8(3) compared with Art. 5(3) of the Directive: one more minimum task. -/
theorem mandate_grows : mandateMinimum.length = ToySafety.mandateMinimum.length + 1 := rfl

/-- Art. 8(2): the tasks that cannot be entrusted (Art. 7(1) design and manufacture, drawing up
    the technical documentation) are those of Art. 5(2) of the Directive. -/
theorem nondelegable_unchanged :
    ToySafety.delegable .designAndManufacture = false ∧
      ToySafety.delegable .drawUpTechnicalDocumentation = false := ⟨rfl, rfl⟩

/-- Art. 9(2), (3): what the importer ensures before placing a toy on the market. -/
structure ImporterChecks where
  /-- Art. 9(2)(a): conformity assessment carried out and technical documentation drawn up. -/
  assessmentAndDocumentation : Bool := true
  /-- Art. 9(2)(b): instructions, safety information and warnings in the required language. -/
  instructionsAndWarnings : Bool := true
  /-- Art. 9(2)(c): digital product passport created. -/
  passportCreated : Bool := true
  /-- Art. 9(2)(d): data carrier affixed (Art. 19(7)). -/
  dataCarrier : Bool := true
  /-- Art. 9(2)(e): identifiers uploaded to the registry (Art. 22(1)). -/
  registryUpload : Bool := true
  /-- Art. 9(2)(f): CE marking affixed (Art. 18(1)). -/
  ceMarking : Bool := true
  /-- Art. 9(2)(g): Art. 7(5) identification number and Art. 7(6) manufacturer contact. -/
  identificationAndContact : Bool := true
  /-- Art. 9(4): the importer's own name and addresses. -/
  importerContact : Bool := true
  /-- Art. 9(3): the importer considers or has reason to believe that the toy does not
      conform. -/
  reasonToBelieveNonConforming : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(1) to (4): the importer may place the toy on the market. -/
def ImporterChecks.mayPlace (c : ImporterChecks) : Bool :=
  c.assessmentAndDocumentation && c.instructionsAndWarnings && c.passportCreated &&
    c.dataCarrier && c.registryUpload && c.ceMarking && c.identificationAndContact &&
    c.importerContact && !c.reasonToBelieveNonConforming

/-- Art. 9(2)(c), compared with Art. 6(2) of the Directive: an importer that made every check
    of the Directive may not place a toy without a digital product passport. -/
theorem importer_needs_passport :
    ({} : ToySafety.ImporterChecks).mayPlace = true ∧
      ({ passportCreated := false } : ImporterChecks).mayPlace = false := by decide

/-- Art. 10(2), (3): what the distributor verifies before making a toy available. -/
structure DistributorChecks where
  /-- Art. 10(2)(a): instructions, safety information and warnings in the required language. -/
  instructionsAndWarnings : Bool := true
  /-- Art. 10(2)(b): data carrier affixed. -/
  dataCarrier : Bool := true
  /-- Art. 10(2)(c): CE marking affixed. -/
  ceMarking : Bool := true
  /-- Art. 10(2)(d): the manufacturer complied with Art. 7(2) second subparagraph, 7(5), (6)
      and (12). -/
  manufacturerComplied : Bool := true
  /-- Art. 10(2)(d): the importer complied with Art. 9(4); `none` where no importer is
      involved. -/
  importerComplied : Option Bool := none
  /-- Art. 10(3). -/
  reasonToBelieveNonConforming : Bool := false
  deriving DecidableEq, Repr

/-- Art. 10(2), (3): the distributor may make the toy available. -/
def DistributorChecks.mayMakeAvailable (c : DistributorChecks) : Bool :=
  c.instructionsAndWarnings && c.dataCarrier && c.ceMarking && c.manufacturerComplied &&
    c.importerComplied.getD true && !c.reasonToBelieveNonConforming

/-- Art. 10(2)(b): no data carrier, no distribution. -/
theorem distributor_needs_carrier (c : DistributorChecks) (h : c.dataCarrier = false) :
    c.mayMakeAvailable = false := by
  simp [DistributorChecks.mayMakeAvailable, h]

/-- Art. 11(4): a fulfilment service provider may support the making available of a toy unless
    it considers or has reason to believe, on information from authorities or operators, that
    the toy does not conform. -/
def fulfilmentMaySupport (reasonToBelieveNonConforming : Bool) : Bool :=
  !reasonToBelieveNonConforming

/-- Arts. 7(9), 8(5), 9(3), (7), 10(3), (5): actions owed by an operator. -/
inductive Action where
  /-- Arts. 7(9), 9(7): take the corrective measures (conformity, withdrawal, recall). -/
  | takeCorrectiveMeasures
  /-- Art. 10(5): ensure the corrective measures are taken. -/
  | ensureCorrectiveMeasures
  /-- Arts. 9(7)(a), 10(3)(a): inform the manufacturer (or importer). -/
  | informSupplier
  /-- Arts. 7(9)(a), 8(5), 9(7)(c), 10(5)(a): inform the market surveillance authorities,
      through the Safety Business Gateway. -/
  | informAuthorities
  /-- Arts. 7(9)(b), 9(7)(b), 10(5)(b): inform consumers under Art. 35 or 36 of Regulation
      2023/988. -/
  | informConsumers
  deriving DecidableEq, Repr

/-- Arts. 7(9), 8(5), 9(7), 10(5): actions owed by an operator who considers or has reason to
    believe that a toy it placed or made available is not in conformity (`reasonToBelieve`) or
    presents a risk (`presentsRisk`). A risk is treated as implying a reason to act. -/
def requiredActions (op : Operator) (reasonToBelieve presentsRisk : Bool) : List Action :=
  let corrective : List Action :=
    if reasonToBelieve || presentsRisk then
      match op with
      | .manufacturer | .importer => [.takeCorrectiveMeasures]
      | .distributor => [.ensureCorrectiveMeasures]
      | _ => []
    else []
  let onRisk : List Action :=
    if presentsRisk then
      match op with
      | .manufacturer => [.informAuthorities, .informConsumers]
      | .importer => [.informSupplier, .informConsumers, .informAuthorities]
      | .distributor => [.informAuthorities, .informConsumers]
      | _ => []
    else []
  let representative : List Action :=
    if op == .authorisedRepresentative && (reasonToBelieve || presentsRisk) then
      [.informAuthorities] else []
  corrective ++ onRisk ++ representative

/-- Art. 7(9)(b), compared with Art. 4(8) of the Directive: a manufacturer of a toy presenting a
    risk must now also inform consumers. -/
theorem manufacturer_informs_consumers :
    Action.informConsumers ∈ requiredActions .manufacturer true true ∧
      ToySafety.requiredActions .manufacturer true true =
        [.takeCorrectiveMeasures, .informAuthorities] := by decide

/-- Art. 8(5), compared with the Directive: the authorised representative must inform the
    authorities, which the Directive did not require. -/
theorem representative_informs :
    requiredActions .authorisedRepresentative true false = [.informAuthorities] ∧
      ToySafety.requiredActions .authorisedRepresentative true true = [] := by decide

/-! ## Online marketplaces (Art. 14) -/

/-- Art. 14(3): the online interface lets operators show the CE marking, the warnings before
    purchase and the data carrier or weblink to the passport. -/
def interfaceCompliant (ceMarking warnings passportLink : Bool) : Bool :=
  ceMarking && warnings && passportLink

/-- Art. 14(4): a toy is a dangerous product for Art. 22 of Regulation 2023/988 if it fails the
    particular safety requirements, or meets them but poses a risk to health and safety. -/
def dangerousProduct (meetsParticular posesRisk : Bool) : Bool := !meetsParticular || posesRisk

/-- Art. 14(4): conformity with Annex II is not enough to escape the notion of dangerous
    product. -/
theorem compliant_can_be_dangerous : dangerousProduct true true = true := rfl

/-! ## Essential safety requirements (Art. 5, Annex II) -/

/-- Annex II, Appendix Part A point 1: migration limits in µg/kg (the table gives mg/kg). -/
def migrationLimit : ToySafety.Element → ToySafety.MaterialCategory → Nat
  | .aluminium, .dry => 2250000 | .aluminium, .liquid => 560000
  | .aluminium, .scrapedOff => 28130000
  | .antimony, .dry => 45000 | .antimony, .liquid => 11300 | .antimony, .scrapedOff => 560000
  | .arsenic, .dry => 3800 | .arsenic, .liquid => 900 | .arsenic, .scrapedOff => 47000
  | .barium, .dry => 1500000 | .barium, .liquid => 375000 | .barium, .scrapedOff => 18750000
  | .boron, .dry => 1200000 | .boron, .liquid => 300000 | .boron, .scrapedOff => 15000000
  | .cadmium, .dry => 1300 | .cadmium, .liquid => 300 | .cadmium, .scrapedOff => 17000
  | .chromiumIII, .dry => 37500 | .chromiumIII, .liquid => 9400
  | .chromiumIII, .scrapedOff => 460000
  | .chromiumVI, .dry => 20 | .chromiumVI, .liquid => 5 | .chromiumVI, .scrapedOff => 53
  | .cobalt, .dry => 10500 | .cobalt, .liquid => 2600 | .cobalt, .scrapedOff => 130000
  | .copper, .dry => 622500 | .copper, .liquid => 156000 | .copper, .scrapedOff => 7700000
  | .lead, .dry => 2000 | .lead, .liquid => 500 | .lead, .scrapedOff => 23000
  | .manganese, .dry => 1200000 | .manganese, .liquid => 300000
  | .manganese, .scrapedOff => 15000000
  | .mercury, .dry => 7500 | .mercury, .liquid => 1900 | .mercury, .scrapedOff => 94000
  | .nickel, .dry => 75000 | .nickel, .liquid => 18800 | .nickel, .scrapedOff => 930000
  | .selenium, .dry => 37500 | .selenium, .liquid => 9400 | .selenium, .scrapedOff => 460000
  | .strontium, .dry => 4500000 | .strontium, .liquid => 1125000
  | .strontium, .scrapedOff => 56000000
  | .tin, .dry => 15000000 | .tin, .liquid => 3750000 | .tin, .scrapedOff => 180000000
  | .organicTin, .dry => 900 | .organicTin, .liquid => 200 | .organicTin, .scrapedOff => 12000
  | .zinc, .dry => 3750000 | .zinc, .liquid => 938000 | .zinc, .scrapedOff => 46000000

/-- Appendix Part A point 1, compared with Annex II Part III point 13 of the Directive as last
    amended: the 57 migration limits are unchanged. -/
theorem migration_unchanged (e : ToySafety.Element) (c : ToySafety.MaterialCategory) :
    migrationLimit e c = ToySafety.migrationLimit e c := by
  cases e <;> cases c <;> rfl

/-- Appendix Part A point 1: the measured migration (µg/kg) respects the limits, unless the
    last paragraph disapplies them; the Directive's check applies unchanged. -/
def migrationOk (cat : ToySafety.MaterialCategory) (hazardExcluded : Bool)
    (measured : List (ToySafety.Element × Nat)) : Bool :=
  hazardExcluded || measured.all (fun m => decide (m.2 ≤ migrationLimit m.1 cat))

/-- Appendix Part A point 2: categories of toys with nitrosamine limits. -/
inductive NitrosamineCategory where
  /-- Point 2(a): under 36 months and intended or likely to be placed into the mouth. -/
  | under36Mouth
  /-- Point 2(b): under 36 months, not covered by (a). -/
  | under36Other
  /-- Point 2(c): 36 months and over and intended to be placed into the mouth. -/
  | over36Mouth
  /-- Point 2(d). -/
  | balloon
  /-- Point 2(e): finger paints, slimes and putties. -/
  | fingerPaintSlimePutty
  deriving DecidableEq, Repr

/-- Appendix Part A point 2: limits (N-nitrosamines, N-nitrosatable substances), µg/kg. -/
def nitrosamineLimits : NitrosamineCategory → Nat × Nat
  | .under36Mouth => (10, 100)
  | .under36Other => (50, 1000)
  | .over36Mouth => (50, 1000)
  | .balloon => (50, 1000)
  | .fingerPaintSlimePutty => (20, 1000)

/-- Appendix Part A point 2: the categories a toy falls in. -/
def nitrosamineCategories (under36 intendedOrLikelyMouth forMouth balloon fingerPaint : Bool) :
    List NitrosamineCategory :=
  (if under36 && intendedOrLikelyMouth then [.under36Mouth] else []) ++
  (if under36 && !intendedOrLikelyMouth then [.under36Other] else []) ++
  (if !under36 && forMouth then [.over36Mouth] else []) ++
  (if balloon then [.balloon] else []) ++
  (if fingerPaint then [.fingerPaintSlimePutty] else [])

/-- Appendix Part A point 2: migration (µg/kg) not higher than every applicable limit. -/
def nitrosaminesOk (cats : List NitrosamineCategory) (nitrosamines nitrosatable : Nat) : Bool :=
  cats.all (fun c => decide (nitrosamines ≤ (nitrosamineLimits c).1) &&
    decide (nitrosatable ≤ (nitrosamineLimits c).2))

/-- Appendix Part A point 2(a), compared with Annex II Part III point 8 of the Directive: a
    teether for babies releasing 0,03 mg/kg nitrosamines met the Directive (below 0,05) and fails
    the Regulation (above 0,01). -/
theorem teether_nitrosamines :
    ToySafety.nitrosaminesOk true 30 0 = true ∧
      nitrosaminesOk (nitrosamineCategories true true true false false) 30 0 = false := by
  decide

/-- Appendix Part A point 2(b), compared with the Directive: the Regulation is not stricter at
    every value. A rattle releasing exactly 0,05 mg/kg was prohibited ("0,05 mg/kg or more")
    and is allowed ("higher than" 0,05 mg/kg). -/
theorem nitrosamines_boundary :
    ToySafety.nitrosaminesOk true 50 0 = false ∧
      nitrosaminesOk (nitrosamineCategories true false false false false) 50 0 = true := by
  decide

/-- Appendix Part A point 2(d), (e): balloons and finger paints for older children had no
    nitrosamine limit under the Directive and have one now. -/
theorem balloon_now_limited :
    ToySafety.nitrosaminesOk false 60 0 = true ∧
      nitrosaminesOk (nitrosamineCategories false false false true false) 60 0 = false := by
  decide

/-- Appendix Part A point 3: substances with limit values for all toys. -/
inductive PartASubstance where
  | tcep | tcpp | tdcp | formamide | benzisothiazolinone | chloromethylisothiazolinone
  | phenol | formaldehyde | aniline | styrene | bisphenolA | acrylonitrile | butadiene
  | vinylChloride
  deriving DecidableEq, Repr

/-- Appendix Part A point 3: the toy material an entry applies to. -/
inductive PartAMaterial where
  | any | aqueous | polymeric | foam | wood | textile | leather | paper | waterBased
  | fingerPaint | fingerPaintAfterCleavage | textileOrLeatherAfterCleavage | asPreservative
  deriving DecidableEq, Repr

/-- Appendix Part A point 3: kind of limit, with its unit. -/
inductive PartAUnit where
  /-- Content limit, mg/kg. -/
  | contentMgKg
  /-- Migration limit, mg/l. -/
  | migrationMgL
  /-- Emission limit, µg/m3. -/
  | emissionUgM3
  /-- Emission limit, mg/m3. -/
  | emissionMgM3
  deriving DecidableEq, Repr

/-- Appendix Part A point 3: one entry; `value` in thousandths of the unit. -/
structure PartAEntry where
  /-- The substance. -/
  substance : PartASubstance
  /-- The toy material. -/
  material : PartAMaterial
  /-- The kind of limit. -/
  unit : PartAUnit
  /-- The limit, thousandths of the unit. -/
  value : Nat
  deriving DecidableEq, Repr

/-- Appendix Part A point 3: the 22 limit values. The formamide limit applies to foam materials
    containing more than 200 mg/kg, measured after at most 28 days of emission testing. -/
def partA3 : List PartAEntry :=
  [ ⟨.tcep, .any, .contentMgKg, 5000⟩, ⟨.tcpp, .any, .contentMgKg, 5000⟩,
    ⟨.tdcp, .any, .contentMgKg, 5000⟩, ⟨.formamide, .foam, .emissionUgM3, 20000⟩,
    ⟨.benzisothiazolinone, .aqueous, .contentMgKg, 5000⟩,
    ⟨.chloromethylisothiazolinone, .aqueous, .contentMgKg, 750⟩,
    ⟨.phenol, .polymeric, .migrationMgL, 5000⟩,
    ⟨.phenol, .asPreservative, .contentMgKg, 10000⟩,
    ⟨.formaldehyde, .polymeric, .migrationMgL, 1500⟩,
    ⟨.formaldehyde, .wood, .emissionMgM3, 62⟩,
    ⟨.formaldehyde, .textile, .contentMgKg, 30000⟩,
    ⟨.formaldehyde, .leather, .contentMgKg, 30000⟩,
    ⟨.formaldehyde, .paper, .contentMgKg, 30000⟩,
    ⟨.formaldehyde, .waterBased, .contentMgKg, 10000⟩,
    ⟨.aniline, .textileOrLeatherAfterCleavage, .contentMgKg, 30000⟩,
    ⟨.aniline, .fingerPaint, .contentMgKg, 10000⟩,
    ⟨.aniline, .fingerPaintAfterCleavage, .contentMgKg, 30000⟩,
    ⟨.styrene, .polymeric, .migrationMgL, 770⟩, ⟨.bisphenolA, .any, .migrationMgL, 5⟩,
    ⟨.acrylonitrile, .polymeric, .migrationMgL, 10⟩,
    ⟨.butadiene, .polymeric, .migrationMgL, 70⟩,
    ⟨.vinylChloride, .polymeric, .migrationMgL, 10⟩ ]

/-- Appendix Part A point 3: the limit for a substance, material and unit, if any. -/
def partA3Limit (s : PartASubstance) (m : PartAMaterial) (u : PartAUnit) : Option Nat :=
  (partA3.find? (fun e => e.substance == s && e.material == m && e.unit == u)).map (·.value)

/-- The Directive's Appendix C entry corresponding to a Part A point 3 entry, if the substance,
    material and unit match. Aniline in textile and leather is compared with the Directive's
    textile entry. -/
def PartAEntry.directiveLimit (e : PartAEntry) : Option Nat :=
  let s : Option ToySafety.AppCSubstance := match e.substance with
    | .tcep => some .tcep | .tcpp => some .tcpp | .tdcp => some .tdcp
    | .formamide => some .formamide | .benzisothiazolinone => some .benzisothiazolinone
    | .chloromethylisothiazolinone => some .chloromethylisothiazolinone
    | .phenol => some .phenol | .formaldehyde => some .formaldehyde
    | .aniline => some .aniline | .bisphenolA => some .bisphenolA | _ => none
  let m : Option ToySafety.AppCMaterial := match e.material with
    | .any => some .any | .aqueous => some .aqueous | .polymeric => some .polymeric
    | .foam => some .foam | .textile => some .textile | .leather => some .leather
    | .paper => some .paper | .waterBased => some .waterBased
    | .fingerPaint => some .fingerPaint
    | .fingerPaintAfterCleavage => some .fingerPaintAfterCleavage
    | .textileOrLeatherAfterCleavage => some .textile
    | .asPreservative => some .asPreservative | .wood => none
  let u : Option ToySafety.LimitUnit := match e.unit with
    | .contentMgKg => some .contentMgKg | .migrationMgL => some .migrationMgL
    | .emissionUgM3 => some .emissionUgM3 | .emissionMgM3 => none
  match s, m, u with
  | some s, some m, some u => ToySafety.appendixCLimit s m u
  | _, _, _ => none

/-- Appendix Part A point 3, compared with Appendix C of the Directive: no limit carried over
    from the Directive was relaxed. -/
theorem partA3_never_looser :
    partA3.all (fun e => match e.directiveLimit with
      | some d => decide (e.value ≤ d)
      | none => true) = true := by decide

/-- Appendix Part A point 3: bisphenol A migration limit cut from 0,04 to 0,005 mg/l. -/
theorem bisphenolA_cut :
    ToySafety.appendixCLimit .bisphenolA .any .migrationMgL = some 40 ∧
      partA3Limit .bisphenolA .any .migrationMgL = some 5 := by decide

/-- A measured value for a Part A point 3 entry. -/
structure PartAMeasure where
  /-- The substance. -/
  substance : PartASubstance
  /-- The toy material. -/
  material : PartAMaterial
  /-- The kind of limit measured. -/
  unit : PartAUnit
  /-- The value, thousandths of the unit. -/
  value : Nat
  deriving DecidableEq, Repr

/-- Appendix Part A point 3: every measured value with a limit respects it; this applies to all
    toys, not only to toys for children under 36 months as Appendix C of the Directive did. -/
def partA3Ok (ms : List PartAMeasure) : Bool :=
  ms.all (fun m => match partA3Limit m.substance m.material m.unit with
    | some l => decide (m.value ≤ l)
    | none => true)

/-- Annex II Part III point 4: hazard classes of Part 3 of Annex VI to Regulation 1272/2008. -/
inductive HazardClass where
  /-- Point 4(a): CMR, with kind and category. -/
  | cmr (k : CmrKind) (c : CmrCat)
  /-- Point 4(b): endocrine disruption for human health, category 1 (`true`) or 2. -/
  | endocrineHH (cat1 : Bool)
  /-- Point 4(c): specific target organ toxicity, single (`true`) or repeated exposure, by
      category. -/
  | stot (single : Bool) (category : Nat)
  /-- Point 4(d): respiratory sensitisation, by category (1 for category 1). -/
  | respiratorySens (category : Nat)
  /-- Point 4(e): skin sensitisation, sub-category 1A (`true`) or 1B. -/
  | skinSens (sub1A : Bool)
  /-- Any other harmonised classification. -/
  | other
  deriving DecidableEq, Repr

/-- Annex II Part III point 4: whether the class is prohibited. -/
def HazardClass.prohibited : HazardClass → Bool
  | .cmr _ _ | .endocrineHH _ => true
  | .stot _ n => n == 1
  | .respiratorySens n => n == 1
  | .skinSens a => a
  | .other => false

/-- Annex II Part III points 4 to 14: one substance or mixture present in a toy, a component or
    a micro-structurally distinct part. -/
structure Constituent where
  /-- Point 4: harmonised classifications. -/
  classes : List HazardClass := []
  /-- Point 5, Art. 3(42): a PFAS. -/
  pfas : Bool := false
  /-- Point 5: intentionally used. -/
  intentional : Bool := true
  /-- Point 11: a REACH or POPs restriction on this PFAS takes precedence. -/
  pfasRestrictedElsewhere : Bool := false
  /-- Point 6: one of the ten bisphenols of Part D. -/
  partDBisphenol : Bool := false
  /-- Point 7: non-intended, from impurities or manufacturing, technically unavoidable, and
      the toy still meets the general safety requirement. -/
  nonIntendedUnavoidable : Bool := false
  /-- Point 8: the use is listed in Part C. -/
  partCUse : Bool := false
  /-- Point 9(a): the material meets the Part A conditions for this substance. -/
  meetsPartA : Bool := false
  /-- Point 9(b): in a battery. -/
  inBattery : Bool := false
  /-- Point 9(c): in a component necessary for electronic or electric functions and fully
      inaccessible, including by inhalation. -/
  inaccessibleElectronic : Bool := false
  /-- Point 9(d): meets a toy-specific restriction of Annex XVII to REACH, with no more
      protective restriction in the Appendix. -/
  meetsReachToyRestriction : Bool := false
  deriving DecidableEq, Repr

/-- Annex II Part III points 4, 5, 6 and 11: the constituent is caught by a prohibition. -/
def Constituent.caught (c : Constituent) : Bool :=
  c.classes.any HazardClass.prohibited ||
    (c.pfas && c.intentional && !c.pfasRestrictedElsewhere) || c.partDBisphenol

/-- Annex II Part III point 9: points 4 to 8 do not apply. -/
def Constituent.outsidePoints4to8 (c : Constituent) : Bool :=
  c.meetsPartA || c.inBattery || c.inaccessibleElectronic || c.meetsReachToyRestriction

/-- Annex II Part III points 4 to 9. -/
def Constituent.ok (c : Constituent) : Bool :=
  !c.caught || c.outsidePoints4to8 || c.nonIntendedUnavoidable || c.partCUse

/-- Annex II Part III point 4, compared with points 3 to 5 of Part III of the Directive: an
    accessible substance classified Repr. 1B at 0,05 % (below the 0,3 % classification limit)
    was allowed by the Directive and is prohibited by the Regulation. -/
theorem cmr_below_limit_now_prohibited :
    ToySafety.constituentOk false { cmr := some (.repr, .c1B), contentUgKg := 500000 } = true ∧
      Constituent.ok { classes := [.cmr .repr .c1B] } = false := by decide

/-- Annex II Part III point 4: the prohibition reaches classes the Directive did not name. -/
theorem new_classes :
    (HazardClass.endocrineHH false).prohibited = true ∧ (HazardClass.stot false 1).prohibited ∧
      (HazardClass.respiratorySens 1).prohibited ∧ (HazardClass.skinSens true).prohibited ∧
      (HazardClass.skinSens false).prohibited = false := by decide

/-- Annex II Part III points 5 and 7: PFAS present only as an unavoidable impurity, with the toy
    still safe, are permitted; intentional use is not. -/
theorem pfas :
    Constituent.ok { pfas := true } = false ∧
      Constituent.ok { pfas := true, intentional := false } = true := by decide

/-- Annex II, Appendix Part C: uses in which a prohibited substance may be present. -/
inductive PartCUse where
  /-- Nickel (Carc 2) in toys and components of stainless steel. -/
  | nickelStainlessSteel
  /-- Nickel in components intended to conduct an electric current. -/
  | nickelConductor
  /-- Cobalt as an impurity in the nickel of stainless steel. -/
  | cobaltStainlessSteelImpurity
  /-- Cobalt in components intended to conduct an electric current. -/
  | cobaltConductor
  /-- Cobalt in neodymium-based magnets, by whether the magnet can be swallowed or inhaled. -/
  | cobaltMagnet (swallowable : Bool)
  deriving DecidableEq, Repr

/-- Appendix Part C: whether the use is permitted. -/
def PartCUse.permitted : PartCUse → Bool
  | .cobaltMagnet s => !s
  | _ => true

/-- Annex II Part III point 10: conditions for permitting a prohibited substance by delegated
    act: found safe by ECHA, no suitable alternative as established by ECHA, and not prohibited
    in consumer articles under REACH. -/
def point10Met (safeByEcha noAlternative notProhibitedInConsumerArticles : Bool) : Bool :=
  safeByEcha && noAlternative && notProhibitedInConsumerArticles

/-- Annex II Part III point 13: a toy has no biocidal function and is not treated with or does
    not intentionally incorporate a biocidal product, except toys permanently placed outdoors
    whose active substances are approved or under review for preservatives of main group 2. -/
def biocidesOk (biocidalFunction treated permanentlyOutdoors activeSubstancesListed : Bool) :
    Bool :=
  !biocidalFunction && (!treated || (permanentlyOutdoors && activeSubstancesListed))

/-- Annex II Part III point 14: a preservative may be used if allowed in leave-on cosmetics
    under Annex V to Regulation 1223/2009, unless barred for children under 3 or 10, on mucous
    membranes, or near the eyes. -/
def preservativeAllowed (inAnnexVLeaveOn barredForChildren barredMucousOrEyes : Bool) : Bool :=
  inAnnexVLeaveOn && !barredForChildren && !barredMucousOrEyes

/-- Appendix Part A point 4 and Part B point 1: the lists of allergenic fragrances. -/
inductive Fragrance where
  /-- Part A point 4: prohibited, entries 1 to 59. -/
  | prohibited (n : Nat)
  /-- Part B point 1: to be named, entries 1 to 65. -/
  | toBeLabelled (n : Nat)
  deriving DecidableEq, Repr

/-- Appendix Part A point 4, Part B point 1: the entry exists. -/
def Fragrance.valid : Fragrance → Bool
  | .prohibited n => decide (1 ≤ n ∧ n ≤ 59)
  | .toBeLabelled n => decide (1 ≤ n ∧ n ≤ 65)

/-- Appendix Part B point 2: entries 41 to 51 and 53 to 55 of Part A point 4 and 1 to 9 of
    Part B point 1 may be used in olfactory board games, cosmetic kits and gustative games. -/
def Fragrance.gamesDerogation : Fragrance → Bool
  | .prohibited n => decide ((41 ≤ n ∧ n ≤ 51) ∨ (53 ≤ n ∧ n ≤ 55))
  | .toBeLabelled n => decide (1 ≤ n ∧ n ≤ 9)

/-- A fragrance present in a toy. -/
structure FragrancePresence where
  /-- The fragrance. -/
  fragrance : Fragrance
  /-- Content, µg/kg. -/
  contentUgKg : Nat
  /-- Appendix Part A points 4 and 5: technically unavoidable under good manufacturing
      practice. -/
  technicallyUnavoidable : Bool := false
  /-- Part B point 1: named on the toy, label, packaging or leaflet and in the passport. -/
  named : Bool := false
  deriving DecidableEq, Repr

/-- Appendix Part B point 2: a game using the derogation. -/
structure FragranceGame where
  /-- Point 2(a): fragrances labelled on the packaging, with the Annex III point 11 warning. -/
  labelledWithWarning : Bool := true
  /-- Point 2(b): products made by the child comply with Regulation 1223/2009. -/
  cosmeticsComply : Bool := true
  /-- Point 2(c): fragrances comply with food law. -/
  foodLawComply : Bool := true
  deriving DecidableEq, Repr

/-- Appendix Part A points 4 and 5, Part B: a fragrance is acceptable outside the derogation.
    `strict` is true for toys for children under 36 months or to be placed in the mouth. -/
def FragrancePresence.baseOk (strict : Bool) (f : FragrancePresence) : Bool :=
  let trace := f.technicallyUnavoidable && decide (f.contentUgKg ≤ 10000)
  match f.fragrance with
  | .prohibited _ => trace
  | .toBeLabelled _ =>
    (!strict || trace) && (decide (f.contentUgKg ≤ 10000) || f.named)

/-- Appendix Part A points 4 and 5, Part B points 1 and 2; the derogation is not available for
    toys for children under 36 months. -/
def fragranceOk (strict under36 : Bool) (game : Option FragranceGame) (f : FragrancePresence) :
    Bool :=
  f.fragrance.valid &&
    (f.baseOk strict ||
      (match game with
        | some g => !under36 && f.fragrance.gamesDerogation && g.labelledWithWarning &&
            g.cosmeticsComply && g.foodLawComply
        | none => false))

/-- Appendix Part A point 4, compared with point 11 of the Directive: an unavoidable trace of
    oakmoss extract (entry 54) at 50 mg/kg was allowed (up to 100 mg/kg) and is now prohibited
    (up to 10 mg/kg). -/
theorem fragrance_trace_cut :
    ToySafety.fragranceOk false none
        { fragrance := .prohibited 54, contentUgKg := 50000, technicallyUnavoidable := true }
      = true ∧
    fragranceOk false false none
        { fragrance := .prohibited 54, contentUgKg := 50000, technicallyUnavoidable := true }
      = false := by decide

/-- Appendix Part B point 2, compared with point 12 of the Directive: entry 52 (HICC) can no
    longer be used in a cosmetic kit. -/
theorem hicc_out_of_games :
    (ToySafety.Fragrance.prohibited 52).point12 = true ∧
      (Fragrance.prohibited 52).gamesDerogation = false := by decide

/-- Appendix Part A point 5: a labelled fragrance in a toy for children under 36 months is
    limited to an unavoidable trace of 10 mg/kg, even if named. -/
theorem under36_labelled_fragrance :
    fragranceOk false false none ⟨.toBeLabelled 8, 50000, false, true⟩ = true ∧
      fragranceOk true true none ⟨.toBeLabelled 8, 50000, false, true⟩ = false := by decide

/-- Art. 5 and Annex II: the facts about a toy on which the quantified requirements depend. -/
structure Toy where
  /-- Intended for use by children under 36 months (Art. 3(12)). -/
  under36 : Bool := false
  /-- Intended to be put or placed in the mouth. -/
  forMouth : Bool := false
  /-- Appendix Part A point 2(a): likely to be placed into the mouth. -/
  likelyMouth : Bool := false
  /-- Annex II Part I point 4(d): resembles food so that children may confuse it with food. -/
  resemblesFood : Bool := false
  /-- Appendix Part A point 2(d). -/
  balloon : Bool := false
  /-- Appendix Part A point 2(e): finger paint, slime or putty. -/
  fingerPaint : Bool := false
  /-- Annex II Part I point 4(h): firmly attached to food so that the food must be eaten to
      reach the toy. -/
  firmlyAttachedToFood : Bool := false
  /-- Annex II Part III points 4 to 9. -/
  constituents : List Constituent := []
  /-- Appendix Part A point 2, µg/kg. -/
  nitrosaminesUgKg : Nat := 0
  /-- Appendix Part A point 2, µg/kg. -/
  nitrosatableUgKg : Nat := 0
  /-- Appendix Part A point 1. -/
  material : ToySafety.MaterialCategory := .dry
  /-- Appendix Part A point 1, last paragraph. -/
  migrationHazardExcluded : Bool := false
  /-- Appendix Part A point 1, µg/kg. -/
  migration : List (ToySafety.Element × Nat) := []
  /-- Appendix Part A point 3. -/
  partA3Measures : List PartAMeasure := []
  /-- Appendix Part A points 4 and 5, Part B. -/
  fragrances : List FragrancePresence := []
  /-- Appendix Part B point 2. -/
  game : Option FragranceGame := none
  /-- Annex II Part I point 4(d): parts that can be swallowed or inhaled. -/
  swallowableParts : Bool := false
  /-- Annex II Part V point 2. -/
  cleanable : Bool := true
  /-- Annex II Part IV point 1, V DC or equivalent. -/
  voltage : Nat := 0
  /-- Annex II Part IV point 10: a battery that is a small part can be reached without a
      tool. -/
  smallBatteryWithoutTool : Bool := false
  deriving DecidableEq, Repr

/-- Annex II Part I point 4(d), Part V point 2, Appendix Part A point 5: toys for children under
    36 months or to be placed in the mouth. -/
def Toy.strict (t : Toy) : Bool := t.under36 || t.forMouth

/-- Art. 5(1) and Annex II: the quantified particular safety requirements. -/
def Toy.complies (t : Toy) : Bool :=
  t.constituents.all Constituent.ok &&
    nitrosaminesOk (nitrosamineCategories t.under36 (t.forMouth || t.likelyMouth) t.forMouth
      t.balloon t.fingerPaint) t.nitrosaminesUgKg t.nitrosatableUgKg &&
    migrationOk t.material t.migrationHazardExcluded t.migration &&
    partA3Ok t.partA3Measures &&
    t.fragrances.all (fragranceOk t.strict t.under36 t.game) &&
    (!(t.strict || t.resemblesFood) || !t.swallowableParts) &&
    !t.firmlyAttachedToFood &&
    (!t.strict || t.cleanable) &&
    decide (t.voltage ≤ 24) && !t.smallBatteryWithoutTool

/-- Annex II Part V point 2, compared with the Directive: a teething ring for older children
    that cannot be cleaned complied with the Directive and does not comply with the
    Regulation. -/
theorem mouth_toy_cleanable :
    ({ forMouth := true, cleanable := false } : ToySafety.Toy).complies = true ∧
      ({ forMouth := true, cleanable := false } : Toy).complies = false := by decide

/-- Annex II Part I point 4(d): a toy resembling food must not have swallowable parts, whatever
    the age group. -/
theorem food_lookalike :
    ({ resemblesFood := true, swallowableParts := true } : Toy).complies = false ∧
      ({ swallowableParts := true } : Toy).complies = true := by decide

/-- Annex II: a plain toy with no measured hazard complies, also as a toy for children under 36
    months (non-vacuity). -/
theorem plain_toy : ({ under36 := true, forMouth := true } : Toy).complies = true := by decide

/-! ## Warnings (Art. 6, Annex III) -/

/-- Annex III points 2 to 11: the wording of the warnings. The categories and wording are those
    of Annex V Part B of the Directive, except the cradle toy warning, which drops "in a
    crawling position". -/
def warningText : ToySafety.WarningCategory → String
  | .cradleToy => "To prevent possible injury by entanglement, remove this toy when the child " ++
      "starts trying to get up on its hands and knees"
  | c => c.text

/-- Annex III point 10: the one change of wording. -/
theorem cradle_wording_changed :
    warningText .cradleToy ≠ ToySafety.WarningCategory.text .cradleToy := by decide

/-- Annex III point 1: minimum x-height of the characters of warnings, in hundredths of a mm:
    1,2 mm, or 0,9 mm on packaging whose largest surface is under 80 cm2. -/
def minXHeight (largestSurfaceCm2 : Nat) : Nat := if largestSurfaceCm2 < 80 then 90 else 120

/-- Annex III point 1, Art. 6(3): the warnings are legible (x-height and pictogram of at least
    10 mm, in hundredths of a mm) and visible before purchase, also in distance sales. -/
def warningsPresentedOk (largestSurfaceCm2 xHeight pictogram : Nat)
    (visibleBeforePurchase : Bool) : Bool :=
  decide (minXHeight largestSurfaceCm2 ≤ xHeight) && decide (1000 ≤ pictogram) &&
    visibleBeforePurchase

/-- Art. 6(1): user limitations must include at least the minimum age, whereas Annex V Part A of
    the Directive accepted a maximum age alone. -/
def userLimitationsOk (u : ToySafety.UserLimitations) : Bool := u.minAge.isSome

/-- Art. 6(1), compared with Annex V Part A of the Directive. -/
theorem minimum_age_required :
    ToySafety.UserLimitations.valid { maxAge := some 10 } = true ∧
      userLimitationsOk { maxAge := some 10 } = false := by decide

/-! ## Conformity (Arts. 15 to 18, 25 to 27) -/

/-- Arts. 15 and 16(1): presumption of conformity from published harmonised standards or from
    common specifications, to the extent they cover the requirements. -/
def presumedConforming (meetsStandard referencePublished meetsCommonSpec : Bool) : Bool :=
  (meetsStandard && referencePublished) || meetsCommonSpec

/-- Art. 16(2): the Commission may adopt common specifications only where no harmonised standard
    is published or expected within a reasonable period, and a standardisation request was
    refused or not delivered, not compliant or insufficient. -/
def commonSpecsAllowed (standardPublishedOrExpected requested requestAccepted
    deliveredInTimeCompliantAndSufficient : Bool) : Bool :=
  !standardPublishedOrExpected && requested &&
    (!requestAccepted || !deliveredInTimeCompliantAndSufficient)

/-- Art. 26(2), (3): facts on the standards and common specifications for a toy. -/
structure StandardsSituation where
  /-- Art. 26(3)(a): published harmonised standards or common specifications cover all relevant
      safety requirements identified in the safety assessment. -/
  coverageExists : Bool := true
  /-- Art. 26(3)(b): the manufacturer applied them in full. -/
  appliedInFull : Bool := true
  /-- Art. 26(3)(c): a harmonised standard was published with a restriction applicable to the
      toy. -/
  restricted : Bool := false
  /-- Art. 26(3)(d): the manufacturer considers third-party verification necessary. -/
  thirdPartyNeeded : Bool := false
  deriving DecidableEq, Repr

/-- Art. 26(2), (3): internal production control (Annex IV Part I) or EU-type examination with
    conformity to type (Annex IV Parts II and III); the Directive's `Procedure` is reused. -/
def procedure (s : StandardsSituation) : ToySafety.Procedure :=
  if s.coverageExists && s.appliedInFull && !s.restricted && !s.thirdPartyNeeded then .moduleA
  else .moduleBC

/-- The Directive's situation read under the Regulation (no common specifications). -/
def StandardsSituation.ofDirective (s : ToySafety.StandardsSituation) : StandardsSituation :=
  ⟨s.standardsExist, s.appliedInFull, s.restricted, s.thirdPartyWanted⟩

/-- Art. 26, compared with Art. 19 of the Directive: the choice of procedure is unchanged. -/
theorem procedure_unchanged (s : ToySafety.StandardsSituation) :
    procedure (.ofDirective s) = ToySafety.procedure s := rfl

/-- Art. 26(4): the EU-type examination certificate is reviewed on a change and in any case
    every five years, as under Art. 20(4) of the Directive (`ToySafety.reviewRequired`). -/
def reviewRequired (lastReview today : Date) (changed : Bool) : Bool :=
  ToySafety.reviewRequired lastReview today changed

/-- Art. 27(3): the deadline for the technical documentation or a translation, 30 days unless
    shorter for serious and immediate risk, as under Art. 21(3) of the Directive. -/
def docRequestDeadline (hol : List Date) (request : Date) (seriousRisk : Bool) (shorter : Nat) :
    Date :=
  ToySafety.docRequestDeadline hol request seriousRisk shorter

/-- Art. 25(2)(a): hazards the safety assessment covers. -/
inductive Hazard where
  | chemical | physical | mechanical | electrical | flammability | hygiene | radioactivity
  deriving DecidableEq, Repr

/-- Art. 25(2)(a): all seven hazards. -/
def allHazards : List Hazard :=
  [.chemical, .physical, .mechanical, .electrical, .flammability, .hygiene, .radioactivity]

/-- Art. 25(1), (2)(a), (b), (d): the safety assessment covers every hazard, addresses
    combined exposure to chemicals and is up to date. -/
def safetyAssessmentOk (covered : List Hazard) (combinedExposure upToDate : Bool) : Bool :=
  allHazards.all (· ∈ covered) && combinedExposure && upToDate

/-- Annex V: elements of the technical documentation. -/
inductive TechDocItem where
  /-- Point (1): design, manufacture, components, materials, substances, safety data sheets. -/
  | designDescription
  /-- Point (2): safety assessment under Art. 25. -/
  | safetyAssessment
  /-- Point (3). -/
  | procedureDescription
  /-- Point (4). -/
  | placesOfManufactureAndStorage
  /-- Point (5): documents submitted to a notified body. -/
  | notifiedBodySubmissions
  /-- Point (6): test reports, for internal production control. -/
  | testReports
  /-- Point (7): EU-type examination certificate, for Annex IV Parts II and III. -/
  | typeCertificate
  deriving DecidableEq, Repr

/-- Annex V, Art. 27(1): the items, by procedure. -/
def techDocItems (p : ToySafety.Procedure) (notifiedBodyInvolved : Bool) : List TechDocItem :=
  [.designDescription, .safetyAssessment, .procedureDescription,
    .placesOfManufactureAndStorage] ++
  (if notifiedBodyInvolved then [.notifiedBodySubmissions] else []) ++
  (match p with
    | .moduleA => [.testReports]
    | .moduleBC => [.typeCertificate])

/-- Annex V compared with Annex IV of the Directive: the copy of the EU declaration of
    conformity is gone; the technical documentation has one item fewer. -/
theorem techDoc_shorter (p : ToySafety.Procedure) (nb : Bool) :
    (techDocItems p nb).length + 1 = (ToySafety.techDocItems p nb).length := by
  cases p <;> cases nb <;> rfl

/-- Art. 18(1): places for the CE marking. -/
inductive CEPlace where
  | toy | affixedLabel | packaging | accompanyingDocument
  deriving DecidableEq, Repr

/-- Art. 18(1), (2): the CE marking is on the toy or an affixed label, or, where size or nature
    do not allow, on the packaging or accompanying documents; also on the packaging if
    otherwise not visible from outside; affixed before placing on the market. -/
def ceMarkingOk (sizeOrNatureDoesNotAllow hiddenByPackaging affixedBeforePlacing : Bool)
    (places : List CEPlace) : Bool :=
  (if sizeOrNatureDoesNotAllow then
      places.contains .packaging || places.contains .accompanyingDocument
    else places.contains .toy || places.contains .affixedLabel) &&
    places.all (fun p => match p with
      | .toy | .affixedLabel => !sizeOrNatureDoesNotAllow
      | .packaging => sizeOrNatureDoesNotAllow || hiddenByPackaging
      | .accompanyingDocument => sizeOrNatureDoesNotAllow) &&
    (!hiddenByPackaging || places.contains .packaging) && affixedBeforePlacing

/-- Art. 18(1): a marking visible on the toy through its packaging may stay on the toy alone;
    if the packaging hides it, it must be repeated on the packaging. -/
theorem ce_hidden :
    ceMarkingOk false false true [.toy] = true ∧ ceMarkingOk false true true [.toy] = false ∧
      ceMarkingOk false true true [.toy, .packaging] = true := by decide

/-- Art. 4(2): a non-compliant toy may be displayed at fairs with a visible sign (as under
    Art. 16(4) of the Directive). -/
def mayBeShownAtFair (compliant signDisplayed : Bool) : Bool :=
  ToySafety.mayBeShownAtFair compliant signDisplayed

/-! ## Digital product passport and customs (Arts. 19, 20, 22, 23, Annex VI) -/

/-- Annex VI Part I: the mandatory data of the passport, points (a) to (n). -/
inductive PassportData where
  | uniqueProductIdentifier | manufacturerAndRepresentative | responsibleOperator2019_1020
  | soleResponsibilityStatement | objectWithColourImage | commodityCode | unionLaw
  | replacesDeclaration | standardsOrCommonSpecs | notifiedBody | ceMarking
  | labelledFragrances | communicationChannel | backupProvider
  deriving DecidableEq, Repr

/-- Annex VI Part I: the data required for a toy; points (f), (h), (j) and (l) only where
    applicable. -/
def requiredData (hasCommodityCode replacesDoC notifiedBodyInvolved labelledFragrances : Bool) :
    List PassportData :=
  [.uniqueProductIdentifier, .manufacturerAndRepresentative, .responsibleOperator2019_1020,
    .soleResponsibilityStatement, .objectWithColourImage, .unionLaw, .standardsOrCommonSpecs,
    .ceMarking, .communicationChannel, .backupProvider] ++
  (if hasCommodityCode then [.commodityCode] else []) ++
  (if replacesDoC then [.replacesDeclaration] else []) ++
  (if notifiedBodyInvolved then [.notifiedBody] else []) ++
  (if labelledFragrances then [.labelledFragrances] else [])

/-- Annex VI Part I: when every point applies, all fourteen items are required. -/
theorem fourteen_items : (requiredData true true true true).length = 14 := rfl

/-- Art. 19(2)(c), (d), (h), Art. 19(7), Art. 20(4): the passport contains the required data,
    is connected through a data carrier to the unique product identifier, the carrier is visible
    before purchase, and consumers are not asked to register. -/
def passportOk (present : List PassportData) (required : List PassportData)
    (carrierVisible registrationRequired : Bool) : Bool :=
  required.all (· ∈ present) && carrierVisible && !registrationRequired

/-- Art. 19(12)(b): day by which the operator placing the toy must provide the digital copy of
    the data carrier or a link: 5 working days from the request (Art. 3(3) of Regulation
    1182/71). -/
def digitalCopyDeadline (hol : List Date) (request : Date) : Date :=
  Date.ofDays (Reg1182_71.workingDaysPeriodEnd hol request 5)

/-- Art. 23(3): customs may release a toy for free circulation only after verifying that the
    unique registration identifier and commodity code match the registry; a missing identifier
    (Art. 23(2)) bars release. -/
def mayRelease (registrationId : Option Nat) (registryId : Option Nat) (codeMatches : Bool) :
    Bool :=
  match registrationId, registryId with
  | some a, some b => a == b && codeMatches
  | _, _ => false

/-- Art. 23(4): automatic verification starts when the interconnection with EU CSW-CERTEX is
    operational or on 1 August 2030, whichever is later. -/
def verificationStart (interconnection : Date) : Date :=
  if application ≤ interconnection then interconnection else application

/-- Art. 23(4): verification never starts before the date of application. -/
theorem verification_not_before (i : Date) : application ≤ verificationStart i := by
  unfold verificationStart
  split
  · assumption
  · exact Nat.le_refl _

/-! ## Market surveillance (Arts. 45 to 48, 57(2)) -/

/-- Art. 45(7): the provisional measure is deemed justified without objection within three
    months; the mechanism, the period and the Commission's role under Art. 46(1) are those of
    Arts. 42(7) and 43(1) of the Directive (`ToySafety.outcome`). -/
def outcome (hol : List Date) (received : Date) (objection : Option Date)
    (commissionContrary : Bool) (decision : Option Bool) : ToySafety.Outcome :=
  ToySafety.outcome hol received objection commissionContrary decision

/-- Art. 45(5): the causes of non-compliance; Art. 46(3): shortcomings in standards or common
    specifications lead to Art. 11 of Regulation 1025/2012 or an amendment. -/
inductive Cause where
  /-- Art. 45(5)(a). -/
  | essentialRequirements
  /-- Art. 45(5)(b). -/
  | standardShortcoming
  /-- Art. 45(5)(c), new. -/
  | commonSpecShortcoming
  deriving DecidableEq, Repr

/-- Art. 46(2), (3): consequences of the outcome, by cause. -/
def consequences (o : ToySafety.Outcome) (c : Cause) : List ToySafety.Consequence :=
  ToySafety.consequences o (c != .essentialRequirements)

/-- Art. 47(1): formal non-compliance. -/
inductive FormalDefect where
  /-- Art. 47(1)(a): CE marking affixed in violation of Art. 17 or 18. -/
  | ceAffixedInViolation
  /-- Art. 47(1)(b). -/
  | ceMissing
  /-- Art. 47(1)(c), new: passport not drawn up in accordance with Art. 19. -/
  | passportDefective
  /-- Art. 47(1)(d), new: data carrier not affixed in accordance with Art. 19(7). -/
  | dataCarrierMissing
  /-- Art. 47(1)(e): technical documentation not available or incomplete. -/
  | technicalDocumentation
  deriving DecidableEq, Repr

/-- Art. 47(1), (2): first a request to end the non-compliance, then restrictive measures if it
    persists (the Directive's `FormalStep`). -/
def formalStep (_d : FormalDefect) (persists : Bool) : ToySafety.FormalStep :=
  if persists then .restrictOrProhibit else .requireEnd

/-- Art. 48(1): the Commission may act by implementing act against a toy presenting a risk
    (compliant or doubtful) only if national approaches differ and no other procedure of the
    Regulation can deal with the risk. -/
def commissionMayAct (presentsRisk approachesDiffer noOtherProcedure : Bool) : Bool :=
  presentsRisk && approachesDiffer && noOtherProcedure

/-- Art. 57(2): from 1 August 2030 Chapter VIII applies to toys placed under the Directive. -/
theorem chapterVIII_from_application (d : Date) (h : application ≤ d) :
    ToySafety.safeguardRules d = .regulationChapterVIII := by
  have h' : ToySafety.repealDate.toDays ≤ d.toDays := h
  have : ¬ d < ToySafety.repealDate := fun hl => absurd (Nat.lt_of_lt_of_le hl h') (by omega)
  simp [ToySafety.safeguardRules, this]

/-- Art. 57(2): on 24 December 2026 the Directive's safeguard rules still apply. -/
theorem safeguard_today : ToySafety.safeguardRules today = .directive := by decide

/-- Art. 57(3): an EC-type examination certificate issued under the Directive in 2027 with no
    expiry is valid on 31 January 2031 and no longer on 1 February 2031. -/
theorem certificate_cap :
    ToySafety.Certificate.validOn { issued := ⟨2027, 3, 1⟩ } ⟨2031, 1, 31⟩ = true ∧
      ToySafety.Certificate.validOn { issued := ⟨2027, 3, 1⟩ } ⟨2031, 2, 1⟩ = false := by
  decide

end EuLaw.InternalMarket.ToySafetyRegulation
