import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.CriminalProcedure.PresumptionOfInnocence
import EuLawLean.CriminalProcedure.Terrorism
import EuLawLean.CriminalProcedure.Confiscation
import EuLawLean.Finance.AMLD
import EuLawLean.Sanctions.Thematic

/-!
# Directive (EU) 2018/1673 on combating money laundering by criminal law

Source: Directive (EU) 2018/1673 of the European Parliament and of the Council of 23 October 2018
on combating money laundering by criminal law, OJ L 284, 12.11.2018, p. 22, ELI
<http://data.europa.eu/eli/dir/2018/1673/oj>, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32018L1673>).

## Version used and amendments checked

Version used: the consolidated text `02018L1673-20240519`. CELLAR records one amending act,
Directive (EU) 2024/1226 (M1, violation of Union restrictive measures), which is included in that
consolidation: its only change to this Directive is the new point (w) of Art. 2(1) (the text
marks M1 on that point alone). The dates of Directive 2024/1226 (entry into force 19 May 2024,
transposition by 20 May 2025) are taken from `EuLaw.Sanctions.Directive2024_1226`
(`Sanctions/Thematic.lean`); its Arts. 18 and 20 were not re-read in this run. No later amending
act is recorded. Pending proposals were not checked against their text; none is modelled.

The original text (OJ L 284) was read on CELLAR for its recitals, which the consolidated text
omits. Recital 23: Ireland (and the United Kingdom, no longer a Member State) did not take part in
the adoption and is not bound (Protocol No 21). Recital 24: Denmark is not bound (Protocol No 22)
and Framework Decision 2001/500/JHA continues to bind it. The `State` type and `State.bound` of
`PresumptionOfInnocence` (Denmark and Ireland not bound) are reused.

Reused: `Terrorism.Entity` and `Terrorism.LeadingBasis` (same definition of legal person and
the same three bases of a leading position, Arts. 2(3) and 7(1) here); `AMLD.isObliged` for the
obliged entities of Art. 2 of Directive (EU) 2015/849 (Art. 6(1)(b) here); `Confiscation.regime`
for the confiscation instrument of Art. 9.

## Checked figures and rules

* Art. 1: minimum rules (1(1)); money laundering of property derived from offences affecting the
  Union's financial interests is excluded and left to Directive (EU) 2017/1371 (1(2)).
* Art. 2(1): criminal activity: any offence punishable by deprivation of liberty or a detention
  order for a maximum of more than one year or, for Member States with a minimum threshold
  system, for a minimum of more than six months; "in any case" the categories of points (a) to
  (w). The original text has 22 categories, (a) to (v); Directive 2024/1226 added (w), violation
  of Union restrictive measures, so the text in force has 23. Point (q) covers tax crimes
  relating to direct and indirect taxes, as laid down in national law (recital 8: not
  harmonised). Art. 2(2): property; Art. 2(3): legal person (States, public bodies exercising
  State authority and public international organisations excluded).
* Art. 3(1): intentional (a) conversion or transfer, knowing the property derives from criminal
  activity, for the purpose of concealing or disguising its illicit origin or of assisting a
  person involved to evade the legal consequences; (b) concealment or disguise of the true
  nature, source, location, disposition, movement, rights or ownership, knowing; (c) acquisition,
  possession or use, knowing at the time of receipt.
* Art. 3(2): Member States may extend the offences to an offender who suspected or ought to have
  known.
* Art. 3(3): (a) no prior or simultaneous conviction for the criminal activity is required;
  (b) the factual elements and the perpetrator's identity need not all be established; (c) the
  offences extend to property derived from conduct in another Member State or a third country
  that would be criminal activity domestically.
* Art. 3(4): for 3(3)(c), Member States may require double criminality, except for the offences
  of Art. 2(1)(a) to (e) and (h) as defined in the applicable Union law.
* Art. 3(5): self-laundering: points (a) and (b) of 3(1) (not (c)) are punishable when committed
  by persons who committed, or were involved in, the criminal activity.
* Art. 4: aiding and abetting, inciting and attempting an offence of Art. 3(1) and (5) (not of
  Art. 3(2)).
* Art. 5: effective, proportionate and dissuasive penalties for Arts. 3 and 4 (5(1)); a maximum
  term of imprisonment of at least four years for Art. 3(1) and (5) (5(2), not for Art. 4 or
  Art. 3(2)); additional sanctions or measures where necessary (5(3)).
* Art. 6: for Art. 3(1), (5) and Art. 4, mandatory aggravating circumstances: (a) within a
  criminal organisation (Framework Decision 2008/841/JHA), (b) the offender is an obliged entity
  (Art. 2 of Directive 2015/849) acting in the exercise of professional activities (6(1));
  optional: (a) laundered property of considerable value, (b) property derived from Art. 2(1)(a)
  to (e) or (h) (6(2)).
* Art. 7: liability of legal persons for Art. 3(1), (5) and Art. 4 committed for their benefit by
  a person with a leading position based on representation, decisions or control (7(1)), or made
  possible by lack of supervision or control (7(2)); natural persons may still be prosecuted
  (7(3)).
* Art. 8: sanctions for legal persons, which shall include criminal or non-criminal fines and may
  include (a) exclusion from public benefits or aid, (b) temporary or permanent exclusion from
  public funding (tenders, grants, concessions), (c) temporary or permanent disqualification from
  commercial activities, (d) judicial supervision, (e) judicial winding-up, (f) temporary or
  permanent closure of establishments.
* Art. 9: freezing and confiscation of proceeds and instrumentalities in accordance with
  Directive 2014/42/EU.
* Art. 10: mandatory jurisdiction on territory (in whole or in part) and nationality (10(1));
  extension to habitual residents and to offences for the benefit of a legal person established
  on the territory, with information to the Commission (10(2)); cooperation to centralise
  proceedings, four factors, possible referral to Eurojust (10(3)).
* Art. 11: effective investigative tools for Art. 3(1), (5) and Art. 4.
* Art. 12: replacement of Art. 1(b) and Art. 2 of Framework Decision 2001/500/JHA for the Member
  States bound.
* Art. 13: transposition by 3 December 2020.
* Art. 14: Commission reports by 3 December 2022 (compliance) and 3 December 2023 (added value).
* Art. 15: entry into force on the twentieth day after publication (12 November 2018), so on
  2 December 2018. Art. 16: addressed to the Member States in accordance with the Treaties.

## Case law

C-790/19 Parchetul de pe lângă Tribunalul Braşov (LG and MH), judgment of 2 September 2021
(CELEX 62019CJ0790), read on CELLAR in this run. The operative part interprets Art. 1(2)(a) of
Directive 2005/60/EC, not this Directive: that provision does not preclude national law making
the perpetrator of the predicate offence liable for money laundering. Paragraphs 63 to 65 state
that Art. 3(5) of this Directive covers the conduct of Art. 3(1)(a) and that only this
Directive, whose transposition period expired on 3 December 2020, imposed an obligation under
EU law to criminalise self-laundering (`euSelfLaunderingObligation`).

## Assumptions

* Art. 2(1): penalties are in whole months; "more than one year" is more than 12 months and "a
  minimum of more than six months" is more than 6 months. The "or" is read literally: the
  maximum test applies in every Member State, and the minimum test is added in Member States with
  a minimum threshold system (`ThresholdSystem`).
* Art. 2(1)(w): the category is listed from the entry into force of Directive 2024/1226
  (19 May 2024, the date of the consolidated version); the obligation to transpose it runs from
  20 May 2025 (`Category.obligationDate`).
* Art. 3(1)(c): the knowledge "at the time of receipt" is a separate input; knowledge acquired
  later does not satisfy point (c).
* Art. 3(2): the optional extension is modelled only for third-party launderers; for a
  self-launderer the Directive requires nothing beyond Art. 3(5) (Member States remain free under
  Art. 1(1)).
* Art. 3(4): "as defined in the applicable Union law" is an input of the case; the set of points
  (a) to (e) and (h) is shared with Art. 6(2)(b).
* Art. 6(2)(a): "considerable value" is not defined; it is a national threshold in cents.
* Art. 6(1)(b): the reference to Art. 2 of Directive 2015/849 is evaluated with `AMLD.isObliged`;
  how it reads after the repeal of that Directive on 10 July 2027 is not modelled.
* Art. 9: the confiscation instrument of a Member State bound by this Directive follows
  `Confiscation.regime` (Directive 2014/42/EU until 22 November 2026, Directive 2024/1260
  afterwards). Art. 36(2) of Directive 2024/1260 (read on CELLAR): for the Member States bound,
  references to Directive 2014/42/EU are construed as references to Directive 2024/1260.
* Arts. 5(1), 5(3), 8 (effective, proportionate, dissuasive), 10(3) and 11 are qualitative and
  are Boolean inputs; this is their full content.
* Art. 3(5): recital 11 supports leaving point (c) (mere possession or use) out of the required
  self-laundering offence.
* Art. 6(1): recital 15 adds that Member States need not provide the mandatory circumstances where
  national law makes them separate criminal offences that may lead to more severe sanctions; this
  exception is not modelled, so `mandatory_independent` states the rule of Art. 6(1) alone.
* Art. 13(1): "by 3 December 2020" is read as binding on that day (`transpositionDeadline ≤ d`).
  Art. 13(2) (communication of the main provisions of national law) is not modelled.
* Art. 2(2) (property) is not a separate input: every laundering case concerns property.
-/

namespace EuLaw.CriminalProcedure.MoneyLaunderingCrime

open EuLaw.Time
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)
open EuLaw.CriminalProcedure.Terrorism (Entity LeadingBasis)

/-! ## Dates, addressees and replacement (Arts. 12 to 16) -/

/-- Art. 15: publication in OJ L 284 of 12 November 2018. -/
def publication : Date := ⟨2018, 11, 12⟩

/-- Art. 15: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication (some .twentiethDay)

/-- Art. 13(1): transposition by 3 December 2020. -/
def transpositionDeadline : Date := ⟨2020, 12, 3⟩

/-- Art. 14, first paragraph: Commission report on compliance by 3 December 2022. -/
def complianceReportDue : Date := ⟨2022, 12, 3⟩

/-- Art. 14, second paragraph: Commission report on added value and fundamental rights by
    3 December 2023. -/
def addedValueReportDue : Date := ⟨2023, 12, 3⟩

/-- Art. 2(1)(w) as inserted by Directive 2024/1226: entry into force of the amending act. -/
def amendmentInForce : Date := EuLaw.Sanctions.Directive2024_1226.entryIntoForce

/-- Art. 2(1)(w) as inserted by Directive 2024/1226: transposition deadline of the amending act
    (its Art. 20(1)). -/
def amendmentTranspositionDeadline : Date :=
  EuLaw.Sanctions.Directive2024_1226.transpositionDeadline

/-- Art. 15: the Directive entered into force on 2 December 2018. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2018, 12, 2⟩ := by decide

/-- Arts. 13 to 15 and Directive 2024/1226: the dates are in chronological order. -/
theorem dates_in_order :
    publication < entryIntoForce ∧ entryIntoForce < transpositionDeadline ∧
      transpositionDeadline < complianceReportDue ∧ complianceReportDue < addedValueReportDue ∧
      addedValueReportDue < amendmentInForce ∧
      amendmentInForce < amendmentTranspositionDeadline := by
  decide

/-- Art. 16 with recitals 23 and 24: Denmark and Ireland are not bound. -/
def bound (s : State) : Bool := s.bound

/-- Art. 12: the instrument governing the money laundering offence in a Member State. -/
inductive Instrument where
  /-- Framework Decision 2001/500/JHA, Art. 1(b) and Art. 2. -/
  | frameworkDecision2001_500
  /-- Directive (EU) 2018/1673. -/
  | directive2018_1673
  deriving DecidableEq, Repr

/-- Art. 12, first paragraph, and recital 24: Art. 1(b) and Art. 2 of Framework Decision
    2001/500/JHA are replaced for the Member States bound; they keep binding the others. -/
def applicableInstrument (s : State) : Instrument :=
  if bound s then .directive2018_1673 else .frameworkDecision2001_500

/-- Art. 12, second paragraph: for a Member State bound, a reference to the replaced provisions
    is construed as a reference to this Directive. -/
def referenceToFrameworkDecisionMeans (s : State) : Instrument := applicableInstrument s

/-- Art. 12 with recitals 23 and 24: Denmark and Ireland stay under the Framework Decision. -/
theorem denmark_ireland_framework_decision :
    applicableInstrument .denmark = .frameworkDecision2001_500 ∧
      applicableInstrument .ireland = .frameworkDecision2001_500 ∧
      applicableInstrument .otherMemberState = .directive2018_1673 := by
  decide

/-- Arts. 13 and 16: the obligations bind a Member State on a date once it is bound and the
    transposition deadline has passed. -/
def obligationsApply (s : State) (d : Date) : Bool :=
  bound s && decide (transpositionDeadline ≤ d)

/-- Art. 13 with C-790/19, paragraph 65: the obligation under EU law to criminalise
    self-laundering exists only from 3 December 2020, and only for the Member States bound. -/
def euSelfLaunderingObligation (s : State) (d : Date) : Bool := obligationsApply s d

/-- C-790/19, paragraph 65: no EU obligation to criminalise self-laundering on 2 December 2020,
    one from 3 December 2020; never for Denmark or Ireland. -/
theorem c790_19_obligation_dates :
    euSelfLaunderingObligation .otherMemberState ⟨2020, 12, 2⟩ = false ∧
      euSelfLaunderingObligation .otherMemberState ⟨2020, 12, 3⟩ = true ∧
      euSelfLaunderingObligation .denmark ⟨2026, 12, 11⟩ = false ∧
      euSelfLaunderingObligation .ireland ⟨2026, 12, 11⟩ = false := by
  decide

/-! ## Criminal activity (Art. 2(1)) -/

/-- Art. 2(1)(a) to (w): the categories of offences that are criminal activity in any case. -/
inductive Category where
  /-- Art. 2(1)(a): participation in an organised criminal group and racketeering. -/
  | organisedCrime
  /-- Art. 2(1)(b): terrorism. -/
  | terrorism
  /-- Art. 2(1)(c): trafficking in human beings and migrant smuggling. -/
  | traffickingAndSmuggling
  /-- Art. 2(1)(d): sexual exploitation. -/
  | sexualExploitation
  /-- Art. 2(1)(e): illicit trafficking in narcotic drugs and psychotropic substances. -/
  | drugTrafficking
  /-- Art. 2(1)(f): illicit arms trafficking. -/
  | armsTrafficking
  /-- Art. 2(1)(g): illicit trafficking in stolen goods and other goods. -/
  | goodsTrafficking
  /-- Art. 2(1)(h): corruption. -/
  | corruption
  /-- Art. 2(1)(i): fraud. -/
  | fraud
  /-- Art. 2(1)(j): counterfeiting of currency. -/
  | currencyCounterfeiting
  /-- Art. 2(1)(k): counterfeiting and piracy of products. -/
  | productCounterfeiting
  /-- Art. 2(1)(l): environmental crime. -/
  | environmentalCrime
  /-- Art. 2(1)(m): murder, grievous bodily injury. -/
  | murderOrGrievousInjury
  /-- Art. 2(1)(n): kidnapping, illegal restraint and hostage-taking. -/
  | kidnapping
  /-- Art. 2(1)(o): robbery or theft. -/
  | robberyOrTheft
  /-- Art. 2(1)(p): smuggling. -/
  | smuggling
  /-- Art. 2(1)(q): tax crimes relating to direct and indirect taxes, as laid down in national
      law. -/
  | taxCrime
  /-- Art. 2(1)(r): extortion. -/
  | extortion
  /-- Art. 2(1)(s): forgery. -/
  | forgery
  /-- Art. 2(1)(t): piracy. -/
  | piracy
  /-- Art. 2(1)(u): insider trading and market manipulation. -/
  | marketAbuse
  /-- Art. 2(1)(v): cybercrime. -/
  | cybercrime
  /-- Art. 2(1)(w), inserted by Directive 2024/1226: violation of Union restrictive measures. -/
  | restrictiveMeasuresViolation
  deriving DecidableEq, Repr

/-- Art. 2(1): the categories in the order of the text, (a) to (w). -/
def allCategories : List Category :=
  [.organisedCrime, .terrorism, .traffickingAndSmuggling, .sexualExploitation, .drugTrafficking,
   .armsTrafficking, .goodsTrafficking, .corruption, .fraud, .currencyCounterfeiting,
   .productCounterfeiting, .environmentalCrime, .murderOrGrievousInjury, .kidnapping,
   .robberyOrTheft, .smuggling, .taxCrime, .extortion, .forgery, .piracy, .marketAbuse,
   .cybercrime, .restrictiveMeasuresViolation]

/-- Art. 2(1): 23 categories in the text in force. -/
theorem allCategories_length : allCategories.length = 23 := rfl

/-- Art. 2(1): the list is complete. -/
theorem allCategories_complete (c : Category) : c ∈ allCategories := by
  cases c <;> decide

/-- Art. 2(1)(w): the category inserted by Directive 2024/1226. -/
def Category.addedBy2024_1226 : Category → Bool
  | .restrictiveMeasuresViolation => true
  | _ => false

/-- Art. 2(1): the original text had 22 categories, (a) to (v). -/
theorem original_categories_length :
    (allCategories.filter (fun c => !c.addedBy2024_1226)).length = 22 := by
  decide

/-- Art. 2(1) and Directive 2024/1226: a category is in the text on a date (point (w) from
    19 May 2024). -/
def listedOn (d : Date) (c : Category) : Bool :=
  !c.addedBy2024_1226 || decide (amendmentInForce ≤ d)

/-- Arts. 13(1) and Directive 2024/1226, Art. 20(1): date by which a category must be covered in
    national law. -/
def Category.obligationDate (c : Category) : Date :=
  if c.addedBy2024_1226 then amendmentTranspositionDeadline else transpositionDeadline

/-- Arts. 3(4) and 6(2)(b): the categories of Art. 2(1)(a) to (e) and (h). -/
def Category.coreListed : Category → Bool
  | .organisedCrime | .terrorism | .traffickingAndSmuggling | .sexualExploitation
  | .drugTrafficking | .corruption => true
  | _ => false

/-- Arts. 3(4) and 6(2)(b): six categories are singled out. -/
theorem coreListed_count : (allCategories.filter Category.coreListed).length = 6 := by
  decide

/-- Art. 2(1): how a Member State sets the penalty threshold for offences. -/
inductive ThresholdSystem where
  /-- Maximum penalties: more than one year. -/
  | maximum
  /-- Minimum threshold system: in addition, a minimum of more than six months. -/
  | minimum
  deriving DecidableEq, Repr

/-- Art. 2(1): a national offence from which property may derive. -/
structure PredicateOffence where
  /-- Art. 2(1)(a) to (w): the category, if any. -/
  category : Option Category
  /-- Art. 2(1): maximum deprivation of liberty or detention order, in months (0 if none). -/
  maxMonths : Nat
  /-- Art. 2(1): minimum deprivation of liberty or detention order, in months (0 if none). -/
  minMonths : Nat
  deriving DecidableEq, Repr

/-- Art. 2(1): the penalty threshold (strict inequalities, assumption on the "or"). -/
def thresholdMet (sys : ThresholdSystem) (o : PredicateOffence) : Bool :=
  match sys with
  | .maximum => decide (12 < o.maxMonths)
  | .minimum => decide (12 < o.maxMonths) || decide (6 < o.minMonths)

/-- Art. 2(1): criminal activity: a listed category in any case, otherwise the threshold. -/
def isCriminalActivity (sys : ThresholdSystem) (d : Date) (o : PredicateOffence) : Bool :=
  (match o.category with
   | some c => listedOn d c
   | none => false) || thresholdMet sys o

/-- Art. 2(1), "in any case": a listed category is criminal activity whatever the penalty. -/
theorem listed_is_criminal_activity (sys : ThresholdSystem) (d : Date) (c : Category)
    (maxM minM : Nat) (h : listedOn d c = true) :
    isCriminalActivity sys d ⟨some c, maxM, minM⟩ = true := by
  simp [isCriminalActivity, h]

/-- Art. 2(1)(q): a tax crime is criminal activity even if punishable only by a fine. -/
theorem taxCrime_always (sys : ThresholdSystem) (d : Date) :
    isCriminalActivity sys d ⟨some .taxCrime, 0, 0⟩ = true := by
  simp [isCriminalActivity, listedOn, Category.addedBy2024_1226]

/-- Art. 2(1): the threshold is monotone in the penalties. -/
theorem thresholdMet_mono (sys : ThresholdSystem) {o o' : PredicateOffence}
    (h1 : o.maxMonths ≤ o'.maxMonths) (h2 : o.minMonths ≤ o'.minMonths)
    (h : thresholdMet sys o = true) : thresholdMet sys o' = true := by
  cases sys <;> simp [thresholdMet] at h ⊢ <;> omega

/-- Art. 2(1): a maximum of exactly one year is not enough; one month more is. -/
theorem threshold_boundary :
    thresholdMet .maximum ⟨none, 12, 0⟩ = false ∧ thresholdMet .maximum ⟨none, 13, 0⟩ = true := by
  decide

/-- Art. 2(1): a minimum of seven months counts only in a minimum threshold system; six months
    never do. -/
theorem threshold_minimum_system :
    thresholdMet .minimum ⟨none, 12, 7⟩ = true ∧ thresholdMet .maximum ⟨none, 12, 7⟩ = false ∧
      thresholdMet .minimum ⟨none, 12, 6⟩ = false := by
  decide

/-- Art. 2(1)(w): before 19 May 2024 a minor violation of restrictive measures was not listed. -/
theorem restrictiveMeasures_dated :
    isCriminalActivity .maximum ⟨2024, 5, 18⟩ ⟨some .restrictiveMeasuresViolation, 6, 0⟩ = false ∧
      isCriminalActivity .maximum ⟨2024, 5, 19⟩ ⟨some .restrictiveMeasuresViolation, 6, 0⟩ =
        true := by
  decide

/-! ## Origin of the property (Arts. 1(2), 3(3) and 3(4)) -/

/-- Art. 3(3)(c): where the conduct generating the property occurred. -/
inductive Place where
  /-- On the territory of the Member State. -/
  | domestic
  /-- In another Member State. -/
  | otherMemberState
  /-- In a third country. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Arts. 1(2), 2(1) and 3(3): the criminal activity from which the property derives. -/
structure Origin where
  /-- Art. 2(1): the offence, assessed as if it had occurred domestically (Art. 3(3)(c)). -/
  offence : PredicateOffence
  /-- Art. 3(3)(c): where it occurred. -/
  place : Place
  /-- Art. 3(4): the conduct is a criminal offence where it was committed. -/
  criminalWhereCommitted : Bool
  /-- Art. 3(4): the conduct is an offence of Art. 2(1)(a) to (e) or (h) as defined in the
      applicable Union law. -/
  asDefinedInUnionLaw : Bool
  /-- Art. 1(2): the criminal offence affects the Union's financial interests. -/
  affectsUnionFinancialInterests : Bool
  /-- Art. 3(3)(a): a conviction for the criminal activity exists. -/
  predicateConviction : Bool
  /-- Art. 3(3)(b): the perpetrator of the criminal activity is identified. -/
  perpetratorIdentified : Bool
  deriving DecidableEq, Repr

/-- Arts. 2, 3 and 6: the choices left to the Member State. -/
structure NationalLaw where
  /-- Art. 2(1): the threshold system. -/
  system : ThresholdSystem
  /-- Art. 3(2): extension to an offender who suspected or ought to have known. -/
  extendsToSuspicion : Bool
  /-- Art. 3(4): double criminality required for foreign criminal activity. -/
  requiresDualCriminality : Bool
  /-- Art. 6(2)(a): considerable value is an aggravating circumstance. -/
  considerableValueAggravates : Bool
  /-- Art. 6(2)(a): the national value from which property is of considerable value, in cents. -/
  considerableValueCents : Nat
  /-- Art. 6(2)(b): derivation from Art. 2(1)(a) to (e) or (h) is an aggravating circumstance. -/
  listedPredicateAggravates : Bool
  deriving DecidableEq, Repr

/-- Art. 3(4): double criminality may not be required for these offences. -/
def dualCriminalityBarred (o : Origin) : Bool :=
  match o.offence.category with
  | some c => c.coreListed && o.asDefinedInUnionLaw
  | none => false

/-- Art. 3(3)(c) and (4): foreign criminal activity counts, subject to any double criminality
    requirement the Member State may impose. -/
def foreignOriginOk (law : NationalLaw) (o : Origin) : Bool :=
  match o.place with
  | .domestic => true
  | _ => !law.requiresDualCriminality || dualCriminalityBarred o || o.criminalWhereCommitted

/-- Arts. 1(2), 2(1), 3(3) and 3(4): the property derives from criminal activity within the
    scope of this Directive. Conviction and identification are deliberately not used
    (Art. 3(3)(a) and (b)). -/
def originQualifies (law : NationalLaw) (d : Date) (o : Origin) : Bool :=
  !o.affectsUnionFinancialInterests && isCriminalActivity law.system d o.offence &&
    foreignOriginOk law o

/-- Art. 3(3)(c): domestic origin never needs double criminality. -/
theorem domestic_no_dual_criminality (law : NationalLaw) (o : Origin) (h : o.place = .domestic) :
    foreignOriginOk law o = true := by
  simp [foreignOriginOk, h]

/-- Art. 3(4): for terrorism as defined in Union law, double criminality may never be required. -/
theorem terrorism_abroad (law : NationalLaw) (o : Origin)
    (hc : o.offence.category = some .terrorism) (hu : o.asDefinedInUnionLaw = true) :
    foreignOriginOk law o = true := by
  unfold foreignOriginOk
  cases o.place <;> simp [dualCriminalityBarred, hc, hu, Category.coreListed]

/-! ## Money laundering offences (Art. 3) -/

/-- Art. 3(1)(a): purpose of a conversion or transfer. -/
inductive Purpose where
  /-- Concealing or disguising the illicit origin of the property. -/
  | concealOrigin
  /-- Assisting a person involved to evade the legal consequences. -/
  | assistEvasion
  /-- Another purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(1): the three kinds of conduct. -/
inductive Conduct where
  /-- Art. 3(1)(a): conversion or transfer, with its purpose. -/
  | conversionOrTransfer (purpose : Purpose)
  /-- Art. 3(1)(b): concealment or disguise of nature, source, location, disposition, movement,
      rights or ownership. -/
  | concealmentOrDisguise
  /-- Art. 3(1)(c): acquisition, possession or use. -/
  | acquisitionPossessionUse
  deriving DecidableEq, Repr

/-- Art. 3(1)(a): a conversion or transfer for another purpose is not money laundering. -/
def Conduct.elements : Conduct → Bool
  | .conversionOrTransfer .other => false
  | _ => true

/-- Art. 3(5): self-laundering covers points (a) and (b) of Art. 3(1), not point (c). -/
def Conduct.selfLaunderingCovered : Conduct → Bool
  | .acquisitionPossessionUse => false
  | _ => true

/-- Art. 3(1) and (2): the offender's state of mind about the criminal origin. -/
inductive Knowledge where
  /-- Art. 3(1): knowing. -/
  | knew
  /-- Art. 3(2): suspected. -/
  | suspected
  /-- Art. 3(2): ought to have known. -/
  | oughtToHaveKnown
  /-- None of these. -/
  | unaware
  deriving DecidableEq, Repr

/-- Art. 3: the facts of a laundering case. -/
structure Laundering where
  /-- Art. 3(1): the conduct. -/
  conduct : Conduct
  /-- Art. 3(1): committed intentionally. -/
  intentional : Bool
  /-- Art. 3(1)(a) and (b): knowledge at the time of the conduct. -/
  knowledge : Knowledge
  /-- Art. 3(1)(c): knowledge at the time of receipt. -/
  knowledgeAtReceipt : Knowledge
  /-- Art. 3(5): the offender committed, or was involved in, the criminal activity. -/
  selfLaundering : Bool
  /-- Arts. 1(2), 2(1), 3(3): origin of the property. -/
  origin : Origin
  deriving DecidableEq, Repr

/-- Art. 3(1)(c): for acquisition, possession or use, knowledge at receipt counts. -/
def relevantKnowledge (l : Laundering) : Knowledge :=
  match l.conduct with
  | .acquisitionPossessionUse => l.knowledgeAtReceipt
  | _ => l.knowledge

/-- Art. 3: the provision under which the conduct is an offence. -/
inductive Basis where
  /-- Art. 3(1): required. -/
  | art3_1
  /-- Art. 3(5): required (self-laundering). -/
  | art3_5
  /-- Art. 3(2): optional extension chosen by the Member State. -/
  | art3_2
  deriving DecidableEq, Repr

/-- Arts. 4, 5(2), 6, 7 and 11: the offences of Art. 3(1) and (5). -/
def Basis.core : Basis → Bool
  | .art3_2 => false
  | _ => true

/-- Art. 3(1), (2) and (5): the basis on which the conduct is punishable, if any. -/
def basis (law : NationalLaw) (d : Date) (l : Laundering) : Option Basis :=
  if l.intentional && l.conduct.elements && originQualifies law d l.origin then
    match relevantKnowledge l with
    | .knew =>
      if l.selfLaundering then
        (if l.conduct.selfLaunderingCovered then some .art3_5 else none)
      else some .art3_1
    | .suspected | .oughtToHaveKnown =>
      if law.extendsToSuspicion && !l.selfLaundering then some .art3_2 else none
    | .unaware => none
  else none

/-- Art. 3(1) and (5): the Directive requires the conduct to be punishable. -/
def required (law : NationalLaw) (d : Date) (l : Laundering) : Bool :=
  match basis law d l with
  | some b => b.core
  | none => false

/-- Helper for Art. 3(3)(a) and (b): the same origin with another conviction and identification
    status. -/
def Origin.withEvidence (o : Origin) (c i : Bool) : Origin :=
  { o with predicateConviction := c, perpetratorIdentified := i }

/-- Art. 3(3)(a) and (b): neither a conviction for the criminal activity nor the identity of
    its perpetrator affects the offence. -/
theorem conviction_not_prerequisite (law : NationalLaw) (d : Date) (l : Laundering)
    (c i : Bool) :
    basis law d { l with origin := l.origin.withEvidence c i } = basis law d l := rfl

/-- Art. 1(2): property derived from offences against the Union's financial interests is
    outside this Directive. -/
theorem pif_excluded (law : NationalLaw) (d : Date) (l : Laundering)
    (h : l.origin.affectsUnionFinancialInterests = true) : basis law d l = none := by
  simp [basis, originQualifies, h]

/-- Art. 3(1): without intention there is no offence under this Directive. -/
theorem unintentional_none (law : NationalLaw) (d : Date) (l : Laundering)
    (h : l.intentional = false) : basis law d l = none := by
  simp [basis, h]

/-- Art. 3(5): self-laundering by acquisition, possession or use is not required. -/
theorem selfLaundering_possession_not_required (law : NationalLaw) (d : Date) (l : Laundering)
    (h1 : l.selfLaundering = true) (h2 : l.conduct = .acquisitionPossessionUse) :
    required law d l = false := by
  unfold required basis relevantKnowledge
  cases hk : l.knowledgeAtReceipt <;>
    simp [h1, h2, Conduct.selfLaunderingCovered]

/-- Art. 3(2): the optional extension never makes the conduct required. -/
theorem art3_2_not_required (law : NationalLaw) (d : Date) (l : Laundering)
    (h : basis law d l = some .art3_2) : required law d l = false := by
  simp [required, h, Basis.core]

/-- Art. 3(2): without the national extension, suspicion is not enough. -/
theorem suspicion_needs_extension (law : NationalLaw) (d : Date) (l : Laundering)
    (hl : law.extendsToSuspicion = false) (hk : relevantKnowledge l = .suspected) :
    basis law d l = none := by
  simp [basis, hl, hk]

/-! ## Aiding, abetting, inciting and attempting; scope of each article (Arts. 4 to 11) -/

/-- Art. 4: the mode of participation. -/
inductive Mode where
  /-- Commission of the offence. -/
  | perpetration
  /-- Art. 4: aiding and abetting. -/
  | aidingAbetting
  /-- Art. 4: inciting. -/
  | inciting
  /-- Art. 4: attempting. -/
  | attempt
  deriving DecidableEq, Repr

/-- Arts. 3 and 4: an offence (basis and mode). -/
structure Offence where
  /-- Art. 3: the basis. -/
  basis : Basis
  /-- Art. 4: the mode. -/
  mode : Mode
  deriving DecidableEq, Repr

/-- Art. 4: ancillary modes are required only for Art. 3(1) and (5); with perpetration, the
    offences of Arts. 3 and 4. -/
def Offence.inArts3And4 (o : Offence) : Bool :=
  o.mode == .perpetration || o.basis.core

/-- Art. 5(2): the four-year floor covers Art. 3(1) and (5) committed as perpetrator only. -/
def art5_2Applies (o : Offence) : Bool := o.mode == .perpetration && o.basis.core

/-- Arts. 6, 7 and 11: Art. 3(1), (5) and Art. 4. -/
def art6_7_11Applies (o : Offence) : Bool := o.basis.core

/-- Arts. 5(1), 5(3) and 10: "Articles 3 and 4". -/
def art5_1_10Applies (o : Offence) : Bool := o.inArts3And4

/-- Art. 4: no ancillary liability is required for the optional Art. 3(2) offence. -/
theorem art4_not_for_art3_2 (m : Mode) (h : m ≠ .perpetration) :
    Offence.inArts3And4 ⟨.art3_2, m⟩ = false := by
  cases m <;> simp_all [Offence.inArts3And4, Basis.core]

/-- Art. 5(2) does not cover attempts or other Art. 4 conduct, while Art. 6 does. -/
theorem attempt_scope :
    art5_2Applies ⟨.art3_1, .attempt⟩ = false ∧ art6_7_11Applies ⟨.art3_1, .attempt⟩ = true := by
  decide

/-- The scope of Art. 5(2) is within that of Arts. 6, 7 and 11, itself within Arts. 5(1) and 10. -/
theorem scopes_nested (o : Offence) :
    (art5_2Applies o = true → art6_7_11Applies o = true) ∧
      (art6_7_11Applies o = true → art5_1_10Applies o = true) := by
  cases o with
  | mk b m => cases b <;> cases m <;> decide

/-- The optional Art. 3(2) offence is in Art. 10 but outside Arts. 5(2), 6, 7 and 11. -/
theorem art3_2_scope :
    art5_1_10Applies ⟨.art3_2, .perpetration⟩ = true ∧
      art5_2Applies ⟨.art3_2, .perpetration⟩ = false ∧
      art6_7_11Applies ⟨.art3_2, .perpetration⟩ = false := by
  decide

/-! ## Penalties for natural persons (Art. 5) -/

/-- Art. 5(2): the maximum term of imprisonment is at least four years (48 months). -/
def minimumMaximumTermMonths : Nat := 48

/-- Art. 5(2): the national maximum term (months) complies for this offence. -/
def art5_2Compliant (o : Offence) (nationalMaxMonths : Nat) : Bool :=
  !art5_2Applies o || decide (minimumMaximumTermMonths ≤ nationalMaxMonths)

/-- Art. 5(2): a higher national maximum never breaks compliance. -/
theorem art5_2_mono (o : Offence) {a b : Nat} (hab : a ≤ b) (h : art5_2Compliant o a = true) :
    art5_2Compliant o b = true := by
  unfold art5_2Compliant minimumMaximumTermMonths at *
  cases happ : art5_2Applies o <;> simp_all <;> omega

/-- Art. 5(2): 47 months fails for Art. 3(1); 48 months complies; an attempt is not bound. -/
theorem art5_2_boundary :
    art5_2Compliant ⟨.art3_1, .perpetration⟩ 47 = false ∧
      art5_2Compliant ⟨.art3_5, .perpetration⟩ 48 = true ∧
      art5_2Compliant ⟨.art3_1, .attempt⟩ 12 = true := by
  decide

/-- Arts. 5(1) and 5(3): penalties effective, proportionate and dissuasive, with additional
    sanctions or measures where necessary (qualitative inputs). -/
def art5Compliant (o : Offence) (nationalMaxMonths : Nat)
    (effectiveProportionateDissuasive additionalWhereNecessary : Bool) : Bool :=
  art5_2Compliant o nationalMaxMonths &&
    (!art5_1_10Applies o || (effectiveProportionateDissuasive && additionalWhereNecessary))

/-! ## Aggravating circumstances (Art. 6) -/

/-- Art. 6: aggravating circumstances. -/
inductive Aggravation where
  /-- Art. 6(1)(a): within a criminal organisation (Framework Decision 2008/841/JHA). -/
  | criminalOrganisation
  /-- Art. 6(1)(b): obliged entity acting in the exercise of professional activities. -/
  | obligedEntity
  /-- Art. 6(2)(a): property of considerable value (optional). -/
  | considerableValue
  /-- Art. 6(2)(b): property derived from Art. 2(1)(a) to (e) or (h) (optional). -/
  | listedPredicate
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): which circumstances are mandatory. -/
def Aggravation.mandatory : Aggravation → Bool
  | .criminalOrganisation | .obligedEntity => true
  | _ => false

/-- Art. 6: facts relevant to aggravation. -/
structure AggravationFacts where
  /-- Art. 6(1)(a): committed within a criminal organisation. -/
  withinCriminalOrganisation : Bool
  /-- Art. 6(1)(b): the offender's activity under Art. 2 of Directive 2015/849, if any. -/
  activity : Option EuLaw.Finance.AMLD.Activity
  /-- Art. 6(1)(b): committed in the exercise of professional activities. -/
  inExerciseOfProfession : Bool
  /-- Art. 6(2)(a): value of the laundered property, in cents. -/
  valueCents : Nat
  /-- Art. 6(2)(b): category of the criminal activity. -/
  predicateCategory : Option Category

/-- Art. 6(1)(b): an obliged entity (AMLD Art. 2) acting professionally. -/
def obligedProfessional (d : Date) (f : AggravationFacts) : Bool :=
  match f.activity with
  | some a => EuLaw.Finance.AMLD.isObliged d a && f.inExerciseOfProfession
  | none => false

/-- Art. 6(2)(b): the property derives from Art. 2(1)(a) to (e) or (h). -/
def coreListedPredicate (f : AggravationFacts) : Bool :=
  match f.predicateCategory with
  | some c => c.coreListed
  | none => false

/-- Art. 6: the circumstance is to be regarded as aggravating. -/
def aggravates (law : NationalLaw) (d : Date) (o : Offence) (f : AggravationFacts) :
    Aggravation → Bool
  | .criminalOrganisation => art6_7_11Applies o && f.withinCriminalOrganisation
  | .obligedEntity => art6_7_11Applies o && obligedProfessional d f
  | .considerableValue =>
    art6_7_11Applies o && law.considerableValueAggravates &&
      decide (law.considerableValueCents ≤ f.valueCents)
  | .listedPredicate =>
    art6_7_11Applies o && law.listedPredicateAggravates && coreListedPredicate f

/-- Art. 6(1): mandatory circumstances do not depend on the Member State's choices. -/
theorem mandatory_independent (law law' : NationalLaw) (d : Date) (o : Offence)
    (f : AggravationFacts) (a : Aggravation) (h : a.mandatory = true) :
    aggravates law d o f a = aggravates law' d o f a := by
  cases a <;> simp [Aggravation.mandatory] at h <;> rfl

/-- Art. 6(2): without the Member State's choice, the optional circumstances never apply. -/
theorem optional_needs_choice (law : NationalLaw) (d : Date) (o : Offence) (f : AggravationFacts)
    (h1 : law.considerableValueAggravates = false) (h2 : law.listedPredicateAggravates = false) :
    aggravates law d o f .considerableValue = false ∧
      aggravates law d o f .listedPredicate = false := by
  simp [aggravates, h1, h2]

/-- Art. 6(2)(a): considerable value is monotone in the value laundered. -/
theorem considerableValue_mono (law : NationalLaw) (d : Date) (o : Offence)
    (f : AggravationFacts) (v : Nat) (hv : f.valueCents ≤ v)
    (h : aggravates law d o f .considerableValue = true) :
    aggravates law d o { f with valueCents := v } .considerableValue = true := by
  simp only [aggravates, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, by omega⟩

/-- Art. 6(1)(b): a lawyer not taking part in a listed transaction is not an obliged entity, so
    the mandatory circumstance does not apply. -/
theorem lawyer_outside_transaction (law : NationalLaw) (d : Date) :
    aggravates law d ⟨.art3_1, .perpetration⟩
      ⟨false, some (.legalProfessional false), true, 0, none⟩ .obligedEntity = false := by
  simp [aggravates, obligedProfessional, EuLaw.Finance.AMLD.isObliged]

/-! ## Legal persons (Arts. 7 and 8) -/

/-- Art. 7: facts for the liability of a legal person. -/
structure LegalPersonFacts where
  /-- Art. 2(3): the entity. -/
  entity : Entity
  /-- Art. 7: the offence. -/
  offence : Offence
  /-- Art. 7: committed for the benefit of the legal person. -/
  forBenefit : Bool
  /-- Art. 7(1): the perpetrator's leading position, if any. -/
  leadingPosition : Option LeadingBasis
  /-- Art. 7(2): made possible by lack of supervision or control by a person in a leading
      position, committed by a person under its authority. -/
  lackOfSupervision : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1) and (2): the legal person can be held liable. -/
def legalPersonLiable (f : LegalPersonFacts) : Bool :=
  f.entity.isLegalPerson && art6_7_11Applies f.offence && f.forBenefit &&
    (f.leadingPosition.isSome || f.lackOfSupervision)

/-- Art. 2(3): a State body exercising State authority is never liable. -/
theorem state_not_liable (f : LegalPersonFacts) (h : f.entity = .stateOrPublicAuthority) :
    legalPersonLiable f = false := by
  simp [legalPersonLiable, h, Entity.isLegalPerson]

/-- Art. 7: no liability of a legal person is required for the optional Art. 3(2) offence. -/
theorem legal_person_not_for_art3_2 (f : LegalPersonFacts) (h : f.offence.basis = .art3_2) :
    legalPersonLiable f = false := by
  simp [legalPersonLiable, art6_7_11Applies, h, Basis.core]

/-- Art. 7(3): liability of the legal person does not preclude proceedings against natural
    persons. -/
def naturalPersonsProsecutable (_legalPersonLiable : Bool) : Bool := true

/-- Art. 8: sanctions for legal persons. -/
inductive Sanction where
  /-- Art. 8: criminal or non-criminal fines (mandatory). -/
  | fine
  /-- Art. 8(a): exclusion from entitlement to public benefits or aid. -/
  | exclusionFromBenefits
  /-- Art. 8(b): temporary or permanent exclusion from access to public funding, tender
      procedures, grants and concessions included. -/
  | exclusionFromPublicFunding
  /-- Art. 8(c): temporary or permanent disqualification from commercial activities. -/
  | disqualification
  /-- Art. 8(d): placing under judicial supervision. -/
  | judicialSupervision
  /-- Art. 8(e): judicial winding-up order. -/
  | windingUp
  /-- Art. 8(f): temporary or permanent closure of establishments used for the offence. -/
  | closure
  deriving DecidableEq, Repr

/-- Art. 8: only fines are mandatory. -/
def Sanction.mandatory : Sanction → Bool
  | .fine => true
  | _ => false

/-- Art. 8: the sanctions available are effective, proportionate and dissuasive (input) and
    include fines. -/
def art8Compliant (available : List Sanction) (effectiveProportionateDissuasive : Bool) : Bool :=
  effectiveProportionateDissuasive && available.contains .fine

/-- Art. 8: every optional sanction without a fine does not comply. -/
theorem no_fine_not_compliant (b : Bool) :
    art8Compliant [.exclusionFromBenefits, .exclusionFromPublicFunding, .disqualification,
      .judicialSupervision, .windingUp, .closure] b = false := by
  cases b <;> decide

/-! ## Confiscation (Art. 9) -/

/-- Art. 9 with `Confiscation.regime`: confiscation instrument for a Member State bound by this
    Directive on a date (assumption on the replacement of Directive 2014/42/EU). -/
def confiscationRegime (d : Date) : EuLaw.CriminalProcedure.Confiscation.Regime :=
  EuLaw.CriminalProcedure.Confiscation.regime .otherMemberState d

/-- Art. 9 with Art. 36(2) of Directive 2024/1260: for a Member State bound by that Directive,
    the reference to Directive 2014/42/EU is read as a reference to Directive 2024/1260. -/
def art9Reference (boundBy2024_1260 : Bool) : String :=
  if boundBy2024_1260 then "Directive (EU) 2024/1260" else "Directive 2014/42/EU"

/-- Art. 9: proceeds and instrumentalities (used or intended to be used) are targeted. -/
def art9Targets (isProceeds isInstrumentality : Bool) : Bool := isProceeds || isInstrumentality

/-- Art. 9: Directive 2014/42/EU on the transposition date of this Directive, Directive 2024/1260
    on 11 December 2026. -/
theorem confiscation_regimes :
    confiscationRegime transpositionDeadline = .dir2014_42 ∧
      confiscationRegime ⟨2026, 12, 11⟩ = .dir2024_1260 := by
  decide

/-- Art. 9 with Directive 2014/42/EU, Art. 3(d): money laundering offences are in its scope. -/
theorem money_laundering_in_confiscation_scope :
    EuLaw.CriminalProcedure.Confiscation.Instrument.moneyLaundering.inScope = true := rfl

/-! ## Jurisdiction (Art. 10) -/

/-- Art. 10: connecting factors. -/
structure JurisdictionFacts where
  /-- Art. 10(1)(a): committed in whole or in part on the territory. -/
  onTerritory : Bool
  /-- Art. 10(1)(b): the offender is a national. -/
  offenderNational : Bool
  /-- Art. 10(2)(a): the offender is a habitual resident. -/
  offenderHabitualResident : Bool
  /-- Art. 10(2)(b): for the benefit of a legal person established on the territory. -/
  benefitOfLocalLegalPerson : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1): the Member State must establish jurisdiction. -/
def mustHaveJurisdiction (o : Offence) (j : JurisdictionFacts) : Bool :=
  art5_1_10Applies o && (j.onTerritory || j.offenderNational)

/-- Art. 10(2): the Member State may extend jurisdiction, informing the Commission. -/
def mayExtendInformingCommission (o : Offence) (j : JurisdictionFacts) : Bool :=
  art5_1_10Applies o && !(j.onTerritory || j.offenderNational) &&
    (j.offenderHabitualResident || j.benefitOfLocalLegalPerson)

/-- Art. 10(1) and (2): the two grounds are exclusive. -/
theorem jurisdiction_exclusive (o : Offence) (j : JurisdictionFacts) :
    !(mustHaveJurisdiction o j && mayExtendInformingCommission o j) = true := by
  cases h1 : j.onTerritory <;> cases h2 : j.offenderNational <;>
    simp [mustHaveJurisdiction, mayExtendInformingCommission, h1, h2]

/-- Art. 10(3): factors for deciding which Member State prosecutes. -/
inductive CoordinationFactor where
  /-- Art. 10(3)(a): territory on which the offence was committed. -/
  | territory
  /-- Art. 10(3)(b): nationality or residency of the offender. -/
  | nationalityOrResidency
  /-- Art. 10(3)(c): country of origin of the victims. -/
  | victimOrigin
  /-- Art. 10(3)(d): territory on which the offender was found. -/
  | whereFound
  deriving DecidableEq, Repr

/-- Art. 10(3): the four factors. -/
def coordinationFactors : List CoordinationFactor :=
  [.territory, .nationalityOrResidency, .victimOrigin, .whereFound]

/-- Art. 10(3): cooperation is required when more than one Member State can validly prosecute
    on the same facts; referral to Eurojust where appropriate (input). -/
def mustCooperate (competentStates : Nat) : Bool := decide (2 ≤ competentStates)

/-! ## Investigative tools (Art. 11) -/

/-- Art. 11: effective investigative tools are available for Art. 3(1), (5) and Art. 4. -/
def art11Compliant (o : Offence) (effectiveToolsAvailable : Bool) : Bool :=
  !art6_7_11Applies o || effectiveToolsAvailable

/-! ## Worked witness -/

/-- Helper for Art. 3: a Member State with a maximum system and no options exercised. -/
def baseLaw : NationalLaw := ⟨.maximum, false, false, false, 0, false⟩

/-- Helper for Art. 3: domestic tax fraud, no conviction, perpetrator unknown. -/
def taxOrigin : Origin := ⟨⟨some .taxCrime, 36, 0⟩, .domestic, true, false, false, false, false⟩

/-- Helper for Art. 3(1)(a): a third party transfers the proceeds to hide their origin. -/
def transferCase : Laundering :=
  ⟨.conversionOrTransfer .concealOrigin, true, .knew, .knew, false, taxOrigin⟩

/-- Art. 3(1)(a): non-vacuity: the transfer is required to be punishable under Art. 3(1). -/
theorem transferCase_required :
    basis baseLaw ⟨2026, 12, 11⟩ transferCase = some .art3_1 ∧
      required baseLaw ⟨2026, 12, 11⟩ transferCase = true := by
  decide

/-- Art. 3(5) and C-790/19, paragraph 63: the same transfer by the tax evader is self-laundering
    under Art. 3(5); keeping the money (point (c)) is not required. -/
theorem selfLaundering_witness :
    basis baseLaw ⟨2026, 12, 11⟩ { transferCase with selfLaundering := true } = some .art3_5 ∧
      required baseLaw ⟨2026, 12, 11⟩
        { transferCase with selfLaundering := true, conduct := .acquisitionPossessionUse } =
        false := by
  decide

end EuLaw.CriminalProcedure.MoneyLaunderingCrime
