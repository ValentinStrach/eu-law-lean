import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.CriminalProcedure.VictimsRights

/-!
# Directive (EU) 2024/1385: combating violence against women and domestic violence

Source: Directive (EU) 2024/1385 of the European Parliament and of the Council of 14 May 2024 on
combating violence against women and domestic violence, OJ L, 2024/1385, 24.5.2024, ELI
<http://data.europa.eu/eli/dir/2024/1385/oj>, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32024L1385>). Version used: the original text
`32024L1385`. CELLAR records no amending act and no corrigendum, so the original text is the text
in force on 11 December 2026. Pending proposals were not checked against their text; none is
modelled. CELLAR links no judgment of the Court of Justice to the Directive; none is cited.

Ireland takes part (recital 93, Protocol No 21); Denmark is not bound (recital 94, Protocol
No 22). The `State` type of `PresumptionOfInnocence` is reused. The Directive builds on Directive
2012/29/EU (Arts. 14, 16, 25 and 46), so the protection-needs presumption and the victim-support
time span of `VictimsRights` are reused.

On 11 December 2026 the Directive is in force (since 13 June 2024) but its transposition period
runs until 14 June 2027 (Art. 49(1)).

## Checked figures and rules

* Art. 1(2): Chapters 3 to 7 apply to all victims, regardless of their gender.
* Art. 2: violence against women (a), domestic violence (b), victim including children who have
  witnessed domestic violence (c), child is below 18 (f), dependant (g).
* Art. 3: female genital mutilation, (a) excising, infibulating or other mutilation of the labia
  or clitoris, (b) coercing or procuring a woman or girl to undergo it.
* Art. 4: forced marriage, (a) forcing an adult or child into marriage, (b) luring to another
  country with that purpose.
* Art. 5(1): (a) making intimate or sexually explicit material public by ICT without consent,
  (b) producing or manipulating material and making it public ("deepfakes"), both where likely to
  cause serious harm, (c) threatening (a) or (b) to coerce. Art. 5(2): freedom of expression and
  of the arts and sciences are not affected.
* Art. 6: cyber stalking, repeated or continuous ICT surveillance without consent or legal
  authorisation, likely to cause serious harm.
* Art. 7: cyber harassment, (a) repeated threats, at least threats to commit criminal offences,
  likely to cause serious fear, (b) joint publicly accessible threatening or insulting conduct,
  (c) unsolicited genital images ("cyber flashing"), (d) publication of personal data to incite
  harm ("doxing"); (b) to (d) require likely serious psychological harm or the incitement aim.
* Art. 8(1): cyber incitement to violence or hatred against a gender-defined group; Art. 8(2):
  the option to punish only conduct likely to disturb public order or threatening, abusive or
  insulting.
* Art. 9: incitement (Arts. 3 to 6 and 7(b)), aiding and abetting (Arts. 3(a) and 4 to 8),
  attempt (Arts. 3 and 4).
* Art. 10: maximum term of imprisonment of at least five years (Art. 3), three years (Art. 4),
  one year (Arts. 5, 6, 7(a), (b), (d) and 8); Art. 7(c) only has the general requirement of
  effective, proportionate and dissuasive penalties (10(1)).
* Art. 11: sixteen aggravating circumstances, points (a) to (p), to the extent that they are not
  constituent elements.
* Art. 12: territory and nationality (12(1)); optional extension with information to the
  Commission (12(2)); ICT accessed from the territory for Arts. 5 to 9 (12(3)); no double
  criminality for Arts. 3 and 4 in nationality cases (12(4)); no report or denunciation condition
  in nationality cases (12(5)).
* Art. 13: a sufficient limitation period commensurate with gravity (13(1)); for Art. 3 offences
  against a child, it starts at the earliest when the victim turns 18 (13(2)). The Directive sets
  no number of years.
* Art. 14: online reporting at least for Arts. 5 to 8, with submission of evidence (14(1));
  reporting by healthcare professionals on imminent risk of serious physical harm (14(4)); by
  professionals bound by confidentiality where a child has suffered serious physical harm, except
  legal professional privilege and, where national law so provides, clergy-penitent privilege
  (14(5)); a child's report not conditional on the consent of an involved parent (14(6)).
* Art. 15(5): rape is prosecuted without a complaint, and proceedings are not discontinued solely
  because the complaint is withdrawn.
* Art. 16: individual assessment at least for victims of sexual and domestic violence, risk
  factors (a) to (h) (16(3)); dependants presumed to have specific protection needs (16(8)).
* Art. 18(5): support services keep personal data no longer than five years after the last
  contact.
* Art. 19: emergency barring orders in immediate danger, with immediate effect, not dependent on a
  report or an individual assessment (19(1)); protection orders (19(2)); the request of an adult
  victim may be required (19(3)).
* Art. 20: evidence of past sexual conduct only where relevant and necessary.
* Art. 23: removal orders for the material of Arts. 5(1)(a) and (b), 7 and 8, addressed to hosting
  service providers (23(2), first subparagraph), to other intermediaries only where removal is not
  feasible (23(2), second subparagraph); discharged when the proceedings end without a finding of
  an offence (23(3)).
* Art. 25(1) and (8): specialist support irrespective of a complaint, before, during and for an
  appropriate time after proceedings; Art. 26(3): rape crisis services free of charge and every
  day of the week; Art. 29(1): state-wide helplines free of charge, 24 hours a day, seven days a
  week, 116 016 only encouraged (29(5)); Art. 30(3): shelters regardless of nationality or
  residence status.
* Art. 39(1): national action plans by 14 June 2029. Art. 44(2): minimum statistics (a) to (d);
  Art. 44(4): yearly transmission to EIGE.
* Art. 45: Member State information and Commission workplace assessment by 14 June 2032.
* Arts. 47 and 48: reference date 13 June 2024, the day of entry into force.
* Art. 49(1): transposition by 14 June 2027. Art. 50: entry into force on the twentieth day after
  publication on 24 May 2024, that is 13 June 2024.

## Assumptions

* Art. 10(2) to (4): the minimum maximum terms apply to the offences of Arts. 3 to 8 committed as
  principal; Art. 9 participation and attempt are subject only to Art. 10(1).
* Art. 11: national law must allow each listed circumstance that is not a constituent element to
  be regarded as aggravating; "one or more" is read as the circumstances present in a case. The
  constituent elements recorded here are the joint action of Art. 7(b) and the force or coercion
  of Arts. 4(a) and 5(1)(c); others are an input (national definitions).
* Art. 12(3): "Articles 5 to 9" includes participation in, and attempts of, any offence under
  Art. 9, also of Arts. 3 and 4.
* Art. 13(2): "the victim is a child" is read at the time of the offence; the 18th birthday is the
  same calendar day 18 years later (29 February gives 28 February).
* Art. 14(6): the Directive is silent on parental consent where the holder of parental
  responsibility is not involved; the model allows national law to require it.
* Art. 15(5): for offences other than rape the Directive leaves complaint requirements to national
  law.
* Art. 18(5): "five years" is computed as sixty calendar months.
* Art. 2(g): the exclusion of the offender qualifies the household limb only.
* Art. 30(3): "under the age of 18" qualifies dependants only.
* Qualitative duties (effective penalties, adequate expertise, sufficient resources, prevention
  and training) are Boolean inputs or not modelled.

Not modelled: Arts. 17, 21, 22, 24, 27, 28, 31 to 38, 40 to 43 and 46 (support needs
assessment, guidelines, national bodies, compensation, FGM support, child support and safety,
prevention, training, intervention programmes, coordination and cooperation, relationship with
other acts) beyond their citation here.
-/

namespace EuLaw.CriminalProcedure.ViolenceAgainstWomen

open EuLaw.Time
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)
open EuLaw.CriminalProcedure.RightToInformation (Phase)

/-! ## Dates and addressees (Arts. 39, 45, 47 to 51) -/

/-- Art. 50: publication in the Official Journal, OJ L, 2024/1385, 24.5.2024. -/
def publication : Date := ⟨2024, 5, 24⟩

/-- Art. 50: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce publication none

/-- Arts. 47 and 48: the reference date for existing press regimes and for non-regression. -/
def referenceDate : Date := ⟨2024, 6, 13⟩

/-- Art. 49(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2027, 6, 14⟩

/-- Art. 39(1): deadline for the national action plans. -/
def actionPlanDeadline : Date := ⟨2029, 6, 14⟩

/-- Art. 45(1) and (3): Member State information for the evaluation, and the Commission's
    assessment of workplace harassment measures. -/
def evaluationInformationDeadline : Date := ⟨2032, 6, 14⟩

/-- Art. 49(1): the national measures must be in force on date `d`. -/
def obligationsApply (d : Date) : Bool := decide (transpositionDeadline ≤ d)

/-- Art. 51 and recitals 93 and 94: Ireland is bound (Protocol No 21 opt-in), Denmark is not
    (Protocol No 22). -/
def bound : State → Bool
  | .denmark => false
  | .ireland => true
  | .otherMemberState => true

/-- Art. 50: entry into force on 13 June 2024. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 6, 13⟩ := by decide

/-- Arts. 47, 48 and 50: the reference date of Arts. 47 and 48 is the day of entry into force. -/
theorem referenceDate_is_entryIntoForce : referenceDate = entryIntoForce := by decide

/-- Arts. 39, 45, 49 and 50: the dates are in order. -/
theorem dates_in_order :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < actionPlanDeadline ∧
      actionPlanDeadline < evaluationInformationDeadline := by decide

/-- Art. 49(1): on 11 December 2026 the transposition period is still running. -/
theorem not_yet_due_on_11_december_2026 : obligationsApply ⟨2026, 12, 11⟩ = false := by decide

/-! ## Definitions (Arts. 1 and 2) -/

/-- Art. 2(c): a victim is a person, of any gender, harmed directly by violence against women or
    domestic violence, including a child harmed by witnessing domestic violence. -/
def isVictim (harmedDirectly childWitnessOfDomesticViolence : Bool) : Bool :=
  harmedDirectly || childWitnessOfDomesticViolence

/-- Art. 1(2): Chapters 3 to 7 apply to every victim of an offence of violence against women or
    domestic violence, regardless of gender (the gender argument is ignored). -/
def chapters3to7Apply (_victimIsWoman : Bool) (victimOfCoveredOffence : Bool) : Bool :=
  victimOfCoveredOffence

/-- Art. 2(g): a dependant is a child of the victim, or a person other than the offender or
    suspect who lives in the victim's household and is cared for by the victim. -/
def isDependant (childOfVictim sameHousehold caredForByVictim isOffender : Bool) : Bool :=
  childOfVictim || (!isOffender && sameHousehold && caredForByVictim)

/-- Art. 2(f): a child is a person below 18 (same rule as `VictimsRights.isChild`). -/
def isChild (age : Nat) : Bool := VictimsRights.isChild age

/-- Art. 1(2): the victim's gender does not matter. -/
theorem gender_neutral (b : Bool) : chapters3to7Apply true b = chapters3to7Apply false b := rfl

/-- Art. 2(g): the offender living in the household is not a dependant. -/
theorem offender_not_dependant : isDependant false true true true = false := rfl

/-! ## Offences (Arts. 3 to 9) -/

/-- Arts. 3 to 8: the offences the Member States must criminalise. -/
inductive Offence where
  /-- Art. 3(a): excising, infibulating or other mutilation of the labia or clitoris. -/
  | fgm
  /-- Art. 3(b): coercing or procuring a woman or girl to undergo an act of Art. 3(a). -/
  | fgmCoercing
  /-- Art. 4(a): forcing an adult or a child to enter into a marriage. -/
  | forcedMarriage
  /-- Art. 4(b): luring to another country to force a marriage. -/
  | luringForMarriage
  /-- Art. 5(1)(a): making intimate or sexually explicit material public without consent. -/
  | sharingIntimate
  /-- Art. 5(1)(b): producing or manipulating material and making it public ("deepfake"). -/
  | deepfake
  /-- Art. 5(1)(c): threatening conduct under Art. 5(1)(a) or (b) to coerce a person. -/
  | threatToShare
  /-- Art. 6: cyber stalking. -/
  | cyberStalking
  /-- Art. 7(a): repeated or continuous threatening conduct by ICT. -/
  | cyberThreats
  /-- Art. 7(b): joint publicly accessible threatening or insulting conduct by ICT. -/
  | cyberMobbing
  /-- Art. 7(c): unsolicited sending of genital images by ICT. -/
  | cyberFlashing
  /-- Art. 7(d): making personal data public to incite harm ("doxing"). -/
  | doxing
  /-- Art. 8(1): cyber incitement to violence or hatred on grounds of gender. -/
  | cyberIncitement
  deriving DecidableEq, Repr

/-- Arts. 3 to 8: the article defining each offence. -/
def Offence.article : Offence → Nat
  | .fgm | .fgmCoercing => 3
  | .forcedMarriage | .luringForMarriage => 4
  | .sharingIntimate | .deepfake | .threatToShare => 5
  | .cyberStalking => 6
  | .cyberThreats | .cyberMobbing | .cyberFlashing | .doxing => 7
  | .cyberIncitement => 8

/-- Arts. 14(1), 15(1), 25(1)(d) and 34(8): the cybercrimes of Arts. 5 to 8. -/
def Offence.isCyber (o : Offence) : Bool := decide (5 ≤ o.article)

/-- Arts. 3 to 8: the facts of a case, as Boolean findings. Every field defaults to `false`. -/
structure Facts where
  /-- Arts. 3 to 8: the conduct is intentional. -/
  intentional : Bool := false
  /-- Art. 3(a): excision, infibulation or other mutilation of the labia or clitoris. -/
  genitalMutilation : Bool := false
  /-- Art. 3(b): coercing or procuring the victim to undergo such an act. -/
  coercedOrProcured : Bool := false
  /-- Art. 3(b): the victim is a woman or a girl. -/
  victimFemale : Bool := false
  /-- Art. 4(a): forcing the victim to enter into a marriage. -/
  forcedIntoMarriage : Bool := false
  /-- Art. 4(b): luring to a country other than the one of residence. -/
  luredToOtherCountry : Bool := false
  /-- Art. 4(b): with the purpose of forcing a marriage. -/
  purposeForcedMarriage : Bool := false
  /-- Arts. 5 to 8: by means of information and communication technologies. -/
  viaICT : Bool := false
  /-- Arts. 5(1)(a) and (b), 7(d): making the material accessible to the public. -/
  madePublic : Bool := false
  /-- Art. 5(1)(a): material depicting sexually explicit activities or intimate parts. -/
  intimateMaterial : Bool := false
  /-- Art. 5(1)(b): material produced, manipulated or altered. -/
  manipulated : Bool := false
  /-- Art. 5(1)(b): making it appear that the person engages in sexually explicit activities. -/
  appearsSexuallyExplicit : Bool := false
  /-- Arts. 5(1)(a), (b), 6 and 7(d): the person's consent. -/
  consent : Bool := false
  /-- Arts. 5(1)(a), (b) and 6: likely to cause serious harm. -/
  likelySeriousHarm : Bool := false
  /-- Art. 5(1)(c): threatening to engage in conduct of Art. 5(1)(a) or (b). -/
  threatenedToShare : Bool := false
  /-- Art. 5(1)(c): in order to coerce a person to do, acquiesce to or refrain from an act. -/
  toCoerce : Bool := false
  /-- Arts. 6 and 7(a): repeatedly or continuously. -/
  repeatedOrContinuous : Bool := false
  /-- Art. 6: surveillance to track or monitor the person's movements and activities. -/
  surveillance : Bool := false
  /-- Art. 6: a legal authorisation for the surveillance. -/
  legalAuthorisation : Bool := false
  /-- Art. 7(a): threatening conduct directed at the person. -/
  threateningConduct : Bool := false
  /-- Art. 7(a): the conduct involves threats to commit criminal offences. -/
  threatsOfCriminalOffences : Bool := false
  /-- Art. 7(a): likely to cause serious fear for the person's or dependants' safety. -/
  likelySeriousFear : Bool := false
  /-- Art. 7(b): together with other persons. -/
  withOthers : Bool := false
  /-- Art. 7(b): publicly accessible threatening or insulting conduct. -/
  publicThreatOrInsult : Bool := false
  /-- Art. 7(b) and (c): likely to cause serious psychological harm. -/
  likelySeriousPsychologicalHarm : Bool := false
  /-- Art. 7(c): unsolicited sending of material depicting genitals. -/
  unsolicitedGenitalImage : Bool := false
  /-- Art. 7(d): the material contains the person's personal data. -/
  personalData : Bool := false
  /-- Art. 7(d): for the purpose of inciting others to cause physical or serious psychological
      harm. -/
  purposeInciteHarm : Bool := false
  /-- Art. 8(1): incitement to violence or hatred. -/
  incitesViolenceOrHatred : Bool := false
  /-- Art. 8(1): against a group, or a member of a group, defined by reference to gender. -/
  genderGroup : Bool := false
  /-- Art. 8(1): by publicly disseminating material. -/
  publicDissemination : Bool := false
  /-- Art. 8(2): likely to disturb public order. -/
  disturbsPublicOrder : Bool := false
  /-- Art. 8(2): threatening, abusive or insulting. -/
  threateningAbusiveInsulting : Bool := false
  deriving Repr

/-- Arts. 3 to 8: the elements of each offence are met. Art. 7(a) is modelled at its minimum,
    threats to commit criminal offences. -/
def constituted (o : Offence) (f : Facts) : Bool :=
  f.intentional &&
    match o with
    | .fgm => f.genitalMutilation
    | .fgmCoercing => f.coercedOrProcured && f.victimFemale
    | .forcedMarriage => f.forcedIntoMarriage
    | .luringForMarriage => f.luredToOtherCountry && f.purposeForcedMarriage
    | .sharingIntimate =>
        f.viaICT && f.madePublic && f.intimateMaterial && !f.consent && f.likelySeriousHarm
    | .deepfake =>
        f.viaICT && f.manipulated && f.madePublic && f.appearsSexuallyExplicit && !f.consent &&
          f.likelySeriousHarm
    | .threatToShare => f.threatenedToShare && f.toCoerce
    | .cyberStalking =>
        f.viaICT && f.repeatedOrContinuous && f.surveillance && !f.consent &&
          !f.legalAuthorisation && f.likelySeriousHarm
    | .cyberThreats =>
        f.viaICT && f.repeatedOrContinuous && f.threateningConduct && f.threatsOfCriminalOffences
          && f.likelySeriousFear
    | .cyberMobbing =>
        f.viaICT && f.withOthers && f.publicThreatOrInsult && f.likelySeriousPsychologicalHarm
    | .cyberFlashing =>
        f.viaICT && f.unsolicitedGenitalImage && f.likelySeriousPsychologicalHarm
    | .doxing =>
        f.viaICT && f.madePublic && f.personalData && !f.consent && f.purposeInciteHarm
    | .cyberIncitement =>
        f.viaICT && f.incitesViolenceOrHatred && f.genderGroup && f.publicDissemination

/-- Art. 8(2): with the option used, cyber incitement is punishable only where it is likely to
    disturb public order or is threatening, abusive or insulting. Other offences are unaffected. -/
def punishable (art8_2Option : Bool) (o : Offence) (f : Facts) : Bool :=
  constituted o f &&
    (o != .cyberIncitement || !art8_2Option || f.disturbsPublicOrder ||
      f.threateningAbusiveInsulting)

/-- Art. 9: the form of participation. -/
inductive Participation where
  /-- Arts. 3 to 8: commission as principal. -/
  | principal
  /-- Art. 9(1): inciting. -/
  | incitement
  /-- Art. 9(2): aiding and abetting. -/
  | aidingAbetting
  /-- Art. 9(3): attempt. -/
  | attempt
  deriving DecidableEq, Repr

/-- Art. 9: the participation must be criminalised: incitement for Arts. 3 to 6 and 7(b) (9(1)),
    aiding and abetting for Arts. 3(a) and 4 to 8 (9(2)), attempt for Arts. 3 and 4 (9(3)). -/
def mustCriminalise : Participation → Offence → Bool
  | .principal, _ => true
  | .incitement, o => decide (o.article ≤ 6) || o == .cyberMobbing
  | .aidingAbetting, o => o != .fgmCoercing
  | .attempt, o => decide (o.article ≤ 4)

/-- Arts. 3 to 8: no offence without intent. -/
theorem intent_required (o : Offence) (f : Facts) (h : f.intentional = false) :
    constituted o f = false := by
  simp [constituted, h]

/-- Art. 5(1)(a): consent excludes the offence. -/
theorem consent_excludes_sharing (f : Facts) (h : f.consent = true) :
    constituted .sharingIntimate f = false := by
  simp [constituted, h]

/-- Art. 9(3): attempt is required only for Arts. 3 and 4, not for the cybercrimes. -/
theorem attempt_not_required_cyber (o : Offence) (h : o.isCyber = true) :
    mustCriminalise .attempt o = false := by
  cases o <;> simp_all [Offence.isCyber, Offence.article, mustCriminalise]

/-- Art. 9(2): aiding and abetting a coercion under Art. 3(b) need not be criminalised. -/
theorem aiding_fgmCoercing_not_required : mustCriminalise .aidingAbetting .fgmCoercing = false := by
  decide

/-- Art. 9(1): incitement to cyber flashing need not be criminalised. -/
theorem incitement_cyberFlashing_not_required :
    mustCriminalise .incitement .cyberFlashing = false := by decide

/-! ## Penalties and aggravating circumstances (Arts. 10 and 11) -/

/-- Art. 10(2) to (4): the minimum of the maximum term of imprisonment, in years; `none` where
    only Art. 10(1) applies (Art. 7(c)). -/
def minMaxPenaltyYears : Offence → Option Nat
  | .fgm | .fgmCoercing => some 5
  | .forcedMarriage | .luringForMarriage => some 3
  | .sharingIntimate | .deepfake | .threatToShare => some 1
  | .cyberStalking => some 1
  | .cyberThreats | .cyberMobbing | .doxing => some 1
  | .cyberFlashing => none
  | .cyberIncitement => some 1

/-- Art. 10(2) to (4), with the assumption that the minima apply to the principal offence only:
    the required minimum of the maximum term, in months (0 where none is set). -/
def minMaxMonths (p : Participation) (o : Offence) : Nat :=
  if p = .principal then (minMaxPenaltyYears o).getD 0 * 12 else 0

/-- Art. 10: a national penalty complies where it is effective, proportionate and dissuasive
    (10(1), a Boolean input) and its maximum term, in months, reaches the minimum of 10(2) to
    (4). -/
def penaltyCompliant (p : Participation) (o : Offence) (effective : Bool) (maxMonths : Nat) :
    Bool :=
  effective && decide (minMaxMonths p o ≤ maxMonths)

/-- Art. 10: a longer national maximum remains compliant. -/
theorem penaltyCompliant_mono (p : Participation) (o : Offence) (e : Bool) {m m' : Nat}
    (hm : m ≤ m') (h : penaltyCompliant p o e m = true) : penaltyCompliant p o e m' = true := by
  simp only [penaltyCompliant, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨h.1, Nat.le_trans h.2 hm⟩

/-- Art. 10(2) to (4): five years for FGM, three for forced marriage, one for the cybercrimes. -/
theorem penalty_order :
    minMaxMonths .principal .fgm = 60 ∧ minMaxMonths .principal .forcedMarriage = 36 ∧
      minMaxMonths .principal .cyberStalking = 12 := by decide

/-- Art. 10(4): cyber flashing (Art. 7(c)) has no minimum maximum term. -/
theorem cyberFlashing_no_minimum : minMaxPenaltyYears .cyberFlashing = none := rfl

/-- Art. 10(2) to (4): every offence other than cyber flashing has a minimum maximum term. -/
theorem minimum_set (o : Offence) (h : o ≠ .cyberFlashing) : (minMaxPenaltyYears o).isSome :=
  by cases o <;> first | rfl | exact absurd rfl h

/-- Art. 10(2) to (4): every minimum maximum term is at least one year. -/
theorem minimum_at_least_one_year (o : Offence) (y : Nat) (h : minMaxPenaltyYears o = some y) :
    1 ≤ y := by
  cases o <;> simp [minMaxPenaltyYears] at h <;> omega

/-- Art. 11: the aggravating circumstances, points (a) to (p). -/
inductive Circumstance where
  /-- Art. 11(a): committed repeatedly. -/
  | repeated
  /-- Art. 11(b): against a person made vulnerable by particular circumstances. -/
  | vulnerableVictim
  /-- Art. 11(c): against a child. -/
  | againstChild
  /-- Art. 11(d): in the presence of a child. -/
  | inPresenceOfChild
  /-- Art. 11(e): by two or more persons acting together. -/
  | jointly
  /-- Art. 11(f): preceded or accompanied by extreme violence. -/
  | extremeViolence
  /-- Art. 11(g): use or threat of a weapon. -/
  | weapon
  /-- Art. 11(h): use or threat of force, or coercion. -/
  | forceOrCoercion
  /-- Art. 11(i): death or severe physical or psychological harm. -/
  | deathOrSevereHarm
  /-- Art. 11(j): previous conviction for offences of the same nature. -/
  | previousConviction
  /-- Art. 11(k): against a former or current spouse or partner. -/
  | partner
  /-- Art. 11(l): by a family member or cohabitant. -/
  | familyMember
  /-- Art. 11(m): abuse of a position of trust, authority or influence. -/
  | abuseOfTrust
  /-- Art. 11(n): against a public representative, journalist or human rights defender. -/
  | publicRole
  /-- Art. 11(o): to preserve or restore so-called honour. -/
  | honour
  /-- Art. 11(p): to punish sexual orientation, gender, colour, religion, social origin or
      political beliefs. -/
  | punishIdentity
  deriving DecidableEq, Repr

/-- Art. 11: circumstances that are constituent elements of the offence in the Directive itself
    (assumption: joint action in Art. 7(b), force or coercion in Arts. 4(a) and 5(1)(c)). -/
def constituentElement : Offence → Circumstance → Bool
  | .cyberMobbing, .jointly => true
  | .forcedMarriage, .forceOrCoercion => true
  | .threatToShare, .forceOrCoercion => true
  | _, _ => false

/-- Art. 11: a circumstance can be regarded as aggravating unless it is a constituent element of
    the offence, in the Directive or in the national definition (`national`). -/
def aggravating (national : Circumstance → Bool) (o : Offence) (c : Circumstance) : Bool :=
  !(constituentElement o c || national c)

/-- Art. 11: the circumstances present in a case that can aggravate the penalty. -/
def aggravatingInCase (national : Circumstance → Bool) (o : Offence)
    (present : List Circumstance) : List Circumstance :=
  present.filter (aggravating national o)

/-- Art. 11(e): joint action does not aggravate cyber mobbing, of which it is an element. -/
theorem jointly_not_aggravating_mobbing :
    aggravating (fun _ => false) .cyberMobbing .jointly = false := rfl

/-- Art. 11: for FGM every listed circumstance can aggravate, absent a national constituent
    element. -/
theorem fgm_all_aggravating (c : Circumstance) : aggravating (fun _ => false) .fgm c = true := by
  cases c <;> rfl

/-- Helper for Art. 11: the aggravating circumstances of a case are among those present. -/
theorem aggravatingInCase_sublist (n : Circumstance → Bool) (o : Offence)
    (cs : List Circumstance) : (aggravatingInCase n o cs).length ≤ cs.length :=
  List.length_filter_le _ _

/-! ## Jurisdiction (Art. 12) -/

/-- Art. 12: links of the offence with a Member State. -/
structure Links where
  /-- Art. 12(1)(a): committed in whole or in part within the territory. -/
  inTerritory : Bool := false
  /-- Art. 12(1)(b): the offender is a national. -/
  offenderNational : Bool := false
  /-- Art. 12(3): committed by ICT accessed from the territory. -/
  ictFromTerritory : Bool := false
  /-- Art. 12(2)(a): the victim is a national or habitual resident. -/
  victimNationalOrResident : Bool := false
  /-- Art. 12(2)(b): the offender is a habitual resident. -/
  offenderResident : Bool := false
  deriving Repr

/-- Art. 12(3): the ICT rule covers Arts. 5 to 9, so every Art. 9 offence (assumption). -/
def ictRuleApplies (p : Participation) (o : Offence) : Bool :=
  decide (5 ≤ o.article) || p != .principal

/-- Art. 12(1) and (3): jurisdiction the Member State must establish. -/
def mandatoryJurisdiction (p : Participation) (o : Offence) (l : Links) : Bool :=
  l.inTerritory || l.offenderNational || (ictRuleApplies p o && l.ictFromTerritory)

/-- Art. 12(2): jurisdiction the Member State may add, informing the Commission. -/
def optionalJurisdiction (l : Links) : Bool := l.victimNationalOrResident || l.offenderResident

/-- Art. 12(4): in nationality cases, no double criminality requirement for Arts. 3 and 4. -/
def doubleCriminalityExcluded (o : Offence) (l : Links) : Bool :=
  l.offenderNational && decide (o.article ≤ 4)

/-- Art. 12(5): in nationality cases, no condition of a report by the victim or a denunciation by
    the State of the place of the offence. -/
def reportConditionExcluded (l : Links) : Bool := l.offenderNational

/-- Art. 12(1)(a): the territorial link always suffices. -/
theorem territory_suffices (p : Participation) (o : Offence) (l : Links)
    (h : l.inTerritory = true) :
    mandatoryJurisdiction p o l = true := by
  simp [mandatoryJurisdiction, h]

/-- Art. 12(3): access from the territory does not found jurisdiction over FGM as principal. -/
theorem ict_not_for_fgm :
    mandatoryJurisdiction .principal .fgm { ictFromTerritory := true } = false := by
  decide

/-- Art. 12(3): access from the territory founds jurisdiction over the sharing of intimate
    material. -/
theorem ict_for_sharing :
    mandatoryJurisdiction .principal .sharingIntimate { ictFromTerritory := true } = true := by
  decide

/-! ## Limitation periods (Art. 13) -/

/-- Art. 13(2): the day the victim turns 18. -/
def adulthood (birth : Date) : Date := birth.addMonths (18 * 12)

/-- Art. 13(2): the earliest day on which the limitation period may start: for an Art. 3 offence
    against a child, the 18th birthday; otherwise the day of the offence. -/
def limitationEarliestStart (o : Offence) (committed birth : Date) : Date :=
  if (o.article == 3 && decide (committed < adulthood birth)) = true then adulthood birth
  else committed

/-- Art. 13(2): a national starting day complies where it is not earlier than the earliest
    start. -/
def startCompliant (o : Offence) (committed birth nationalStart : Date) : Bool :=
  decide (limitationEarliestStart o committed birth ≤ nationalStart)

/-- Art. 13(1): the end of a national limitation period of `years` years from its start (the
    number of years is national law; the Directive requires only a sufficient period). -/
def limitationEnd (start : Date) (years : Nat) : Date := start.addMonths (12 * years)

/-- Art. 13(2): the period never starts before the offence. -/
theorem committed_le_start (o : Offence) (c b : Date) : c ≤ limitationEarliestStart o c b := by
  unfold limitationEarliestStart
  split
  · rename_i h
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    exact Nat.le_of_lt h.2
  · exact Nat.le_refl _

/-- Art. 13(2): for Art. 3 offences, the period never starts before the victim's 18th birthday. -/
theorem art3_start_after_majority (o : Offence) (ho : o.article = 3) (c b : Date) :
    adulthood b ≤ limitationEarliestStart o c b := by
  unfold limitationEarliestStart
  split
  · exact Nat.le_refl _
  · rename_i h
    have hn : ¬ c < adulthood b := fun hc => h (by simp [ho, hc])
    exact Nat.le_of_not_lt hn

/-- Art. 13(2): the rule does not extend to forced marriage of a child (counterexample). -/
theorem forced_marriage_child_no_postponement :
    limitationEarliestStart .forcedMarriage ⟨2026, 1, 10⟩ ⟨2012, 3, 1⟩ = ⟨2026, 1, 10⟩ := by
  decide

/-! ## Reporting and investigation (Arts. 14 and 15) -/

/-- Art. 14(1): online reporting, with submission of evidence, is required at least for the
    cybercrimes of Arts. 5 to 8. -/
def onlineReportingRequired (o : Offence) : Bool := o.isCyber

/-- Art. 14(4): a healthcare professional bound by confidentiality can report an imminent risk of
    serious physical harm. -/
def healthcareMayReport (imminentRiskSeriousPhysicalHarm : Bool) : Bool :=
  imminentRiskSeriousPhysicalHarm

/-- Art. 14(5): where the victim is a child, a professional bound by confidentiality can report
    serious physical harm inflicted on the child, except under legal professional privilege or,
    where national law so provides, clergy-penitent privilege. -/
def professionalMayReportChild (childVictim seriousPhysicalHarmInflicted legalPrivilege
    clergyPrivilegeUnderNationalLaw : Bool) : Bool :=
  childVictim && seriousPhysicalHarmInflicted && !legalPrivilege && !clergyPrivilegeUnderNationalLaw

/-- Art. 14(6), third subparagraph: parental consent may not condition a child's report where the
    holder of parental responsibility is involved. -/
def parentalConsentMayBeRequired (holderInvolved : Bool) : Bool := !holderInvolved

/-- Art. 15(5): a complaint may be required for prosecution only for offences other than rape. -/
def complaintMayBeRequired (rape : Bool) : Bool := !rape

/-- Art. 15(5): proceedings may be discontinued on another ground, or on withdrawal of the
    complaint for offences other than rape. -/
def mayDiscontinue (rape complaintWithdrawn otherGround : Bool) : Bool :=
  otherGround || (!rape && complaintWithdrawn)

/-- Art. 15(5): withdrawal alone does not end a rape prosecution. -/
theorem rape_withdrawal_alone : mayDiscontinue true true false = false := rfl

/-- Art. 14(1): online reporting is required for doxing, not necessarily for forced marriage. -/
theorem online_reporting_scope :
    onlineReportingRequired .doxing = true ∧ onlineReportingRequired .forcedMarriage = false := by
  decide

/-! ## Protection (Arts. 16 to 20) -/

/-- Art. 16(1): the additional requirements apply at least to victims of sexual violence and of
    domestic violence. -/
def art16Applies (sexualViolence domesticViolence : Bool) : Bool :=
  sexualViolence || domesticViolence

/-- Art. 16(3): risk factors for the individual assessment, points (a) to (h). -/
inductive RiskFactor where
  /-- Art. 16(3)(a): repeated violence. -/
  | repeatedViolence
  /-- Art. 16(3)(b): bodily or psychological harm. -/
  | harm
  /-- Art. 16(3)(c): use of and access to weapons. -/
  | weapons
  /-- Art. 16(3)(d): the offender lives with the victim. -/
  | livesWithVictim
  /-- Art. 16(3)(e): misuse of drugs or alcohol. -/
  | substanceMisuse
  /-- Art. 16(3)(f): child abuse. -/
  | childAbuse
  /-- Art. 16(3)(g): mental health issues. -/
  | mentalHealth
  /-- Art. 16(3)(h): stalking behaviour. -/
  | stalking
  deriving DecidableEq, Repr

/-- Art. 16(8) with Art. 22(4) of Directive 2012/29/EU: specific protection needs where the
    victim is a child, where the assessment finds them, or where the person is a dependant without
    indications to the contrary. -/
def specificProtectionNeeds (child assessedNeeds dependant indicationsOtherwise : Bool) : Bool :=
  VictimsRights.specificProtectionNeeds child assessedNeeds || (dependant && !indicationsOtherwise)

/-- Art. 18(5): the last day support services may store personal data, five years after the last
    contact. -/
def retentionLimit (lastContact : Date) : Date := lastContact.addMonths 60

/-- Art. 18(5): storage is allowed while necessary and within five years of the last contact. -/
def retentionAllowed (necessary : Bool) (lastContact today : Date) : Bool :=
  necessary && decide (today ≤ retentionLimit lastContact)

/-- Art. 19(1) and (3): an emergency barring order can issue in immediate danger; the request of
    an adult victim may be required by national law; neither a report nor an individual assessment
    is a condition. -/
def emergencyOrderAvailable (immediateDanger adultVictim requestRequired victimRequested
    _reported _assessmentStarted : Bool) : Bool :=
  immediateDanger && (!adultVictim || !requestRequired || victimRequested)

/-- Art. 19(2) and (3): restraining or protection orders for as long as necessary, with the same
    optional request requirement for adults. -/
def protectionOrderAvailable (protectionNeeded adultVictim requestRequired victimRequested : Bool) :
    Bool :=
  protectionNeeded && (!adultVictim || !requestRequired || victimRequested)

/-- Art. 20: evidence of the victim's past sexual conduct only where relevant and necessary. -/
def pastSexualConductAdmissible (relevant necessary : Bool) : Bool := relevant && necessary

/-- Art. 16(8): a dependant is presumed to have protection needs without an assessment. -/
theorem dependant_presumed (a : Bool) : specificProtectionNeeds false a true false = true := by
  cases a <;> rfl

/-- Art. 19(1): the order does not depend on a report or an individual assessment. -/
theorem emergency_independent_of_report (d a r q : Bool) :
    emergencyOrderAvailable d a r q false false = emergencyOrderAvailable d a r q true true := rfl

/-- Art. 19(3): for a child victim no request may be required. -/
theorem child_no_request (d r : Bool) :
    emergencyOrderAvailable d false r false false false = d := by
  cases d <;> rfl

/-- Art. 18(5): after five years from the last contact, storage ends even if still useful. -/
theorem retention_ends :
    retentionAllowed true ⟨2027, 9, 1⟩ ⟨2032, 9, 2⟩ = false := by decide

/-! ## Online material (Art. 23) -/

/-- Art. 23(1): material subject to removal or disabling: Art. 5(1)(a) and (b), Arts. 7 and 8. -/
def removalScope : Offence → Bool
  | .sharingIntimate | .deepfake => true
  | .cyberThreats | .cyberMobbing | .cyberFlashing | .doxing => true
  | .cyberIncitement => true
  | _ => false

/-- Art. 23(2): addressees of a removal order. -/
inductive Addressee where
  /-- Art. 23(2), first subparagraph: a hosting service provider. -/
  | hosting
  /-- Art. 23(2), second subparagraph: another intermediary service provider. -/
  | otherIntermediary
  deriving DecidableEq, Repr

/-- Art. 23(2): orders go to hosting service providers; orders to disable access may go to other
    intermediaries where removal is not feasible and they have the ability to act. -/
def mayAddressOrder (a : Addressee) (removalFeasible ableToAct : Bool) : Bool :=
  match a with
  | .hosting => true
  | .otherIntermediary => !removalFeasible && ableToAct

/-- Art. 23(3): the order is discharged where the proceedings end without a finding that an
    offence was committed. -/
def orderDischarged (proceedingsEnded offenceFound : Bool) : Bool :=
  proceedingsEnded && !offenceFound

/-- Art. 23(1): cyber stalking and threats under Art. 5(1)(c) are outside the removal rule. -/
theorem removal_excludes :
    removalScope .cyberStalking = false ∧ removalScope .threatToShare = false := by
  decide

/-- Art. 23(2): no order to a mere conduit while removal by the host is feasible. -/
theorem intermediary_subsidiary (b : Bool) :
    mayAddressOrder .otherIntermediary true b = false := rfl

/-! ## Support (Arts. 25 to 30, 44) -/

/-- Art. 25(1) and (8): specialist support is available irrespective of a complaint, before,
    during and for an appropriate time after proceedings (as in `VictimsRights.supportAccess`). -/
def specialistSupportAccess (needs : Bool) (p : Phase) (withinAppropriateTimeAfter : Bool)
    (complaintMade : Bool) : Bool :=
  VictimsRights.supportAccess needs p withinAppropriateTimeAfter complaintMade

/-- Art. 26(3): rape crisis and sexual violence referral services. -/
structure SexualViolenceCentre where
  /-- Art. 26(3): free of charge (outside the national healthcare system). -/
  freeOfCharge : Bool
  /-- Art. 26(3): days of the week on which the services are accessible. -/
  daysPerWeek : Nat
  deriving Repr

/-- Art. 26(3): free of charge and accessible every day of the week. -/
def SexualViolenceCentre.compliant (c : SexualViolenceCentre) : Bool :=
  c.freeOfCharge && c.daysPerWeek == 7

/-- Art. 29: a helpline for victims. -/
structure Helpline where
  /-- Art. 29(1): state-wide. -/
  stateWide : Bool
  /-- Art. 29(1): free of charge. -/
  freeOfCharge : Bool
  /-- Art. 29(1): hours a day of availability. -/
  hoursPerDay : Nat
  /-- Art. 29(1): days a week of availability. -/
  daysPerWeek : Nat
  /-- Art. 29(1): confidentiality or due regard for anonymity. -/
  confidential : Bool
  /-- Art. 29(5): reachable at 116 016 (encouraged only). -/
  number116016 : Bool
  deriving Repr

/-- Art. 29(1): state-wide, free, 24 hours a day, seven days a week, confidential; 116 016 is not a
    condition (29(5)). -/
def Helpline.compliant (h : Helpline) : Bool :=
  h.stateWide && h.freeOfCharge && h.hoursPerDay == 24 && h.daysPerWeek == 7 && h.confidential

/-- Art. 30(3): shelters are open to victims and to dependants under 18, whatever their
    nationality, citizenship, residence or residence status. -/
def shelterEligible (victim : Bool) (dependantAge : Option Nat) (_regularResidence : Bool) : Bool :=
  victim || (match dependantAge with
    | some a => decide (a < 18)
    | none => false)

/-- Art. 44(2): the minimum statistics, points (a) to (d). -/
inductive Statistic where
  /-- Art. 44(2)(a): annual reported offences and convictions. -/
  | reportedAndConvictions
  /-- Art. 44(2)(b): victims killed. -/
  | victimsKilled
  /-- Art. 44(2)(c): number and capacity of shelters. -/
  | shelters
  /-- Art. 44(2)(d): calls to national helplines. -/
  | helplineCalls
  deriving DecidableEq, Repr

/-- Art. 44(2): the statistics a Member State must include. -/
def requiredStatistics : List Statistic :=
  [.reportedAndConvictions, .victimsKilled, .shelters, .helplineCalls]

/-- Art. 44(2) and (4): a dataset transmitted yearly to EIGE complies where it includes every
    required statistic and no personal data. -/
def statisticsCompliant (included : List Statistic) (containsPersonalData : Bool) : Bool :=
  requiredStatistics.all (included.contains ·) && !containsPersonalData

/-- Art. 29(5): the harmonised number does not affect compliance. -/
theorem helpline_number_optional (h : Helpline) :
    Helpline.compliant { h with number116016 := true } =
      Helpline.compliant { h with number116016 := false } := rfl

/-- Art. 25(1): specialist support does not depend on a complaint. -/
theorem support_without_complaint (n : Bool) (p : Phase) (w : Bool) :
    specialistSupportAccess n p w false = specialistSupportAccess n p w true := rfl

/-- Art. 30(3): an irregularly staying victim is eligible. -/
theorem shelter_irregular_victim : shelterEligible true none false = true := rfl

/-- Non-vacuity witness, Arts. 3 and 10(2): an intentional mutilation is an offence carrying a
    maximum of at least five years. -/
theorem nonvacuous_fgm :
    constituted .fgm { intentional := true, genitalMutilation := true } = true ∧
      minMaxMonths .principal .fgm = 60 := by decide

end EuLaw.CriminalProcedure.ViolenceAgainstWomen
