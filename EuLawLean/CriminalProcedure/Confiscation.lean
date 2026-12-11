import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Budget.PIFDirective
import EuLawLean.CriminalProcedure.PresumptionOfInnocence

/-!
# Directive 2014/42/EU: freezing and confiscation of instrumentalities and proceeds of crime

Source: Directive 2014/42/EU of the European Parliament and of the Council of 3 April 2014 on the
freezing and confiscation of instrumentalities and proceeds of crime in the European Union,
OJ L 127, 29.4.2014, p. 39, corrected by OJ L 138, 13.5.2014, p. 114, ELI
<http://data.europa.eu/eli/dir/2014/42/oj>, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32014L0042>). Version used: the consolidated
version `02014L0042-20140519`, which is the original text with the corrigendum; CELLAR records
no amending act. The recitals were read in the original text on CELLAR.

## Legal status on 11 December 2026: which text applies

Directive (EU) 2024/1260 of 24 April 2024 on asset recovery and confiscation (OJ L, 2024/1260,
2.5.2024, ELI <http://data.europa.eu/eli/dir/2024/1260/oj>) was read on CELLAR
(<http://publications.europa.eu/resource/celex/32024L1260>). It entered into force on the
twentieth day after publication, 22 May 2024 (its Art. 37). Its Art. 33(1) sets the
transposition deadline at 23 November 2026 (CELLAR's metadata gives the same date). Its Art. 36
replaces Directive 2014/42/EU "with regard to the Member States bound by this Directive",
without prejudice to the transposition dates of the replaced instruments; it sets no separate
repeal date. Recital 63 excludes Denmark and recital 64 excludes Ireland from Directive 2024/1260.

Directive 2014/42/EU binds Ireland (recital 42, opt-in under Protocol No 21, only for the
offences covered by the instruments by which Ireland is bound) and not Denmark (recital 44,
Protocol No 22); the United Kingdom did not take part (recital 43) and has since left the Union.
The `State` type of `PresumptionOfInnocence` is reused.

On 11 December 2026 the transposition deadline of Directive 2024/1260 has passed. The module
therefore models the rules of Directive 2014/42/EU with a dated switch (`regime`): they bind
every Member State except Denmark until 22 November 2026, and from 23 November 2026 only
Ireland, the other Member States being bound by Directive 2024/1260 (not modelled here).

## Checked figures and rules

* Art. 1: minimum rules on freezing with a view to confiscation and on confiscation in criminal
  matters.
* Art. 2: proceeds (any economic advantage derived directly or indirectly, including
  reinvestment, transformation and valuable benefits), property (any description),
  instrumentalities (used or intended to be used to commit an offence), confiscation (final
  deprivation ordered by a court), freezing (temporary prohibition or custody), criminal offence
  (an offence covered by an instrument of Art. 3).
* Art. 3: eleven instruments, points (a) to (k), plus any other instrument that provides
  specifically that the Directive applies; Directive (EU) 2017/1371, Art. 10, read on CELLAR, is
  one (`Budget.PIFDirective`, offences `Budget.EPPO.PifOffence`).
* Art. 4(1): confiscation of instrumentalities, proceeds or property of corresponding value,
  subject to a final conviction, which may result from proceedings in absentia.
* Art. 4(2): where Art. 4(1) is not possible, at least where this results from illness or
  absconding of the suspected or accused person: confiscation of instrumentalities and proceeds
  (not value-equivalent property) if criminal proceedings were initiated for an offence liable to
  give rise to economic benefit and could have led to a conviction had the person stood trial.
* Art. 5: extended confiscation of property belonging to a person convicted of an offence liable
  to give rise to economic benefit, where the court is satisfied that the property derives from
  criminal conduct (disproportion to lawful income is an example of a circumstance); the offences
  of Art. 5(2), points (a) to (d), and any offence punishable by a maximum custodial sentence of
  at least four years (point (e)).
* Art. 6: confiscation of proceeds or corresponding value transferred by, or acquired from, a
  suspected or accused person, at least if the third party knew or ought to have known that the
  purpose was to avoid confiscation (free of charge or significantly below market value as an
  indicator); bona fide third parties are protected (6(2)).
* Art. 7: freezing ordered by a competent authority, urgent action included; property held by a
  third party under Art. 6 can be frozen.
* Art. 8: effective remedy (8(1)); communication of the freezing order as soon as possible after
  execution, with reasons, postponement to protect an investigation (8(2)); duration only while
  necessary (8(3)); court challenge, possibly after judicial validation (8(4)); immediate return
  of frozen property not confiscated (8(5)); reasons, communication and challenge of the
  confiscation order (8(6)); access to a lawyer and information about it (8(7)); challenge of the
  circumstances in Art. 5 proceedings (8(8)); third-party claims of title (8(9)); victims'
  compensation (8(10)).
* Art. 9: detection and tracing even after a final conviction or Art. 4(2) proceedings;
  effective execution of an issued order.
* Art. 10: management of frozen property, with the possibility to sell or transfer; social reuse
  only to be considered (10(3)).
* Art. 11: four statistics every year (11(1)), three more if available centrally (11(2)).
* Art. 12: transposition by 4 October 2016. Art. 13: Commission report by 4 October 2019.
  Art. 14: replacement of Joint Action 98/699/JHA and parts of Framework Decisions 2001/500/JHA
  and 2005/212/JHA. Art. 15: entry into force on the twentieth day after publication
  (19 May 2014). Art. 16: addressees.

## Case law (operative parts read on CELLAR)

* Judgment of 21 October 2021, Okrazhna prokuratura - Varna, C-845/19 and C-863/19,
  EU:C:2021:864: (1) possession of narcotics for distribution is within the Directive even if all
  elements are confined to one Member State (`scope_ignores_crossBorder`); (2) extended
  confiscation requires that the offence of conviction is listed in Art. 5(2) and is liable to
  give rise to economic benefit (`extended_needs_art5_2`); (3) Art. 8(1), (7) and (9) with
  Art. 47 of the Charter preclude confiscating property claimed by a third party who cannot
  appear as a party (`third_party_must_be_heard`).
* Judgment of 28 October 2021, Komisia za protivodeystvie na koruptsiyata, C-319/19,
  EU:C:2021:883: the Directive does not apply to national confiscation ordered in proceedings
  that do not relate to a finding of one or more criminal offences (`ProceedingsKind`).
* Judgment of 19 March 2020, Agro In 2001, C-234/18, EU:C:2020:221: its operative part
  interprets Framework Decision 2005/212/JHA only (civil confiscation not precluded); it is not
  modelled as a rule of this Directive.

## Assumptions

* Directive 2024/1260, Art. 36, gives no date for the replacement; it is read as taking effect
  for the bound Member States at the transposition deadline of 23 November 2026, the
  "without prejudice" clause keeping Directive 2014/42/EU's obligations until then.
* Ireland is bound only for offences covered by instruments by which it is bound (recital 42):
  this is a Boolean input of `obligationApplies`.
* Art. 3: references in the listed instruments to later replacing acts (for example Directive
  (EU) 2017/541 replacing Framework Decision 2002/475/JHA) are covered through the replacing
  act's own clause construing references; each constructor of `Instrument` stands for the
  instrument and its successors.
* "Could have led to a conviction", "satisfied that the property is derived from criminal
  conduct", "knew or ought to have known", "significantly lower than the market value", "as soon
  as possible" and "necessary" are assessments of the national court or authority: Boolean
  inputs.
* Art. 4(2) and Art. 6(1) say "at least": the model gives the minimum Member States must enable,
  not the wider rules they may adopt (Art. 1(2)).
* Art. 5(2)(e): the maximum custodial sentence is the one under the instrument of Art. 3 or, if it
  has no threshold, national law; it is an input in whole years. Art. 5(2)(b) applies "at least
  in cases where the offence has led to economic benefit": modelled as that condition.
* Art. 4(1): a conviction in absentia counts as a final conviction (the text says so); the
  in-absentia flag is recorded but has no effect.

## Not modelled

Art. 1(2) (national procedures), the procedural law of national courts, the statistics' annual
date (the text fixes none), and Directive 2024/1260 itself. Framework Decisions 2003/577/JHA and
2006/783/JHA and Regulation (EU) 2018/1805 on mutual recognition are outside this Directive.
Directive 2015/849 (`Finance.AMLD`) is preventive and has no confiscation rule; money laundering
offences enter the scope through Art. 3(d).
-/

namespace EuLaw.CriminalProcedure.Confiscation

open EuLaw.Time
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)

/-! ## Dates (Arts. 12, 13 and 15) and Directive 2024/1260 -/

/-- Art. 15: publication in the Official Journal, OJ L 127, 29.4.2014. -/
def published : Date := ⟨2014, 4, 29⟩

/-- Art. 15: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 15: the Directive entered into force on 19 May 2014. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2014, 5, 19⟩ := by decide

/-- Art. 12(1): transposition deadline, 4 October 2016. -/
def transpositionDeadline : Date := ⟨2016, 10, 4⟩

/-- Art. 13: the Commission report is due by 4 October 2019. -/
def reportDue : Date := ⟨2019, 10, 4⟩

/-- Directive 2024/1260, Art. 37: publication, OJ L, 2024/1260, 2.5.2024. -/
def replacingPublished : Date := ⟨2024, 5, 2⟩

/-- Directive 2024/1260, Art. 37: entry into force on the twentieth day after publication. -/
def replacingInForce : Date := Institutions.OfficialJournal.entryIntoForce replacingPublished none

/-- Directive 2024/1260, Art. 37: in force on 22 May 2024. -/
theorem replacingInForce_eq : replacingInForce = ⟨2024, 5, 22⟩ := by decide

/-- Directive 2024/1260, Art. 33(1): transposition by 23 November 2026, read (assumption) as the
    date from which Art. 36 replaces this Directive for the Member States bound by it. -/
def replacementDate : Date := ⟨2026, 11, 23⟩

/-- Arts. 12, 13 and 15 with Directive 2024/1260: the key dates are in order. -/
theorem dates_in_order :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < reportDue ∧
    reportDue < replacingInForce ∧ replacingInForce < replacementDate := by
  decide

/-- Art. 14(1): the provisions replaced by this Directive for the Member States bound by it. -/
def replacedProvisions : List String :=
  ["Joint Action 98/699/JHA",
   "Framework Decision 2001/500/JHA, Art. 1(a), Art. 3 and Art. 4",
   "Framework Decision 2005/212/JHA, Art. 1 (first four indents) and Art. 3"]

/-! ## Member States bound and the switch to Directive 2024/1260 -/

/-- Recitals 42 to 44: Denmark is not bound; Ireland opted in under Protocol No 21. -/
def bound : State → Bool
  | .denmark => false
  | .ireland => true
  | .otherMemberState => true

/-- Directive 2024/1260, Art. 36 with recitals 63 and 64: neither Denmark nor Ireland is bound
    by it. -/
def boundByReplacing : State → Bool
  | .denmark => false
  | .ireland => false
  | .otherMemberState => true

/-- The confiscation regime that binds a Member State on a date (Art. 15 of this Directive,
    Arts. 33 and 36 of Directive 2024/1260). -/
inductive Regime where
  /-- Not bound by this Directive (Denmark, or before 19 May 2014). -/
  | notBound
  /-- Directive 2014/42/EU. -/
  | dir2014_42
  /-- Directive (EU) 2024/1260, which replaces this Directive (its Art. 36). -/
  | dir2024_1260
  deriving DecidableEq, Repr

/-- Art. 15 and Directive 2024/1260, Art. 36: regime binding a Member State on a date. -/
def regime : State → Date → Regime
  | .denmark, _ => .notBound
  | .ireland, d => if d < entryIntoForce then .notBound else .dir2014_42
  | .otherMemberState, d =>
    if d < entryIntoForce then .notBound
    else if d < replacementDate then .dir2014_42
    else .dir2024_1260

/-- Recital 42 and Arts. 12 and 15: the obligations of this Directive apply to a Member State on a
    date; for Ireland only for offences covered by an instrument that binds Ireland. -/
def obligationApplies (s : State) (d : Date) (irelandBoundByInstrument : Bool) : Bool :=
  regime s d == .dir2014_42 && (s != .ireland || irelandBoundByInstrument)

/-- Directive 2024/1260, Art. 36: on 11 December 2026 this Directive binds Ireland, while the
    other Member States (Denmark apart) are bound by Directive 2024/1260. -/
theorem regime_11_december_2026 :
    regime .ireland ⟨2026, 12, 11⟩ = .dir2014_42 ∧
    regime .otherMemberState ⟨2026, 12, 11⟩ = .dir2024_1260 ∧
    regime .denmark ⟨2026, 12, 11⟩ = .notBound := by
  decide

/-- Directive 2024/1260, Art. 36: the day before its transposition deadline this Directive still
    bound every Member State except Denmark. -/
theorem regime_22_november_2026 :
    regime .ireland ⟨2026, 11, 22⟩ = .dir2014_42 ∧
    regime .otherMemberState ⟨2026, 11, 22⟩ = .dir2014_42 := by
  decide

/-- Directive 2024/1260, Art. 36: once replaced, this Directive stays replaced for the Member
    States bound by Directive 2024/1260. -/
theorem replaced_after_switch (d : Date) (h : replacementDate ≤ d) :
    regime .otherMemberState d = .dir2024_1260 := by
  have h' : replacementDate.toDays ≤ d.toDays := h
  have hE : entryIntoForce.toDays < replacementDate.toDays := by decide
  have n1 : ¬ d < entryIntoForce := fun x => by
    have : d.toDays < entryIntoForce.toDays := x
    omega
  have n2 : ¬ d < replacementDate := fun x => by
    have : d.toDays < replacementDate.toDays := x
    omega
  simp only [regime, n1, n2, ite_false]

/-- Recital 42 with Directive 2024/1260, recital 64: Ireland stays under this Directive after
    its entry into force. -/
theorem ireland_keeps_directive (d : Date) (h : entryIntoForce ≤ d) :
    regime .ireland d = .dir2014_42 := by
  have n1 : ¬ d < entryIntoForce := fun x => by
    have : d.toDays < entryIntoForce.toDays := x
    have h' : entryIntoForce.toDays ≤ d.toDays := h
    omega
  simp only [regime, n1, ite_false]

/-- Recital 44: Denmark is never bound. -/
theorem denmark_never (d : Date) (b : Bool) : obligationApplies .denmark d b = false := by
  simp [obligationApplies, regime]

/-! ## Scope (Arts. 2(6) and 3) and C-319/19 -/

/-- Art. 3: the instruments whose offences are covered. -/
inductive Instrument where
  /-- Art. 3(a): Convention on the fight against corruption involving officials (1997). -/
  | corruptionConvention
  /-- Art. 3(b): Framework Decision 2000/383/JHA (euro counterfeiting). -/
  | euroCounterfeiting
  /-- Art. 3(c): Framework Decision 2001/413/JHA (non-cash means of payment). -/
  | nonCashFraud
  /-- Art. 3(d): Framework Decision 2001/500/JHA (money laundering). -/
  | moneyLaundering
  /-- Art. 3(e): Framework Decision 2002/475/JHA (terrorism). -/
  | terrorism
  /-- Art. 3(f): Framework Decision 2003/568/JHA (corruption in the private sector). -/
  | privateCorruption
  /-- Art. 3(g): Framework Decision 2004/757/JHA (illicit drug trafficking). -/
  | drugTrafficking
  /-- Art. 3(h): Framework Decision 2008/841/JHA (organised crime). -/
  | organisedCrime
  /-- Art. 3(i): Directive 2011/36/EU (trafficking in human beings). -/
  | humanTrafficking
  /-- Art. 3(j): Directive 2011/93/EU (sexual abuse of children). -/
  | childSexualAbuse
  /-- Art. 3(k): Directive 2013/40/EU (attacks against information systems). -/
  | informationSystems
  /-- Art. 3, last clause: Directive (EU) 2017/1371 (PIF), whose Art. 10 refers to this
      Directive. -/
  | pifDirective
  /-- Art. 3, last clause: another instrument providing specifically that this Directive
      applies. -/
  | otherSpecificReference
  /-- An offence not covered by any of these instruments. -/
  | notCovered
  deriving DecidableEq, Repr

/-- Art. 3(a) to (k): the eleven listed instruments. -/
def art3List : List Instrument :=
  [.corruptionConvention, .euroCounterfeiting, .nonCashFraud, .moneyLaundering, .terrorism,
   .privateCorruption, .drugTrafficking, .organisedCrime, .humanTrafficking, .childSexualAbuse,
   .informationSystems]

/-- Art. 3: eleven instruments are listed. -/
theorem art3List_length : art3List.length = 11 := rfl

/-- Arts. 2(6) and 3: offences covered by a listed instrument or by an instrument referring
    specifically to this Directive. -/
def Instrument.inScope : Instrument → Bool
  | .notCovered => false
  | _ => true

/-- Art. 3 with Directive 2017/1371, Art. 10: the instrument of a PIF offence. -/
def ofPif (_ : Budget.EPPO.PifOffence) : Instrument := .pifDirective

/-- Art. 3 with Directive 2017/1371, Art. 10: every PIF offence is within the scope. -/
theorem pif_in_scope (o : Budget.EPPO.PifOffence) : (ofPif o).inScope = true := rfl

/-- Art. 5(2): the offence categories relevant to extended confiscation. -/
inductive Art5Category where
  /-- Art. 5(2)(a): active and passive corruption (private sector, or officials). -/
  | corruption
  /-- Art. 5(2)(b): participation in a criminal organisation. -/
  | organisedCrime
  /-- Art. 5(2)(c): the child pornography offences of Directive 2011/93/EU listed there. -/
  | childPornography
  /-- Art. 5(2)(d): illegal system or data interference affecting a significant number of
      information systems through a tool. -/
  | cyberAttackWithTool
  /-- Art. 5(2)(d): producing or making available tools, at least where not minor. -/
  | cyberTools
  /-- Any other offence (only point (e) can then apply). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(6): a criminal offence, with the facts relevant to Arts. 4 and 5. -/
structure Offence where
  /-- Art. 3: the instrument covering the offence. -/
  instrument : Instrument
  /-- Art. 5(2)(e): maximum custodial sentence in whole years. -/
  maxCustodialYears : Nat
  /-- Arts. 4(2) and 5(1): the offence is liable to give rise, directly or indirectly, to
      economic benefit. -/
  liableToEconomicBenefit : Bool
  /-- Art. 5(2): category of the offence. -/
  category : Art5Category
  /-- Art. 5(2)(b): the offence has led to economic benefit. -/
  ledToEconomicBenefit : Bool
  /-- Whether elements of the offence are located in more than one Member State (irrelevant,
      C-845/19). -/
  crossBorder : Bool
  deriving DecidableEq, Repr

/-- Arts. 2(6) and 3: the offence is a criminal offence within the meaning of the Directive. -/
def Offence.inScope (o : Offence) : Bool := o.instrument.inScope

/-- Art. 3 as interpreted in C-845/19 (point 1): a purely domestic offence is within the
    scope. -/
theorem scope_ignores_crossBorder (o : Offence) (b : Bool) :
    ({ o with crossBorder := b } : Offence).inScope = o.inScope := rfl

/-- Kind of national confiscation proceedings (C-319/19). -/
inductive ProceedingsKind where
  /-- Proceedings relating to the finding of one or more criminal offences. -/
  | criminal
  /-- Proceedings not relating to a finding of a criminal offence (civil confiscation of
      illegally obtained assets). -/
  | civilWithoutOffence
  deriving DecidableEq, Repr

/-- Art. 1(1) as interpreted in C-319/19: the Directive applies only to confiscation relating to
    a finding of a criminal offence. -/
def ProceedingsKind.directiveApplies : ProceedingsKind → Bool
  | .criminal => true
  | .civilWithoutOffence => false

/-! ## Definitions (Art. 2) -/

/-- Art. 2(2): an item of property of any description, with the facts of Art. 2(1) and (3). -/
structure Asset where
  /-- Value in cents. -/
  value : Nat
  /-- Art. 2(3): used or intended to be used, in any manner, wholly or in part, to commit an
      offence. -/
  usedForOffence : Bool
  /-- Art. 2(1): an economic advantage derived directly or indirectly from an offence, including
      reinvestment, transformation and valuable benefits. -/
  derivedFromOffence : Bool
  deriving DecidableEq, Repr

/-- Art. 2(3): instrumentalities. -/
def Asset.isInstrumentality (a : Asset) : Bool := a.usedForOffence

/-- Art. 2(1): proceeds. -/
def Asset.isProceeds (a : Asset) : Bool := a.derivedFromOffence

/-- Arts. 4 to 6: what a confiscation targets. -/
inductive Target where
  /-- Art. 2(3): instrumentalities. -/
  | instrumentality
  /-- Art. 2(1): proceeds. -/
  | proceeds
  /-- Art. 4(1) and 6(1): property whose value corresponds to instrumentalities or proceeds. -/
  | valueEquivalent
  /-- Other property of the person (Art. 5 only). -/
  | otherProperty
  deriving DecidableEq, Repr

/-- Art. 2(4) and (5): the two measures. -/
inductive Measure where
  /-- Art. 2(5): freezing, temporary. -/
  | freezing
  /-- Art. 2(4): confiscation, a final deprivation ordered by a court. -/
  | confiscation
  deriving DecidableEq, Repr

/-- Art. 2(4) and (5): confiscation is final, freezing temporary. -/
def Measure.final : Measure → Bool
  | .freezing => false
  | .confiscation => true

/-- Art. 2(4) and Art. 7(1): confiscation is ordered by a court, freezing by a competent
    authority (which may be a court). -/
def Measure.requiresCourt : Measure → Bool
  | .freezing => false
  | .confiscation => true

/-! ## Confiscation (Art. 4) -/

/-- Art. 4(2): reasons why the person cannot stand trial. -/
inductive Impediment where
  /-- No impediment. -/
  | none
  /-- Art. 4(2): illness of the suspected or accused person. -/
  | illness
  /-- Art. 4(2): absconding of the suspected or accused person. -/
  | absconding
  /-- Another reason (for example death or immunity), not required by Art. 4(2). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4(2): the impediments for which non-conviction-based confiscation must at least be
    possible. -/
def Impediment.art4_2 : Impediment → Bool
  | .illness => true
  | .absconding => true
  | _ => false

/-- Art. 4: a case in which confiscation is sought. -/
structure Case where
  /-- Art. 2(6): the offence. -/
  offence : Offence
  /-- Art. 4(1): a final conviction for the offence. -/
  finalConviction : Bool
  /-- Art. 4(1): the conviction results from proceedings in absentia. -/
  inAbsentia : Bool
  /-- Art. 4(2): criminal proceedings have been initiated. -/
  proceedingsInitiated : Bool
  /-- Art. 4(2): the proceedings could have led to a conviction had the person stood trial. -/
  couldHaveLedToConviction : Bool
  /-- Art. 4(2): why the person cannot stand trial. -/
  impediment : Impediment
  deriving DecidableEq, Repr

/-- Art. 4(1): conviction-based confiscation. -/
def Case.art4_1 (c : Case) : Bool := c.offence.inScope && c.finalConviction

/-- Art. 4(2): non-conviction-based confiscation in case of illness or absconding. -/
def Case.art4_2 (c : Case) : Bool :=
  c.offence.inScope && !c.finalConviction && c.impediment.art4_2 && c.proceedingsInitiated &&
    c.offence.liableToEconomicBenefit && c.couldHaveLedToConviction

/-- Art. 4: Member States must enable confiscation of the target. Value-equivalent property only
    under Art. 4(1); other property falls under Art. 5. -/
def confiscationRequired (c : Case) : Target → Bool
  | .instrumentality => c.art4_1 || c.art4_2
  | .proceeds => c.art4_1 || c.art4_2
  | .valueEquivalent => c.art4_1
  | .otherProperty => false

/-- Art. 4: confiscation requires a final conviction unless Art. 4(2) applies (illness or
    absconding). -/
theorem confiscation_needs_conviction (c : Case) (t : Target)
    (h : confiscationRequired c t = true) :
    c.finalConviction = true ∨ c.impediment = .illness ∨ c.impediment = .absconding := by
  rcases c with ⟨o, fc, ia, pi, cl, im⟩
  cases fc
  · right
    cases im <;> cases t <;>
      simp_all [confiscationRequired, Case.art4_1, Case.art4_2, Impediment.art4_2]
  · left; rfl

/-- Art. 4(1) and (2): property of corresponding value can be confiscated only after a final
    conviction. -/
theorem valueEquivalent_needs_conviction (c : Case)
    (h : confiscationRequired c .valueEquivalent = true) : c.finalConviction = true := by
  simp only [confiscationRequired, Case.art4_1, Bool.and_eq_true] at h
  exact h.2

/-- Art. 4(1): a final conviction for an offence in scope is enough, whether or not given in
    absentia. -/
theorem conviction_suffices (c : Case) (hs : c.offence.inScope = true)
    (hc : c.finalConviction = true) (t : Target) (ht : t ≠ .otherProperty) :
    confiscationRequired c t = true := by
  cases t <;> simp_all [confiscationRequired, Case.art4_1]

/-- Arts. 2(6) and 3: no obligation for an offence outside the scope. -/
theorem out_of_scope_nothing (c : Case) (h : c.offence.inScope = false) (t : Target) :
    confiscationRequired c t = false := by
  cases t <;> simp [confiscationRequired, Case.art4_1, Case.art4_2, h]

/-! ## Extended confiscation (Art. 5) -/

/-- Art. 5(2): the offence counts for extended confiscation (points (a) to (e)). -/
def Offence.art5_2 (o : Offence) : Bool :=
  (match o.category with
    | .corruption => true
    | .organisedCrime => o.ledToEconomicBenefit
    | .childPornography => true
    | .cyberAttackWithTool => true
    | .cyberTools => true
    | .other => false) || decide (4 ≤ o.maxCustodialYears)

/-- Art. 5(2)(e): the four-year threshold is monotone in the maximum sentence. -/
theorem art5_2_mono (o : Offence) (h : o.art5_2 = true) (m : Nat) (hm : o.maxCustodialYears ≤ m) :
    ({ o with maxCustodialYears := m } : Offence).art5_2 = true := by
  simp only [Offence.art5_2, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  rcases h with h | h
  · exact Or.inl h
  · exact Or.inr (by omega)

/-- Art. 5(1): a request for extended confiscation of property of a convicted person. -/
structure ExtendedCase where
  /-- Art. 5(1): the offence of conviction. -/
  offence : Offence
  /-- Art. 5(1): the person has been convicted. -/
  convicted : Bool
  /-- Art. 5(1): the property belongs to the convicted person. -/
  propertyOfConvicted : Bool
  /-- Art. 5(1): the court is satisfied that the property derives from criminal conduct. -/
  courtSatisfied : Bool
  /-- Art. 5(1): value of the property in cents. -/
  value : Nat
  /-- Art. 5(1): lawful income of the convicted person in cents. -/
  lawfulIncome : Nat
  deriving DecidableEq, Repr

/-- Art. 5(1): an example of a circumstance, the value is disproportionate to lawful income. -/
def ExtendedCase.disproportionate (e : ExtendedCase) : Bool := decide (e.lawfulIncome < e.value)

/-- Art. 5: Member States must enable extended confiscation. -/
def ExtendedCase.required (e : ExtendedCase) : Bool :=
  e.offence.inScope && e.convicted && e.offence.liableToEconomicBenefit && e.offence.art5_2 &&
    e.propertyOfConvicted && e.courtSatisfied

/-- Art. 5(1): extended confiscation needs the court's satisfaction that the property derives
    from criminal conduct. -/
theorem extended_needs_court (e : ExtendedCase) (h : e.required = true) :
    e.courtSatisfied = true := by
  simp only [ExtendedCase.required, Bool.and_eq_true] at h
  exact h.2

/-- Art. 5 as interpreted in C-845/19 (point 2): extended confiscation needs a conviction for an
    offence listed in Art. 5(2) and liable to give rise to economic benefit. -/
theorem extended_needs_art5_2 (e : ExtendedCase) (h : e.required = true) :
    e.convicted = true ∧ e.offence.art5_2 = true ∧ e.offence.liableToEconomicBenefit = true := by
  simp only [ExtendedCase.required, Bool.and_eq_true] at h
  exact ⟨h.1.1.1.1.2, h.1.1.2, h.1.1.1.2⟩

/-! ## Confiscation from a third party (Art. 6) -/

/-- Art. 6(1): a transfer to, or acquisition by, a third party. -/
structure Transfer where
  /-- Art. 6(1): what was transferred. -/
  target : Target
  /-- Art. 6(1): transferred by, or acquired from, a suspected or accused person. -/
  fromSuspect : Bool
  /-- Art. 6(1): the third party knew or ought to have known that the purpose was to avoid
      confiscation. -/
  knewOrOughtToHaveKnown : Bool
  /-- Art. 6(1): price paid in cents. -/
  price : Nat
  /-- Art. 6(1): the price is significantly lower than the market value (assessment). -/
  significantlyLower : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1): concrete indicator, free of charge or significantly below market value. -/
def Transfer.indicator (t : Transfer) : Bool := t.price == 0 || t.significantlyLower

/-- Art. 6(2): a bona fide third party (neither knew nor ought to have known). -/
def Transfer.bonaFide (t : Transfer) : Bool := !t.knewOrOughtToHaveKnown

/-- Art. 6(1): Member States must at least enable confiscation from the third party of proceeds
    or property of corresponding value. -/
def Transfer.required (t : Transfer) : Bool :=
  (t.target == .proceeds || t.target == .valueEquivalent) && t.fromSuspect &&
    t.knewOrOughtToHaveKnown

/-- Art. 6(1): third-party confiscation needs knowledge or constructive knowledge. -/
theorem third_party_needs_knowledge (t : Transfer) (h : t.required = true) :
    t.knewOrOughtToHaveKnown = true := by
  simp only [Transfer.required, Bool.and_eq_true] at h
  exact h.2

/-- Art. 6(2): a bona fide third party is never subject to Art. 6(1). -/
theorem bonaFide_protected (t : Transfer) (h : t.bonaFide = true) : t.required = false := by
  simp only [Transfer.bonaFide, Bool.not_eq_true'] at h
  simp [Transfer.required, h]

/-- Art. 6(1): instrumentalities are not within the minimum rule on third parties. -/
theorem third_party_not_instrumentalities (t : Transfer) (h : t.target = .instrumentality) :
    t.required = false := by
  simp [Transfer.required, h]

/-! ## Freezing (Art. 7) -/

/-- Art. 7: a freezing order. -/
structure FreezingOrder where
  /-- Art. 7(1): with a view to possible subsequent confiscation. -/
  withViewToConfiscation : Bool
  /-- Art. 7(1): ordered by a competent authority. -/
  competentAuthority : Bool
  /-- Art. 7(2): the property is in the possession of a third party. -/
  heldByThirdParty : Bool
  /-- Art. 7(2): the third party is one referred to in Art. 6. -/
  thirdPartyArt6 : Bool
  deriving DecidableEq, Repr

/-- Art. 7: the freezing must be available under the Directive. -/
def FreezingOrder.covered (f : FreezingOrder) : Bool :=
  f.withViewToConfiscation && f.competentAuthority && (!f.heldByThirdParty || f.thirdPartyArt6)

/-- Art. 7(2): property held by an Art. 6 third party can be frozen. -/
theorem freeze_third_party (f : FreezingOrder) (h1 : f.withViewToConfiscation = true)
    (h2 : f.competentAuthority = true) (h3 : f.thirdPartyArt6 = true) : f.covered = true := by
  simp [FreezingOrder.covered, h1, h2, h3]

/-! ## Safeguards (Art. 8) -/

/-- Art. 8(2): the freezing order has been duly communicated, or communication is postponed to
    avoid jeopardising a criminal investigation. -/
def freezingCommunicationOk (communicatedSoon reasonsGiven postponedForInvestigation : Bool) :
    Bool :=
  (communicatedSoon && reasonsGiven) || postponedForInvestigation

/-- Art. 8(3) and (5): what happens to frozen property. -/
inductive FrozenOutcome where
  /-- Art. 8(3): the freezing order remains in force. -/
  | remainsFrozen
  /-- Art. 2(4): the property is confiscated. -/
  | confiscated
  /-- Art. 8(5): the property is returned immediately. -/
  | returned
  deriving DecidableEq, Repr

/-- Art. 8(3) and (5): the freezing lasts while necessary; frozen property not confiscated is
    returned. -/
def frozenOutcome (confiscated stillNecessary : Bool) : FrozenOutcome :=
  if confiscated then .confiscated else if stillNecessary then .remainsFrozen else .returned

/-- Art. 8(3) and (5): property that is no longer needed and not confiscated is returned. -/
theorem returned_when_unnecessary : frozenOutcome false false = .returned := rfl

/-- Art. 8(1) and (6) to (10): the confiscation proceedings. -/
structure ConfiscationProceedings where
  /-- Art. 8(6): reasons are given for the confiscation order. -/
  reasonsGiven : Bool
  /-- Art. 8(6): the order is communicated to the person affected. -/
  communicated : Bool
  /-- Art. 8(1) and (6): an effective possibility to challenge the order before a court. -/
  courtChallenge : Bool
  /-- Art. 8(7): access to a lawyer throughout the proceedings. -/
  lawyerAccess : Bool
  /-- Art. 8(7): the person is informed of the right to a lawyer. -/
  informedOfLawyer : Bool
  /-- Art. 8(8): the proceedings are extended confiscation under Art. 5. -/
  art5Proceedings : Bool
  /-- Art. 8(8): the affected person can challenge the circumstances of the case. -/
  canChallengeCircumstances : Bool
  /-- Art. 8(9): a third party claims title or another property right. -/
  thirdPartyClaim : Bool
  /-- Art. 8(1), (7) and (9): the third party can appear as a party (C-845/19, point 3). -/
  thirdPartyCanAppear : Bool
  /-- Art. 8(10): victims can still seek compensation. -/
  victimsCompensationPreserved : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1) and (6) to (10): the proceedings respect the safeguards. -/
def ConfiscationProceedings.compliant (p : ConfiscationProceedings) : Bool :=
  p.reasonsGiven && p.communicated && p.courtChallenge && p.lawyerAccess && p.informedOfLawyer &&
    (!p.art5Proceedings || p.canChallengeCircumstances) &&
    (!p.thirdPartyClaim || p.thirdPartyCanAppear) && p.victimsCompensationPreserved

/-- Art. 8(1), (7) and (9) with Art. 47 of the Charter, as interpreted in C-845/19 (point 3):
    confiscation of property claimed by a third party who cannot appear as a party does not
    comply. -/
theorem third_party_must_be_heard (p : ConfiscationProceedings) (h1 : p.thirdPartyClaim = true)
    (h2 : p.thirdPartyCanAppear = false) : p.compliant = false := by
  simp [ConfiscationProceedings.compliant, h1, h2]

/-- Art. 8(8): in Art. 5 proceedings the affected person must be able to challenge the
    circumstances. -/
theorem art5_challenge_needed (p : ConfiscationProceedings) (h1 : p.art5Proceedings = true)
    (h2 : p.canChallengeCircumstances = false) : p.compliant = false := by
  simp [ConfiscationProceedings.compliant, h1, h2]

/-! ## Execution, management and statistics (Arts. 9 to 11) -/

/-- Art. 9: the stage at which tracing is sought. -/
inductive TracingStage where
  /-- Before a final conviction. -/
  | beforeConviction
  /-- Art. 9: after a final conviction. -/
  | afterConviction
  /-- Art. 9: after proceedings under Art. 4(2). -/
  | afterArt4_2
  deriving DecidableEq, Repr

/-- Art. 9: detection and tracing must be possible at every stage, including after a final
    conviction or Art. 4(2) proceedings. -/
def tracingAvailable (_ : TracingStage) : Bool := true

/-- Art. 9: effective execution is required once a confiscation order has been issued. -/
def executionRequired (orderIssued : Bool) : Bool := orderIssued

/-- Art. 10(1) and (2): adequate management of frozen property, including the possibility to sell
    or transfer it. Art. 10(3) social reuse is only to be considered and is not a condition. -/
def managementCompliant (adequateManagement saleOrTransferPossible _socialReuse : Bool) : Bool :=
  adequateManagement && saleOrTransferPossible

/-- Art. 10(3): social reuse of confiscated property is not required. -/
theorem socialReuse_optional (a b : Bool) :
    managementCompliant a b false = managementCompliant a b true := rfl

/-- Art. 11: the yearly statistics sent to the Commission (values in cents). -/
structure Statistics where
  /-- Art. 11(1)(a): freezing orders executed. -/
  freezingOrders : Option Nat
  /-- Art. 11(1)(b): confiscation orders executed. -/
  confiscationOrders : Option Nat
  /-- Art. 11(1)(c): estimated value of property frozen. -/
  valueFrozen : Option Nat
  /-- Art. 11(1)(d): estimated value of property recovered at confiscation. -/
  valueRecovered : Option Nat
  /-- Art. 11(2)(a): requests for freezing orders to be executed in another Member State. -/
  freezingRequestsAbroad : Option Nat
  /-- Art. 11(2)(b): requests for confiscation orders to be executed in another Member State. -/
  confiscationRequestsAbroad : Option Nat
  /-- Art. 11(2)(c): value recovered following execution in another Member State. -/
  valueRecoveredAbroad : Option Nat
  deriving DecidableEq, Repr

/-- Art. 11(1) and (2): the statistics are complete; the Art. 11(2) items only if available at a
    central level. -/
def Statistics.complete (s : Statistics) (availableCentrally : Bool) : Bool :=
  s.freezingOrders.isSome && s.confiscationOrders.isSome && s.valueFrozen.isSome &&
    s.valueRecovered.isSome &&
    (!availableCentrally ||
      (s.freezingRequestsAbroad.isSome && s.confiscationRequestsAbroad.isSome &&
        s.valueRecoveredAbroad.isSome))

/-! ## Witnesses and counterexamples -/

/-- Art. 3(g) and Art. 5(2)(e): witness, a drug-trafficking offence punishable by ten years. -/
def drugOffence : Offence := ⟨.drugTrafficking, 10, true, .other, true, false⟩

/-- Art. 4(2): non-vacuity witness, an absconded suspect whose trial could have led to a
    conviction. -/
def abscondedCase : Case := ⟨drugOffence, false, false, true, true, .absconding⟩

/-- Art. 4(2): the absconded suspect's proceeds must be confiscable without conviction. -/
theorem absconded_witness : confiscationRequired abscondedCase .proceeds = true := by decide

/-- Art. 4(2): counterexample, the death of the suspect is not an impediment Art. 4(2) requires
    Member States to cover, so no confiscation is required. -/
theorem death_counterexample :
    confiscationRequired { abscondedCase with impediment := .other } .proceeds = false := by
  decide

/-- Art. 4(2): even for an absconded suspect, property of corresponding value is not covered. -/
theorem absconded_no_value_equivalent :
    confiscationRequired abscondedCase .valueEquivalent = false := by decide

/-- Art. 5(1): counterexample, a disproportionate fortune alone is not enough without the court's
    satisfaction. -/
theorem disproportion_not_enough :
    let e : ExtendedCase := ⟨drugOffence, true, true, false, 50_000_000, 3_000_000⟩
    e.disproportionate = true ∧ e.required = false := by
  decide

/-- Art. 6(1): counterexample, a gift (an indicator) to an unaware recipient does not trigger
    third-party confiscation. -/
theorem gift_to_unaware_recipient :
    let t : Transfer := ⟨.proceeds, true, false, 0, true⟩
    t.indicator = true ∧ t.required = false := by
  decide

end EuLaw.CriminalProcedure.Confiscation
