import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.GDPR.Breach
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.CriminalProcedure.PresumptionOfInnocence
import EuLawLean.CriminalProcedure.Confiscation
import EuLawLean.CriminalProcedure.InvestigationOrder

/-!
# Regulation (EU) 2018/1805: mutual recognition of freezing orders and confiscation orders

Source: Regulation (EU) 2018/1805 of the European Parliament and of the Council of 14 November
2018 on the mutual recognition of freezing orders and confiscation orders, OJ L 303, 28.11.2018,
p. 1, ELI <http://data.europa.eu/eli/reg/2018/1805/oj>, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32018R1805>). Version used: the consolidated
version `02018R1805-20250501`, which includes the only amending act recorded by CELLAR,
Regulation (EU) 2023/2844 on the digitalisation of judicial cooperation (it replaced Art. 25(3)
and added Art. 25(4)), as corrected (OJ L 90629, 1.8.2025). No amending act is dated after the
consolidated version. The recitals were read in the original text `32018R1805` on CELLAR.
Pending proposals were not checked against their text; none is modelled.

Denmark (recital 57, Protocol No 22) and Ireland (recital 56, Protocol No 21) are not bound. The
United Kingdom took part (recital 55) and has since left the Union. The `State` type of
`PresumptionOfInnocence` is reused. Art. 39 replaces Framework Decisions 2003/577/JHA (as regards
freezing of property) and 2006/783/JHA only "between the Member States bound by this
Regulation".

Reused modules: the 32 categories of Art. 3(1) are the list of Annex D of Directive 2014/41/EU
(`InvestigationOrder.AnnexD`, same 32 entries in the same order); the issuing authorities of a
freezing order (Art. 2(8)(a)) reuse `InvestigationOrder.IssuingAuthority`; the two kinds of
order are `Confiscation.Measure` and the property targeted under Directive 2014/42/EU
(Art. 2(3)(c)) is `Confiscation.Target`. Hour periods use `GDPR.Breach.hourPeriodEnd` and day
periods `Reg1182_71.periodEnd`.

## Checked figures and rules

* Art. 1(1) and (4): orders issued within the framework of proceedings in criminal matters;
  civil and administrative proceedings are excluded.
* Art. 2(1), (2), (3) and (8): freezing order issued or validated by an issuing authority;
  confiscation order is a final penalty or measure imposed by a court following proceedings in
  relation to a criminal offence; property includes property subject to confiscation without a
  final conviction (point 3(d)); a non-judicial issuing authority's freezing order must be
  validated by a judge, court or public prosecutor (point 8(a)(ii)).
* Art. 3(1): no verification of double criminality for the 32 listed offences punishable in the
  issuing State by a custodial sentence of a maximum of at least three years; Art. 3(2): for
  other offences the executing State may require double criminality.
* Arts. 5 and 15: one executing State at a time, unless specific items are in several States or
  require action in several States, or, for an amount of money, there is a specific need.
* Art. 8(1)(a) to (f): six grounds for refusing a freezing order; 8(2) prior consultation; 8(4)
  stop of execution when no solution is reached.
* Art. 9(3): in urgent cases, decision on recognition no later than 48 hours after receipt, and
  concrete execution measures no later than 48 hours after that decision; 9(5) and 9(6): the
  expiry does not relieve the executing authority.
* Art. 10(1): three grounds of postponement of a freezing order, point (c) only where the existing
  order has priority under national law.
* Art. 12(1) and (2): property remains frozen until a definitive response to the confiscation
  order or withdrawal; without a response of the issuing authority within six weeks of receiving
  a request to limit the period, the executing authority is no longer obliged.
* Arts. 13(3), (5) and 22(3), (5): five circumstances of impossibility; with an indication of
  equivalent value, non-execution only where no property of equivalent value can be found.
* Arts. 16(2) and 18(4): the total obtained never exceeds the maximum amount in the order;
  amounts recovered elsewhere are deducted in full.
* Art. 19(1)(a) to (h): eight grounds for refusing a confiscation order, including (e) rights of
  affected persons and (g) trials in absentia with the three exceptions (i) to (iii).
* Art. 20(1): decision on recognition and execution of a confiscation order no later than
  45 days after receipt of the confiscation certificate.
* Art. 21(1): four grounds of postponement of a confiscation order, point (b) only for an amount
  of money and a risk that the total "might considerably exceed" the amount.
* Art. 23(2): orders against legal persons are executed even where the executing State does not
  recognise the criminal liability of legal persons.
* Art. 29(2): restitution of frozen property to the victim where the title is not contested, the
  property is not required as evidence and the rights of affected persons are not prejudiced;
  29(3) refusal only after consultation without a solution.
* Art. 30(2) to (5): restitution to or compensation of the victim first (compensation up to the
  amount indicated in the certificate); disposal suspended while victim proceedings are pending.
* Art. 30(6): disposal of property other than money, with the consent of the issuing State for
  a transfer where the order covers an amount of money (b) and for public-interest use (d).
* Art. 30(7): unless otherwise agreed, an amount of EUR 10 000 or less accrues to the executing
  State; above EUR 10 000, 50 % is transferred to the issuing State.
* Art. 33(1): suspensive effect of a remedy only for confiscation orders and only where national
  law so provides.
* Art. 34(1): the issuing State reimburses damages paid by the executing State, unless it shows
  the damage was exclusively due to the executing State, in which case the amount is agreed.
* Arts. 24(1), 37(2), 38, 39, 40 and 41: entry into force 18 December 2018 (twentieth day after
  publication on 28 November 2018), Art. 24 applies from that date, application from
  19 December 2020 to certificates transmitted on or after that date; reports by 20 December
  2025 and every five years thereafter.

## Case law (operative parts read on CELLAR in this run)

* C-8/24 D. (17 March 2026, Grand Chamber), point 1: the Regulation applies to a confiscation
  order issued, following criminal proceedings, in a judgment acquitting the defendants, where
  the property is declared the proceeds of another offence involving a person not indicted
  (`acquittal_irrelevant`). Point 2: the executing authority cannot refuse under Art. 19(1)(h)
  on the basis of an alleged failure in the issuing State to observe the fundamental rights of
  the affected person where that person, effectively served, in a language he or she understands,
  with parts of the judgment sufficient to appeal, did not use the remedies available there
  (`Facts.fundamentalRights`).

## Assumptions

* "Ne bis in idem", "privilege or immunity", "incomplete or manifestly incorrect", "manifest
  breach of a relevant fundamental right", "might damage an ongoing investigation", "specific
  need", "considerably exceed" and the other assessments of the authorities are Boolean inputs.
* Art. 3(1): "a maximum of at least three years" is entered in months (36 months).
* C-8/24 concerns Art. 19(1)(h) only; the corresponding freezing ground, Art. 8(1)(f), is
  modelled without that limitation (`c8_24_counterexample`).
* Art. 9(3): times are minutes on a common clock; following Regulation 1182/71, Art. 3(1) and
  3(2)(a), the hour of receipt (or of the decision) is not counted and the 48 hours start with
  the next hour, as in `GDPR.Breach.hourPeriodEnd`. An act at a minute strictly before the end is
  in time.
* Art. 20(1) and Art. 12(2): days and weeks are counted under Regulation 1182/71 (event day not
  counted, extension to the next working day) with the public holidays of the State concerned as
  an input.
* Art. 30(7): where a victim decision applies, Art. 30(3) and (4) send the "remaining property"
  to paragraph 7; the EUR 10 000 threshold is applied to that remainder. "Unless otherwise agreed"
  is an optional agreed amount for the issuing State, capped at the remainder.
* Art. 30(7)(b): 50 % of an amount in cents is rounded down for the issuing State; the odd cent
  stays with the executing State (the text gives no rounding rule).
* Art. 30(3): the "corresponding sum" for restitution is an input (the money obtained in relation
  to the property to be restituted), capped at the amount obtained.
* Arts. 39 and 40: relations involving Denmark or Ireland, and certificates transmitted before
  19 December 2020, stay under the Framework Decisions (`Instrument.frameworkDecisions`).

## Not modelled

The certificates and their content (Arts. 4, 6, 14, 17, Annexes I and II), the declarations on
translations and originals, confidentiality (Art. 11), the execution steps themselves (Arts. 7,
18(1) to (3), (5), (6)), Art. 18(3) currency conversion, the choice among multiple orders
(Art. 26, priority of victims "where possible"), termination (Art. 27), management of property
and cultural objects (Art. 28), costs (Art. 31), information of affected persons (Art. 32),
statistics (Art. 35), delegated acts (Arts. 36 and 37, except the start date), and the
electronic communication of Regulation 2023/2844 (Art. 25(3), (4)).
-/

namespace EuLaw.CriminalProcedure.FreezingConfiscationOrders

open EuLaw.Time
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)
open EuLaw.CriminalProcedure.InvestigationOrder (AnnexD annexD IssuingAuthority)

/-! ## Dates (Arts. 24, 37, 38, 40 and 41) -/

/-- Art. 41: publication in the Official Journal, OJ L 303, 28.11.2018. -/
def published : Date := ⟨2018, 11, 28⟩

/-- Art. 41, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 41, first paragraph: the Regulation entered into force on 18 December 2018. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2018, 12, 18⟩ := by decide

/-- Art. 41, second paragraph, and Art. 40(1): application from 19 December 2020. -/
def applicationDate : Date := ⟨2020, 12, 19⟩

/-- Art. 41, third paragraph: Art. 24 applies from 18 December 2018. -/
def art24AppliesFrom : Date := ⟨2018, 12, 18⟩

/-- Art. 24(1): the competent authorities are notified to the Commission by 19 December 2020. -/
def authoritiesNotificationDue : Date := ⟨2020, 12, 19⟩

/-- Art. 37(2): the delegation of power runs from 19 December 2020 for an indeterminate period. -/
def delegationFrom : Date := ⟨2020, 12, 19⟩

/-- Art. 38: the Commission reports by 20 December 2025 and every five years thereafter;
    `n = 0` is the first report. -/
def reportDue (n : Nat) : Date := ⟨2025 + 5 * n, 12, 20⟩

/-- Arts. 38 and 41: publication, entry into force, application and first report are in order;
    Art. 24 applies from entry into force. -/
theorem dates_in_order :
    published < entryIntoForce ∧ entryIntoForce < applicationDate ∧
    applicationDate < reportDue 0 ∧ art24AppliesFrom = entryIntoForce := by
  decide

/-! ## Member States bound and the Framework Decisions (recitals 56 and 57, Arts. 39 and 40) -/

/-- Recitals 56 and 57: Ireland and Denmark are not bound; every other Member State is. -/
def bound : State → Bool
  | .denmark => false
  | .ireland => false
  | .otherMemberState => true

/-- Arts. 39 and 40: the instrument governing a certificate. -/
inductive Instrument where
  /-- Framework Decisions 2003/577/JHA (freezing) and 2006/783/JHA (confiscation). -/
  | frameworkDecisions
  /-- Regulation (EU) 2018/1805. -/
  | regulation
  deriving DecidableEq, Repr

/-- Arts. 39 and 40(1), (2): the Regulation governs certificates transmitted on or after
    19 December 2020 between Member States bound by it; otherwise the Framework Decisions
    continue to govern. -/
def governing (issuing executing : State) (transmitted : Date) : Instrument :=
  if bound issuing && bound executing && decide (applicationDate ≤ transmitted) then .regulation
  else .frameworkDecisions

/-- Art. 40(2): certificates transmitted before 19 December 2020 stay under the Framework
    Decisions until final execution. -/
theorem governing_before (i e : State) (t : Date) (h : t < applicationDate) :
    governing i e t = .frameworkDecisions := by
  have h' : t.toDays < applicationDate.toDays := h
  have hn : ¬ applicationDate ≤ t := fun x => by
    have : applicationDate.toDays ≤ t.toDays := x
    omega
  simp [governing, hn]

/-- Arts. 39 and 40(1): between bound Member States, the Regulation governs certificates
    transmitted from 19 December 2020. -/
theorem governing_after (t : Date) (h : applicationDate ≤ t) :
    governing .otherMemberState .otherMemberState t = .regulation := by
  simp [governing, bound, h]

/-- Recital 56 with Art. 39: a relation with Ireland, as issuing or executing State, is never
    governed by the Regulation. -/
theorem ireland_outside (s : State) (t : Date) :
    governing .ireland s t = .frameworkDecisions ∧ governing s .ireland t = .frameworkDecisions := by
  cases s <;> simp [governing, bound]

/-- Recital 57 with Art. 39: the same for Denmark. -/
theorem denmark_outside (s : State) (t : Date) :
    governing .denmark s t = .frameworkDecisions ∧ governing s .denmark t = .frameworkDecisions := by
  cases s <;> simp [governing, bound]

/-! ## Scope and definitions (Arts. 1 and 2) and C-8/24 -/

/-- Art. 1(1) and (4): the kind of proceedings within which an order is issued. -/
inductive Proceedings where
  /-- Art. 1(1): proceedings in criminal matters (an autonomous concept, recital 13). -/
  | criminal
  /-- Art. 1(4): civil proceedings. -/
  | civil
  /-- Art. 1(4): administrative proceedings. -/
  | administrative
  deriving DecidableEq, Repr

/-- Art. 1(1) and (4): only orders issued in proceedings in criminal matters are covered. -/
def Proceedings.inScope : Proceedings → Bool
  | .criminal => true
  | _ => false

/-- Art. 2(1), (2): the two kinds of order, reused from Directive 2014/42/EU. -/
abbrev OrderKind := Confiscation.Measure

/-- Art. 2(3): the grounds on which the issuing authority considers property subject to an
    order. -/
inductive PropertyBasis where
  /-- Art. 2(3)(a): proceeds of a criminal offence or their equivalent. -/
  | proceeds
  /-- Art. 2(3)(b): instrumentalities or their value. -/
  | instrumentalities
  /-- Art. 2(3)(c): a power of confiscation of Directive 2014/42/EU, by target. -/
  | directivePowers (t : Confiscation.Target)
  /-- Art. 2(3)(d): any other power of confiscation following proceedings in relation to a
      criminal offence, including confiscation without a final conviction. -/
  | otherPowers (withoutConviction : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(3)(d) and C-8/24, point 1: the basis does not require a conviction. -/
def PropertyBasis.withoutConviction : PropertyBasis → Bool
  | .otherPowers w => w
  | _ => false

/-- Art. 2(1) and (8)(a): a freezing order and its issuing authority. -/
structure FreezingOrder where
  /-- Art. 2(8)(a): judge, court or public prosecutor, or another authority (validated or not). -/
  authority : IssuingAuthority
  /-- Art. 2(1): issued to prevent destruction, transformation, removal, transfer or disposal of
      property with a view to its confiscation. -/
  withAViewToConfiscation : Bool
  /-- Art. 1(1) and (4): the proceedings. -/
  proceedings : Proceedings := .criminal
  deriving Repr

/-- Art. 2(1) and (8)(a)(ii) with Art. 1: a freezing order within the Regulation; an order of a
    non-judicial authority must be validated. -/
def FreezingOrder.covered (f : FreezingOrder) : Bool :=
  f.authority.qualifies && f.withAViewToConfiscation && f.proceedings.inScope

/-- Art. 2(8)(a)(ii): a freezing order of an unvalidated non-judicial authority is not covered. -/
theorem unvalidated_not_covered (b : Bool) (p : Proceedings) :
    (FreezingOrder.mk (.other false) b p).covered = false := by
  simp [FreezingOrder.covered, IssuingAuthority.qualifies]

/-- Art. 2(2) with Art. 1 and C-8/24: a confiscation order. -/
structure ConfiscationOrder where
  /-- Art. 2(2): a final penalty or measure. -/
  final : Bool
  /-- Art. 2(2): imposed by a court. -/
  byCourt : Bool
  /-- Art. 2(2): following proceedings in relation to a criminal offence. -/
  followingCriminalProceedings : Bool
  /-- Art. 2(2): resulting in the final deprivation of property. -/
  finalDeprivation : Bool
  /-- Art. 1(1) and (4): the proceedings. -/
  proceedings : Proceedings := .criminal
  /-- C-8/24: imposed in a judgment acquitting the defendants. -/
  inAcquittal : Bool := false
  /-- C-8/24: concerning an offence committed by a person who was not indicted. -/
  offenderNotIndicted : Bool := false
  deriving Repr

/-- Art. 2(2) with Art. 1(1) and (4): a confiscation order within the Regulation. -/
def ConfiscationOrder.covered (c : ConfiscationOrder) : Bool :=
  c.final && c.byCourt && c.followingCriminalProceedings && c.finalDeprivation &&
    c.proceedings.inScope

/-- C-8/24, point 1: an acquittal of the defendants, or the absence of an indictment of the
    person involved in the offence, does not take an order outside the Regulation. -/
theorem acquittal_irrelevant (c : ConfiscationOrder) (a n : Bool) :
    { c with inAcquittal := a, offenderNotIndicted := n }.covered = c.covered := rfl

/-- Art. 1(4): an order issued in civil or administrative proceedings is never covered. -/
theorem civil_excluded (c : ConfiscationOrder) :
    { c with proceedings := .civil }.covered = false ∧
    { c with proceedings := .administrative }.covered = false := by
  simp [ConfiscationOrder.covered, Proceedings.inScope]

/-! ## Double criminality (Art. 3) -/

/-- Art. 3(1): the 32 categories of offences, the same list as Annex D of Directive
    2014/41/EU. -/
def art3List : List AnnexD := annexD

/-- Art. 3(1) lists 32 categories. -/
theorem art3List_length : art3List.length = 32 := InvestigationOrder.annexD_length

/-- Arts. 3, 8(1)(d), (e) and 19(1)(d), (f): the offence giving rise to the order. -/
structure Offence where
  /-- Art. 3(1): the listed category under the law of the issuing State, if any. -/
  category : Option AnnexD := none
  /-- Art. 3(1): maximum custodial sentence in the issuing State, in months. -/
  maxSentenceMonths : Nat := 0
  /-- Art. 3(2): the conduct is an offence under the law of the executing State. -/
  offenceInExecutingState : Bool := true
  /-- Arts. 8(1)(e) and 19(1)(f): the only gap is that the executing State has no tax, duty,
      customs or exchange rule of the same kind. -/
  taxKindOnly : Bool := false
  deriving Repr

/-- Art. 3(1): a listed offence punishable by a maximum of at least three years (36 months);
    double criminality is not verified. -/
def Offence.listed (o : Offence) : Bool := o.category.isSome && decide (36 ≤ o.maxSentenceMonths)

/-- Art. 3(2) with Arts. 8(1)(e) and 19(1)(f): the ground of absent double criminality, only for
    offences outside Art. 3(1) and never for a mere difference of tax or customs rules. -/
def Offence.dualCriminalityGround (o : Offence) : Bool :=
  !o.listed && !o.offenceInExecutingState && !o.taxKindOnly

/-- Art. 3(1): for a listed offence the double criminality ground never applies. -/
theorem listed_no_dual (o : Offence) (h : o.listed = true) : o.dualCriminalityGround = false := by
  simp [Offence.dualCriminalityGround, h]

/-- Arts. 8(1)(e) and 19(1)(f), second clause: a difference of tax or customs rules is never a
    ground. -/
theorem tax_kind_no_dual (o : Offence) (h : o.taxKindOnly = true) :
    o.dualCriminalityGround = false := by
  simp [Offence.dualCriminalityGround, h]

/-- Art. 3(1): a heavier maximum sentence keeps a listed offence listed. -/
theorem listed_mono (o : Offence) (h : o.listed = true) (m : Nat) (hm : o.maxSentenceMonths ≤ m) :
    { o with maxSentenceMonths := m }.listed = true := by
  simp only [Offence.listed, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, Nat.le_trans h.2 hm⟩

/-! ## Grounds for non-recognition and non-execution (Arts. 8 and 19) and C-8/24 -/

/-- Arts. 8(1) and 19(1): the facts relevant to the grounds for refusal. -/
structure Facts where
  /-- Arts. 3, 8(1)(d), (e) and 19(1)(d), (f): the offence. -/
  offence : Offence := {}
  /-- Arts. 8(1)(a) and 19(1)(a): execution would be contrary to ne bis in idem. -/
  neBisInIdem : Bool := false
  /-- Arts. 8(1)(b) and 19(1)(b): a privilege or immunity, or press-freedom rules, prevent
      execution. -/
  immunityOrPress : Bool := false
  /-- Arts. 8(1)(c) and 19(1)(c): the certificate is incomplete or manifestly incorrect and was
      not completed after consultation. -/
  certificateDefective : Bool := false
  /-- Arts. 8(1)(d) and 19(1)(d): the offence was committed, wholly or partially, outside the
      issuing State. -/
  outsideIssuingState : Bool := false
  /-- Arts. 8(1)(d) and 19(1)(d): ...and wholly or partially in the executing State. -/
  partlyInExecutingState : Bool := false
  /-- Art. 19(1)(e): the rights of affected persons make execution impossible under the law of
      the executing State, including after a remedy under Art. 33. -/
  affectedRightsBar : Bool := false
  /-- Art. 19(1)(g): the confiscation order is linked to a final conviction. -/
  linkedToConviction : Bool := false
  /-- Art. 19(1)(g): according to the certificate the person did not appear in person. -/
  absentAtTrial : Bool := false
  /-- Art. 19(1)(g)(i): summoned in person, or otherwise unequivocally aware, and informed that
      an order could be handed down. -/
  summonedOrAware : Bool := false
  /-- Art. 19(1)(g)(ii): aware of the trial and defended by a mandated lawyer. -/
  defendedByMandatedLawyer : Bool := false
  /-- Art. 19(1)(g)(iii): served and informed of the right to a retrial or appeal, did not
      contest or did not request it in time. -/
  didNotContest : Bool := false
  /-- Arts. 8(1)(f) and 19(1)(h): substantial grounds, on specific and objective evidence, to
      believe in a manifest breach of a relevant Charter right. -/
  manifestBreach : Bool := false
  /-- C-8/24, point 2: the alleged breach occurred in the proceedings in the issuing State. -/
  breachInIssuingState : Bool := false
  /-- C-8/24, point 2: the person was effectively served, in a language he or she understands,
      with parts of the judgment sufficient to appeal. -/
  servedSufficiently : Bool := false
  /-- C-8/24, point 2: the person did not use the remedies available in the issuing State. -/
  remediesUnused : Bool := false
  /-- Art. 23(2): the order is issued against a legal person. -/
  againstLegalPerson : Bool := false
  /-- Art. 23(2): the executing State recognises criminal liability of legal persons. -/
  corporateLiabilityInExecutingState : Bool := true
  deriving Repr

/-- Arts. 8(1) and 19(1): the grounds, named after the points of Art. 19(1). -/
inductive Ground where
  /-- Arts. 8(1)(a) and 19(1)(a). -/
  | neBisInIdem
  /-- Arts. 8(1)(b) and 19(1)(b). -/
  | immunity
  /-- Arts. 8(1)(c) and 19(1)(c). -/
  | certificate
  /-- Arts. 8(1)(d) and 19(1)(d). -/
  | territoriality
  /-- Art. 19(1)(e) only. -/
  | affectedRights
  /-- Arts. 8(1)(e) and 19(1)(f). -/
  | dualCriminality
  /-- Art. 19(1)(g) only. -/
  | inAbsentia
  /-- Arts. 8(1)(f) and 19(1)(h). -/
  | fundamentalRights
  deriving DecidableEq, Repr

/-- Arts. 8 and 19: all grounds, in the order of Art. 19(1). -/
def allGrounds : List Ground :=
  [.neBisInIdem, .immunity, .certificate, .territoriality, .affectedRights, .dualCriminality,
   .inAbsentia, .fundamentalRights]

/-- Arts. 8(1)(d) and 19(1)(d): offence partly outside the issuing State and partly in the
    executing State, and not an offence there (no tax exception in this point). -/
def Facts.territoriality (f : Facts) : Bool :=
  f.outsideIssuingState && f.partlyInExecutingState && !f.offence.offenceInExecutingState

/-- Art. 19(1)(g): absence at a trial resulting in an order linked to a final conviction, unless
    one of the cases (i) to (iii) is stated in the certificate. -/
def Facts.inAbsentia (f : Facts) : Bool :=
  f.linkedToConviction && f.absentAtTrial &&
    !(f.summonedOrAware || f.defendedByMandatedLawyer || f.didNotContest)

/-- Art. 19(1)(h) as interpreted in C-8/24, point 2: no refusal for an alleged breach in the
    issuing State where the person, sufficiently served, did not use the remedies there. -/
def Facts.fundamentalRights (f : Facts) : Bool :=
  f.manifestBreach && !(f.breachInIssuingState && f.servedSufficiently && f.remediesUnused)

/-- Art. 8(1): whether a ground for refusing a freezing order applies. -/
def Facts.freezingGround (f : Facts) : Ground → Bool
  | .neBisInIdem => f.neBisInIdem
  | .immunity => f.immunityOrPress
  | .certificate => f.certificateDefective
  | .territoriality => f.territoriality
  | .affectedRights => false
  | .dualCriminality => f.offence.dualCriminalityGround
  | .inAbsentia => false
  | .fundamentalRights => f.manifestBreach

/-- Art. 19(1): whether a ground for refusing a confiscation order applies. -/
def Facts.confiscationGround (f : Facts) : Ground → Bool
  | .neBisInIdem => f.neBisInIdem
  | .immunity => f.immunityOrPress
  | .certificate => f.certificateDefective
  | .territoriality => f.territoriality
  | .affectedRights => f.affectedRightsBar
  | .dualCriminality => f.offence.dualCriminalityGround
  | .inAbsentia => f.inAbsentia
  | .fundamentalRights => f.fundamentalRights

/-- Arts. 8(1) and 19(1): the grounds for refusing an order of the given kind. -/
def Facts.grounds (f : Facts) : OrderKind → List Ground
  | .freezing => allGrounds.filter f.freezingGround
  | .confiscation => allGrounds.filter f.confiscationGround

/-- Arts. 8(1), (2) and 19(1), (2): the executing authority may refuse "only where" a ground
    applies, and only after consulting the issuing authority. -/
def Facts.mayRefuse (f : Facts) (k : OrderKind) (consulted : Bool) : Bool :=
  !(f.grounds k).isEmpty && consulted

/-- Arts. 7(1) and 18(1): without a ground (or before consultation), the order must be
    recognised, unless postponed. -/
def Facts.mustRecognise (f : Facts) (k : OrderKind) (consulted : Bool) : Bool :=
  !f.mayRefuse k consulted

/-- Arts. 8(1) and 19(1): the grounds are exhaustive; no ground, no refusal. -/
theorem no_ground_no_refusal (f : Facts) (k : OrderKind) (c : Bool) (h : f.grounds k = []) :
    f.mayRefuse k c = false := by
  simp [Facts.mayRefuse, h]

/-- Arts. 8(2) and 19(2): no refusal without prior consultation. -/
theorem refusal_needs_consultation (f : Facts) (k : OrderKind) : f.mayRefuse k false = false := by
  simp [Facts.mayRefuse]

/-- Arts. 8(1) and 19(1): every freezing ground is a confiscation ground, except where C-8/24
    excludes the fundamental-rights ground. -/
theorem freezing_ground_confiscation (f : Facts) (g : Ground) (h : f.freezingGround g = true)
    (hr : f.remediesUnused = false) : f.confiscationGround g = true := by
  cases g <;> simp_all [Facts.freezingGround, Facts.confiscationGround, Facts.fundamentalRights]

/-- Art. 3(1) with Arts. 8(1)(e) and 19(1)(f): a listed offence carrying three years removes the
    double criminality ground for both kinds of order. -/
theorem listed_no_dual_ground (f : Facts) (h : f.offence.listed = true) :
    f.freezingGround .dualCriminality = false ∧ f.confiscationGround .dualCriminality = false := by
  simp [Facts.freezingGround, Facts.confiscationGround, listed_no_dual _ h]

/-- Art. 19(1)(g): the in-absentia ground needs an order linked to a final conviction, so it
    never applies to non-conviction-based confiscation. -/
theorem inAbsentia_needs_conviction (f : Facts) (h : f.linkedToConviction = false) :
    f.inAbsentia = false := by
  simp [Facts.inAbsentia, h]

/-- Art. 19(1)(g)(ii): a person defended at trial by a mandated lawyer cannot rely on the
    in-absentia ground. -/
theorem lawyer_excludes_inAbsentia (f : Facts) (h : f.defendedByMandatedLawyer = true) :
    f.inAbsentia = false := by
  simp [Facts.inAbsentia, h]

/-- C-8/24, point 2: the counterexample: an alleged breach in the issuing State, a person served
    sufficiently and remedies unused gives a freezing ground (Art. 8(1)(f), outside the ruling)
    but no confiscation ground (Art. 19(1)(h)). -/
theorem c8_24_counterexample :
    let f : Facts := { manifestBreach := true, breachInIssuingState := true,
                       servedSufficiently := true, remediesUnused := true }
    f.freezingGround .fundamentalRights = true ∧ f.confiscationGround .fundamentalRights = false :=
  ⟨rfl, rfl⟩

/-- Art. 23(2): the grounds do not depend on the order being issued against a legal person or on
    the executing State's rules on corporate criminal liability. -/
theorem legal_person_irrelevant (f : Facts) (a b : Bool) (g : Ground) :
    { f with againstLegalPerson := a, corporateLiabilityInExecutingState := b }.confiscationGround g
      = f.confiscationGround g ∧
    { f with againstLegalPerson := a, corporateLiabilityInExecutingState := b }.freezingGround g
      = f.freezingGround g := by
  cases g <;> exact ⟨rfl, rfl⟩

/-- Art. 8(4): after recognition, a ground discovered during execution allows the executing
    authority to stop execution only after discussion with the issuing authority without a
    solution (and if the issuing authority has not withdrawn the order). -/
def mayStopFreezing (groundDuringExecution discussed solutionReached withdrawn : Bool) : Bool :=
  groundDuringExecution && discussed && !solutionReached && !withdrawn

/-! ## Transmission to several executing States (Arts. 5 and 15) -/

/-- Arts. 5 and 15: what the order concerns and the facts allowing a transmission to several
    States. -/
structure Transmission where
  /-- Arts. 5(2) and 15(2) (specific items) or 5(3) and 15(3) (an amount of money). -/
  amountOfMoney : Bool
  /-- Arts. 5(2)(a) and 15(2)(a): different items believed to be in different States. -/
  itemsInDifferentStates : Bool := false
  /-- Arts. 5(2)(b) and 15(2)(b): one item requires action in more than one State. -/
  itemNeedsSeveralStates : Bool := false
  /-- Arts. 5(3) and 15(3): the issuing authority considers there is a specific need. -/
  specificNeed : Bool := false
  deriving Repr

/-- Arts. 5(1) and 15(1): one executing State at a time, unless paragraph 2 or 3 applies. -/
def Transmission.severalAllowed (t : Transmission) : Bool :=
  if t.amountOfMoney then t.specificNeed
  else t.itemsInDifferentStates || t.itemNeedsSeveralStates

/-! ## Time limits (Arts. 9, 12(2) and 20) -/

/-- Art. 9(3): first minute after the 48 hours within which the executing authority decides on
    recognition of an urgent freezing order received at minute `receivedAt`. -/
def urgentDecisionDeadline (receivedAt : Nat) : Nat := GDPR.Breach.hourPeriodEnd 48 receivedAt

/-- Art. 9(3), second sentence: first minute after the 48 hours, from the decision, within which
    the concrete execution measures are taken. -/
def urgentExecutionDeadline (decidedAt : Nat) : Nat := GDPR.Breach.hourPeriodEnd 48 decidedAt

/-- Art. 9(3): the times of an urgent freezing order (minutes on a common clock). -/
structure UrgentTimeline where
  /-- Art. 9(3): receipt of the freezing certificate by the executing authority. -/
  receivedAt : Nat
  /-- Art. 9(3): decision on recognition. -/
  decidedAt : Nat
  /-- Art. 9(3): concrete measures of execution taken. -/
  executedAt : Nat
  deriving Repr

/-- Art. 9(3): both 48-hour limits are met. -/
def UrgentTimeline.onTime (t : UrgentTimeline) : Bool :=
  decide (t.decidedAt < urgentDecisionDeadline t.receivedAt) &&
    decide (t.executedAt < urgentExecutionDeadline t.decidedAt)

/-- Art. 9(3): a decision within 48 clock hours of receipt is in time. -/
theorem decision_within_48h (r d : Nat) (h : d ≤ r + 48 * 60) : d < urgentDecisionDeadline r := by
  unfold urgentDecisionDeadline GDPR.Breach.hourPeriodEnd
  omega

/-- Art. 9(3): the 48 hours are never shorter than 48 clock hours, nor longer than 49. -/
theorem urgentDecisionDeadline_bounds (r : Nat) :
    r + 48 * 60 < urgentDecisionDeadline r ∧ urgentDecisionDeadline r ≤ r + 49 * 60 := by
  unfold urgentDecisionDeadline GDPR.Breach.hourPeriodEnd
  omega

/-- Art. 9(3): when both limits are met, the order is executed less than 98 hours after
    receipt. -/
theorem urgent_execution_bound (t : UrgentTimeline) (h : t.onTime = true) :
    t.executedAt < t.receivedAt + 98 * 60 := by
  simp only [UrgentTimeline.onTime, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨h1, h2⟩ := h
  unfold urgentDecisionDeadline GDPR.Breach.hourPeriodEnd at h1
  unfold urgentExecutionDeadline GDPR.Breach.hourPeriodEnd at h2
  omega

/-- Art. 9(3): the decision deadline is monotone in the time of receipt. -/
theorem urgentDecisionDeadline_mono {a b : Nat} (h : a ≤ b) :
    urgentDecisionDeadline a ≤ urgentDecisionDeadline b := by
  unfold urgentDecisionDeadline GDPR.Breach.hourPeriodEnd
  have : a / 60 ≤ b / 60 := Nat.div_le_div_right h
  omega

/-- Art. 9(5) and (6): where a 48-hour limit cannot be met, the executing authority informs the
    issuing authority immediately and consults it; the obligation to decide and execute without
    delay remains. -/
def missedLimitDuties (missed : Bool) : List String :=
  if missed then ["inform the issuing authority immediately, with reasons (Art. 9(5))",
                  "consult on a schedule (Art. 9(5))",
                  "decide and execute without delay (Art. 9(6))"]
  else []

/-- Art. 20(1): last day for the decision on recognition and execution of a confiscation order,
    45 days after receipt of the certificate (Regulation 1182/71, with the holidays `hol`). -/
def confiscationDecisionDeadline (hol : List Date) (received : Date) : Date :=
  Reg1182_71.periodEndDate hol received (.days 45)

/-- Art. 20(1): the executing authority always has at least 45 full days. -/
theorem confiscationDeadline_ge (hol : List Date) (received : Date) :
    received.toDays + 45 ≤ (confiscationDecisionDeadline hol received).toDays := by
  unfold confiscationDecisionDeadline Reg1182_71.periodEndDate
  rw [(Date.ofDays_spec _).2]
  exact Reg1182_71.days_le_periodEnd hol received 45

/-- Art. 20(1): a later receipt never gives an earlier deadline. -/
theorem confiscationDeadline_mono (hol : List Date) {a b : Date} (h : a ≤ b) :
    confiscationDecisionDeadline hol a ≤ confiscationDecisionDeadline hol b := by
  show (Date.ofDays (Reg1182_71.periodEnd hol a (.days 45))).toDays ≤
    (Date.ofDays (Reg1182_71.periodEnd hol b (.days 45))).toDays
  rw [(Date.ofDays_spec _).2, (Date.ofDays_spec _).2]
  exact Reg1182_71.periodEnd_days_mono h hol 45

/-- Art. 20(1): the decision is in time if taken on or before the last day. -/
def confiscationDecisionOnTime (hol : List Date) (received decided : Date) : Bool :=
  decide (decided ≤ confiscationDecisionDeadline hol received)

/-- Art. 12(2): last day of the six weeks for the issuing authority's response to a request to
    limit the freezing period, from its receipt of the request. -/
def limitationResponseDeadline (hol : List Date) (requestReceived : Date) : Date :=
  Reg1182_71.periodEndDate hol requestReceived (.weeks 6)

/-- Art. 12(2), last sentence: on `asOf`, the executing authority is no longer obliged to execute
    the freezing order if the six weeks have expired without a response within them. -/
def obligationLapsed (hol : List Date) (requestReceived : Date) (response : Option Date)
    (asOf : Date) : Bool :=
  let d := limitationResponseDeadline hol requestReceived
  decide (d < asOf) &&
    match response with
    | none => true
    | some r => decide (d < r)

/-- Art. 12(2): a response within the six weeks keeps the property frozen under Art. 12(1). -/
theorem timely_response_keeps (hol : List Date) (req r asOf : Date)
    (h : r ≤ limitationResponseDeadline hol req) :
    obligationLapsed hol req (some r) asOf = false := by
  have h' : r.toDays ≤ (limitationResponseDeadline hol req).toDays := h
  have hn : ¬ limitationResponseDeadline hol req < r := fun x => by
    have : (limitationResponseDeadline hol req).toDays < r.toDays := x
    omega
  simp [obligationLapsed, hn]

/-- Art. 12(1) and (2): property stays frozen until a definitive response to the confiscation
    order, a withdrawal (Art. 27(1)), or the lapse of Art. 12(2). -/
def remainsFrozen (definitiveResponse withdrawn lapsed : Bool) : Bool :=
  !definitiveResponse && !withdrawn && !lapsed

/-! ## Postponement (Arts. 10 and 21) -/

/-- Art. 10(1): grounds of postponement of a freezing order. -/
inductive FreezingPostponement where
  /-- Art. 10(1)(a): execution might damage an ongoing criminal investigation. -/
  | damagesInvestigation
  /-- Art. 10(1)(b): the property is already subject to an existing freezing order. -/
  | alreadyFrozen
  /-- Art. 10(1)(c): an existing order in other proceedings in the executing State;
      `hasPriority` records whether it has priority under national law over later criminal
      freezing orders. -/
  | otherProceedings (hasPriority : Bool)
  deriving DecidableEq, Repr

/-- Art. 10(1)(c), last clause: point (c) only applies to an existing order with priority. -/
def FreezingPostponement.allowed : FreezingPostponement → Bool
  | .otherProceedings p => p
  | _ => true

/-- Art. 10(1): how long the postponement may last. -/
inductive PostponedUntil where
  /-- Art. 10(1)(a), 21(1)(a): such time as the executing authority considers reasonable. -/
  | reasonableTime
  /-- Art. 10(1)(b), (c): until the existing order is withdrawn. -/
  | existingOrderWithdrawn
  /-- Arts. 21(1)(b) to (d), 21(4): until the ground has ceased to exist. -/
  | groundCeases
  deriving DecidableEq, Repr

/-- Art. 10(1): the end of a freezing postponement. -/
def FreezingPostponement.until : FreezingPostponement → PostponedUntil
  | .damagesInvestigation => .reasonableTime
  | _ => .existingOrderWithdrawn

/-- Art. 21(1): grounds of postponement of a confiscation order. -/
inductive ConfiscationPostponement where
  /-- Art. 21(1)(a): execution might damage an ongoing criminal investigation. -/
  | damagesInvestigation
  /-- Art. 21(1)(b): risk that simultaneous execution in several Member States might
      considerably exceed the amount; only for an order concerning an amount of money. -/
  | excessRisk (amountOfMoney considerable : Bool)
  /-- Art. 21(1)(c): ongoing confiscation proceedings in the executing State. -/
  | ongoingConfiscation
  /-- Art. 21(1)(d): a legal remedy under Art. 33 has been invoked. -/
  | legalRemedy
  deriving DecidableEq, Repr

/-- Art. 21(1)(b): the excess ground needs an amount of money and a considerable excess. -/
def ConfiscationPostponement.allowed : ConfiscationPostponement → Bool
  | .excessRisk m c => m && c
  | _ => true

/-- Art. 21(1)(a) and (4): the end of a confiscation postponement. -/
def ConfiscationPostponement.until : ConfiscationPostponement → PostponedUntil
  | .damagesInvestigation => .reasonableTime
  | _ => .groundCeases

/-- Art. 21(1)(b): an order on a specific item can never be postponed for an excess risk. -/
theorem excess_needs_money (c : Bool) :
    (ConfiscationPostponement.excessRisk false c).allowed = false := rfl

/-- Art. 21(2): while a confiscation order is postponed, the executing State takes the measures
    it would take domestically to keep the property available. -/
def conservatoryMeasuresDue (postponed : Bool) : Bool := postponed

/-! ## Impossibility of execution (Arts. 13 and 22) -/

/-- Arts. 13(3) and 22(3): the only circumstances justifying non-execution. -/
inductive Impossibility where
  /-- Point (a): already confiscated. -/
  | alreadyConfiscated
  /-- Point (b): disappeared. -/
  | disappeared
  /-- Point (c): destroyed. -/
  | destroyed
  /-- Point (d): not found at the location indicated in the certificate. -/
  | notFoundAtLocation
  /-- Point (e): location not indicated precisely enough despite consultation. -/
  | locationImprecise
  deriving DecidableEq, Repr

/-- Arts. 13(4) and 22(4): in cases (b), (d) and (e) the order may later be executed without a new
    certificate once the property is located, after checking it is still valid. -/
def Impossibility.laterExecutable : Impossibility → Bool
  | .disappeared | .notFoundAtLocation | .locationImprecise => true
  | _ => false

/-- Arts. 13(3), (5) and 22(3), (5): non-execution is justified only by one of the circumstances
    and, where the issuing authority indicated that property of equivalent value could be frozen
    or confiscated, only if no such property can be found. -/
def nonExecutionJustified (c : Option Impossibility) (equivalentIndicated equivalentAvailable : Bool) :
    Bool :=
  c.isSome && !(equivalentIndicated && equivalentAvailable)

/-- Arts. 13(3) and 22(3): without one of the five circumstances, no non-execution. -/
theorem no_circumstance_no_excuse (e a : Bool) : nonExecutionJustified none e a = false := rfl

/-! ## Amounts of money (Arts. 16(2) and 18(4)) -/

/-- Art. 18(4): the amount still to be confiscated in the executing State, after deducting in
    full what was recovered elsewhere (cents). -/
def remainingAmount (maxAmount recoveredElsewhere : Nat) : Nat := maxAmount - recoveredElsewhere

/-- Arts. 16(2) and 18(4): successive execution in several States, each limited to what remains;
    `available` lists the amount each State can obtain, in order. -/
def executeSequence (maxAmount : Nat) : List Nat → List Nat
  | [] => []
  | a :: rest =>
    let x := min a maxAmount
    x :: executeSequence (remainingAmount maxAmount x) rest

/-- Art. 16(2): the total obtained never exceeds the maximum amount in the order, whatever the
    number of executing States. -/
theorem executeSequence_sum_le (m : Nat) (l : List Nat) : (executeSequence m l).sum ≤ m := by
  induction l generalizing m with
  | nil => simp [executeSequence]
  | cons a rest ih =>
    simp only [executeSequence, List.sum_cons, remainingAmount]
    have := ih (m - min a m)
    omega

/-! ## Victims (Arts. 29 and 30(1) to (5)) -/

/-- Art. 29(2): the conditions for restituting frozen property to the victim. -/
structure FrozenRestitution where
  /-- Art. 29(1): a decision of the issuing State to restitute the property to the victim. -/
  decision : Bool
  /-- Art. 29(2): the property has been frozen. -/
  frozen : Bool
  /-- Art. 29(2)(a): the victim's title is not contested. -/
  titleUncontested : Bool
  /-- Art. 29(2)(b): not required as evidence in criminal proceedings in the executing State. -/
  notEvidence : Bool
  /-- Art. 29(2)(c): the rights of affected persons are not prejudiced. -/
  rightsNotPrejudiced : Bool
  deriving Repr

/-- Art. 29(2): the executing authority must restitute the property as soon as possible. -/
def FrozenRestitution.mustRestitute (r : FrozenRestitution) : Bool :=
  r.decision && r.frozen && r.titleUncontested && r.notEvidence && r.rightsNotPrejudiced

/-- Art. 29(3): where a condition is not met, the executing authority may decide not to
    restitute only after consultation has found no solution. -/
def FrozenRestitution.mayRefuse (r : FrozenRestitution) (consultedNoSolution : Bool) : Bool :=
  r.decision && r.frozen && !r.mustRestitute && consultedNoSolution

/-- Art. 29(2) and (3): restitution and refusal exclude each other. -/
theorem restitution_exclusive (r : FrozenRestitution) (c : Bool) :
    !(r.mustRestitute && r.mayRefuse c) = true := by
  cases h : r.mustRestitute <;> simp [FrozenRestitution.mayRefuse, h]

/-- Art. 30(1) to (5): the decision in favour of the victim accompanying a confiscation order. -/
inductive VictimDecision where
  /-- No decision. -/
  | none
  /-- Art. 30(2), (3): restitution; the property could not be restituted and `correspondingSum`
      is the money obtained in relation to it (cents). -/
  | restitution (correspondingSum : Nat)
  /-- Art. 30(4): compensation up to the amount indicated in the certificate (cents). -/
  | compensation (indicated : Nat)
  /-- Art. 30(5): proceedings to restitute or compensate are pending in the issuing State. -/
  | pending
  deriving DecidableEq, Repr

/-- Art. 30(3), (4): the sum transferred to the victim out of the amount obtained. -/
def victimShare (amount : Nat) : VictimDecision → Nat
  | .restitution s => min s amount
  | .compensation c => min c amount
  | _ => 0

/-- Art. 30(3), (4): the victim never receives more than what was obtained. -/
theorem victimShare_le (amount : Nat) (v : VictimDecision) : victimShare amount v ≤ amount := by
  cases v <;> simp [victimShare, Nat.min_le_right]

/-! ## Disposal of money (Art. 30(7)) -/

/-- Art. 30(7): EUR 10 000, in cents. -/
def threshold : Nat := 1000000

/-- Art. 30(7)(a), (b): the share of the issuing State when nothing else is agreed: nothing up to
    EUR 10 000, half above (rounded down to the cent). -/
def issuingShare (amount : Nat) : Nat := if amount ≤ threshold then 0 else amount / 2

/-- Art. 30(7): what the executing State keeps. -/
def executingShare (amount : Nat) : Nat := amount - issuingShare amount

/-- Art. 30(7)(b): the issuing State's share never exceeds the amount. -/
theorem issuingShare_le (a : Nat) : issuingShare a ≤ a := by
  unfold issuingShare; split <;> omega

/-- Art. 30(7): the two shares add up to the amount. -/
theorem shares_sum (a : Nat) : issuingShare a + executingShare a = a := by
  have := issuingShare_le a
  unfold executingShare; omega

/-- Art. 30(7)(b): the issuing State never receives more than half. -/
theorem issuing_at_most_half (a : Nat) : 2 * issuingShare a ≤ a := by
  unfold issuingShare; split <;> omega

/-- Art. 30(7): the executing State always keeps at least half. -/
theorem executing_at_least_half (a : Nat) : a ≤ 2 * executingShare a := by
  have := issuing_at_most_half a
  have := issuingShare_le a
  unfold executingShare; omega

/-- Art. 30(7)(a): EUR 10 000 or less accrues entirely to the executing State. -/
theorem small_amount_executing (a : Nat) (h : a ≤ threshold) :
    issuingShare a = 0 ∧ executingShare a = a := by
  simp [executingShare, issuingShare, h]

/-- Art. 30(7)(b): above EUR 10 000 the issuing State receives half (to the cent). -/
theorem large_amount_half (a : Nat) (h : threshold < a) : issuingShare a = a / 2 := by
  have : ¬ a ≤ threshold := by omega
  simp [issuingShare, this]

/-- Art. 30(7): the issuing State's share grows with the amount. -/
theorem issuingShare_mono {a b : Nat} (h : a ≤ b) : issuingShare a ≤ issuingShare b := by
  unfold issuingShare
  split <;> split <;> omega

/-- Art. 30(7): counterexample: the executing State's share is not monotone; one cent above
    EUR 10 000 it keeps less than at EUR 10 000. -/
theorem executingShare_not_mono : executingShare 1000001 < executingShare 1000000 := by decide

/-- Art. 30: the result of disposing of money obtained from a confiscation order. -/
structure Disposal where
  /-- Art. 30(3), (4): transferred to the victim. -/
  toVictim : Nat
  /-- Art. 30(7)(b) or the agreement: transferred to the issuing State. -/
  toIssuing : Nat
  /-- Art. 30(7): kept by the executing State. -/
  toExecuting : Nat
  /-- Art. 30(5): disposal suspended pending victim proceedings. -/
  deferred : Bool
  deriving DecidableEq, Repr

/-- Art. 30(3) to (5) and (7): victim first, then the remainder under paragraph 7 or as agreed
    between the Member States (`agreed`, the amount for the issuing State). -/
def dispose (amount : Nat) (v : VictimDecision) (agreed : Option Nat) : Disposal :=
  if v = .pending then { toVictim := 0, toIssuing := 0, toExecuting := 0, deferred := true }
  else
    let victim := victimShare amount v
    let rest := amount - victim
    let iss := match agreed with
      | some k => min k rest
      | none => issuingShare rest
    { toVictim := victim, toIssuing := iss, toExecuting := rest - iss, deferred := false }

/-- Art. 30(7): without a victim decision or an agreement, disposal is the paragraph 7 split. -/
theorem dispose_plain (a : Nat) :
    dispose a .none none = ⟨0, issuingShare a, executingShare a, false⟩ := by
  simp [dispose, victimShare, executingShare]

/-- Art. 30(3), (4) and (7): nothing is lost or created: victim, issuing and executing shares add
    up to the amount, unless disposal is suspended. -/
theorem dispose_sum (a : Nat) (v : VictimDecision) (agreed : Option Nat) (hv : v ≠ .pending) :
    (dispose a v agreed).toVictim + (dispose a v agreed).toIssuing +
      (dispose a v agreed).toExecuting = a := by
  have h1 := victimShare_le a v
  have h2 := issuingShare_le (a - victimShare a v)
  cases agreed <;> simp only [dispose, hv, ite_false] <;> omega

/-- Art. 30(7)(b): without an agreement between the Member States, the issuing State never
    receives more than half of the amount obtained, whatever the victim decision. -/
theorem issuing_never_more_than_half (a : Nat) (v : VictimDecision) :
    2 * (dispose a v none).toIssuing ≤ a := by
  have h1 := victimShare_le a v
  have h2 := issuing_at_most_half (a - victimShare a v)
  by_cases hv : v = .pending
  · simp [dispose, hv]
  · simp only [dispose, hv, ite_false]
    omega

/-- Art. 30(3), (4): the victim is served first: the victim's share does not depend on an
    agreement between the Member States, and the issuing State only shares in the remainder. -/
theorem victim_priority (a : Nat) (v : VictimDecision) (agreed : Option Nat) (hv : v ≠ .pending) :
    (dispose a v agreed).toVictim = victimShare a v ∧
    (dispose a v agreed).toIssuing ≤ a - victimShare a v := by
  have h2 := issuingShare_le (a - victimShare a v)
  refine ⟨by simp [dispose, hv], ?_⟩
  cases agreed with
  | none => simpa [dispose, hv] using h2
  | some k => simp [dispose, hv, Nat.min_le_right]

/-- Art. 30(4): compensation up to the indicated amount is paid in full when the amount obtained
    suffices. -/
theorem compensation_full (a c : Nat) (h : c ≤ a) (agreed : Option Nat) :
    (dispose a (.compensation c) agreed).toVictim = c := by
  simp [dispose, victimShare, Nat.min_eq_left h]

/-- Art. 30(5): while victim proceedings are pending, nothing is disposed of. -/
theorem pending_defers (a : Nat) (agreed : Option Nat) :
    (dispose a .pending agreed).deferred = true ∧ (dispose a .pending agreed).toIssuing = 0 := by
  simp [dispose]

/-- Art. 30(6): ways of disposing of confiscated property other than money. -/
inductive PropertyDisposal where
  /-- Art. 30(6)(a): sale, the proceeds going to paragraph 7. -/
  | sale
  /-- Art. 30(6)(b): transfer to the issuing State. -/
  | transferToIssuing
  /-- Art. 30(6)(c): another disposal under the law of the executing State. -/
  | otherNational
  /-- Art. 30(6)(d): use for public interest or social purposes in the executing State. -/
  | publicInterestUse
  deriving DecidableEq, Repr

/-- Art. 30(6): the facts conditioning each way of disposal. -/
structure PropertyContext where
  /-- Art. 30(6)(b): the confiscation order covers an amount of money. -/
  orderForAmountOfMoney : Bool
  /-- Art. 30(6)(b): the issuing authority consents to the transfer. -/
  consentToTransfer : Bool := false
  /-- Art. 30(6)(d): the issuing State consents to public-interest use. -/
  consentToPublicUse : Bool := false
  /-- Art. 30(6)(c): sale or transfer to the issuing State is possible. -/
  saleOrTransferPossible : Bool := true
  deriving Repr

/-- Art. 30(6): whether a way of disposal is allowed. -/
def PropertyDisposal.allowed (c : PropertyContext) : PropertyDisposal → Bool
  | .sale => true
  | .transferToIssuing => !c.orderForAmountOfMoney || c.consentToTransfer
  | .otherNational => !c.saleOrTransferPossible
  | .publicInterestUse => c.consentToPublicUse

/-- Art. 30(6)(d): public-interest use never happens without the issuing State's consent. -/
theorem public_use_needs_consent (c : PropertyContext) (h : c.consentToPublicUse = false) :
    PropertyDisposal.publicInterestUse.allowed c = false := by
  simp [PropertyDisposal.allowed, h]

/-! ## Remedies and reimbursement (Arts. 33 and 34) -/

/-- Art. 33(1), third sentence: a remedy may suspend execution only for a confiscation order and
    only where the law of the executing State so provides. -/
def remedySuspensive (k : OrderKind) (nationalLawProvides : Bool) : Bool :=
  k == .confiscation && nationalLawProvides

/-- Art. 33(1): a remedy against a freezing order is never suspensive under the Regulation. -/
theorem freezing_remedy_not_suspensive (b : Bool) : remedySuspensive .freezing b = false := rfl

/-- Art. 33(2): the grounds a court of the executing State may examine exclude the substantive
    reasons for issuing the order. -/
def challengeAdmissible (substantiveReasons : Bool) : Bool := !substantiveReasons

/-- Art. 34(1): reimbursement by the issuing State of damages paid by the executing State; `none`
    where the issuing State shows the damage was exclusively due to the executing State, so that
    the amount is to be agreed. -/
def reimbursement (damagesPaid : Nat) (exclusivelyExecuting : Bool) : Option Nat :=
  if exclusivelyExecuting then none else some damagesPaid

end EuLaw.CriminalProcedure.FreezingConfiscationOrders
