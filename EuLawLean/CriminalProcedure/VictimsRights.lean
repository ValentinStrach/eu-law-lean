import EuLawLean.Time.Calendar
import EuLawLean.CriminalProcedure.PresumptionOfInnocence
import EuLawLean.CriminalProcedure.RightToInformation

/-!
# Directive 2012/29/EU: rights, support and protection of victims of crime

Source: Directive 2012/29/EU of the European Parliament and of the Council of 25 October 2012
establishing minimum standards on the rights, support and protection of victims of crime, and
replacing Council Framework Decision 2001/220/JHA, OJ L 315, 14.11.2012, p. 57, ELI
<http://data.europa.eu/eli/dir/2012/29/oj>, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32012L0029> and the consolidated version
`02012L0029-20260720`).

## Legal status on 11 December 2026: which text applies

The Commission's 2023 proposal to revise the Directive was adopted as Directive (EU) 2026/1472
of 17 June 2026 (OJ L, 2026/1472, 30.6.2026), read on CELLAR
(<http://publications.europa.eu/resource/celex/32026L1472>). It entered into force on the
twentieth day after publication, 20 July 2026 (its Art. 3), which is the date of the consolidated
version `02012L0029-20260720`. Under its Art. 2(1), Member States must comply with it by
2 July 2028, and by 2 July 2030 for the new Art. 26b. On 11 December 2026 the amendments are in
force but their transposition period is running, so the obligations of the Member States towards
victims are those of the 2012 wording. This module therefore models the 2012 wording of every
article (read in the original text `32012L0029`), and only the dates of the amending act
(`obligationsVersion`). The amended Arts. 6 to 9, 13, 16, 17, 19, 21 to 26, 28 and the new Arts. 3a,
5a, 9a, 10a, 10b, 18a, 25a, 26a to 26c and 28b are not modelled. Art. 29 as replaced is a duty
of the Commission and is recorded as a date (2 July 2032).

Denmark is not bound (Protocol No 22, recital 71 of the 2012 Directive). Ireland and the United
Kingdom opted in under Protocol No 21 (recital 70); Ireland is therefore bound (`bound`), which
differs from Directive 2016/343. The `State` type of `PresumptionOfInnocence` is reused; the
`Phase` type of `RightToInformation` is reused for the time span of victim support (Art. 8(1)).

## Checked figures and rules (2012 wording)

* Art. 2(1): victim is (i) a natural person harmed directly by a criminal offence, or (ii) a family
  member of a person whose death was directly caused by a criminal offence and who suffered harm
  from that death; family members are the spouse, the cohabiting partner in a committed, stable
  and continuous relationship, relatives in direct line, siblings and dependants; child means
  below 18. Art. 2(2): Member States may limit the number of family members.
* Art. 3: simple and accessible language, account of personal characteristics (3(2));
  accompaniment at first contact unless contrary to the victim's interests or prejudicial to the
  proceedings (3(3)).
* Art. 4(1): eleven items of information, points (a) to (k), from the first contact, without
  unnecessary delay; point (g) concerns victims resident in another Member State.
* Art. 5: written acknowledgement stating the basic elements of the offence (5(1)); complaint in a
  language understood or with linguistic assistance (5(2)); free translation of the
  acknowledgement on request (5(3)).
* Art. 6: on request, decision not to proceed or not to prosecute, time and place of the trial and
  nature of the charges (6(1)); final judgment and state of the proceedings (6(2)); reasons
  (6(3)); the victim's wish binds (6(4)); release or escape notification at least where there is a
  danger to the victim and no identified risk to the offender (6(5), 6(6)).
* Art. 7: interpretation and translation free of charge on request (7(1), 7(3)); a decision ending
  the proceedings is always essential (7(3)); oral summary if fairness is not prejudiced (7(6)).
* Arts. 8 and 9: confidential, free support before, during and for an appropriate time after the
  proceedings, not dependent on a formal complaint (8(1), 8(5)); minimum services (9(1)).
* Art. 10: right to be heard and to provide evidence. Art. 11: review of a decision not to
  prosecute, with the out-of-court settlement exception of 11(5).
* Art. 12(1): restorative justice only in the victim's interest, on free and informed consent
  withdrawable at any time, with the offender acknowledging the basic facts, and a voluntary
  agreement.
* Arts. 13 to 17: legal aid for parties (13), reimbursement (14), return of property (15),
  decision on compensation within a reasonable time (16), residents of another Member State (17).
* Art. 22: individual assessment; child victims presumed to have specific protection needs, and
  still assessed for special measures (22(4)); the victim's wishes (22(6)).
* Art. 23: special measures with the exception for operational constraints or urgency (23(1)).
* Art. 24: audiovisual recording, special representative, own lawyer, presumption of minority.
* Arts. 27 to 31: transposition 16 November 2015, data by 16 November 2017 and every three years
  (2012 wording of Art. 28), Commission report 16 November 2017 (2012 wording of Art. 29),
  replacement of Framework Decision 2001/220/JHA, entry into force on the day after publication.

## Assumptions

* Facts of the case (harm, causation, family relationship, needs, constraints) are Boolean
  inputs; open notions such as "without unnecessary delay" and "reasonable time" are assessed by
  the caller.
* Art. 6(6) is read as a minimum: the notification is owed at least where requested and there is
  a danger or an identified risk of harm to the victim, and no identified risk to the offender.
  Member States may notify in more cases.
* Art. 11(5) excludes paragraphs 1, 3 and 4 only: in a system where the victim's role arises
  after the decision to prosecute, the Art. 11(2) review for serious crimes is kept even when the
  decision results in an out-of-court settlement.
* Art. 24(2): a victim whose age is unknown is presumed to be a child when there are reasons to
  believe so; a known age decides.
* Art. 8(1): the stages of `RightToInformation.Phase` are read as before, during and after the
  criminal proceedings.
* The amending Directive 2026/1472 is treated as creating no obligation towards victims before
  2 July 2028 (2 July 2030 for Art. 26b).

Not modelled: Art. 1 beyond the child's best interests, Arts. 18, 21, 25, 26 and every article
inserted or replaced by Directive 2026/1472; the case law of the Court of Justice (no judgment was
read for this module, so none is cited).
-/

namespace EuLaw.CriminalProcedure.VictimsRights

open EuLaw.Time
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)
open EuLaw.CriminalProcedure.RightToInformation (Phase)

/-! ## Dates, versions and addressees (Arts. 27 to 32; Directive 2026/1472) -/

/-- Art. 31: publication in the Official Journal (OJ L 315, 14.11.2012). -/
def publication : Date := ⟨2012, 11, 14⟩

/-- Art. 31: entry into force on the day following publication (15 November 2012). -/
def entryIntoForce : Date := publication.addDays 1

/-- Art. 27(1): transposition deadline, 16 November 2015. -/
def transpositionDeadline : Date := ⟨2015, 11, 16⟩

/-- Art. 28 (2012 wording): the `n`-th communication of data to the Commission, by 16 November
    2017 and every three years thereafter (n = 0 is 2017). -/
def dataDue (n : Nat) : Date := ⟨2017 + 3 * n, 11, 16⟩

/-- Art. 29 (2012 wording): Commission report by 16 November 2017. -/
def firstReportDue : Date := ⟨2017, 11, 16⟩

/-- Art. 29 as replaced by Directive 2026/1472: Commission report by 2 July 2032. -/
def reviewReportDue : Date := ⟨2032, 7, 2⟩

/-- Directive 2026/1472, Art. 3: publication on 30 June 2026. -/
def amendmentPublication : Date := ⟨2026, 6, 30⟩

/-- Directive 2026/1472, Art. 3: entry into force on the twentieth day after publication. -/
def amendmentInForce : Date := amendmentPublication.addDays 20

/-- Directive 2026/1472, Art. 2(1): transposition by 2 July 2028. -/
def amendmentTransposition : Date := ⟨2028, 7, 2⟩

/-- Directive 2026/1472, Art. 2(1): transposition of the new Art. 26b by 2 July 2030. -/
def art26bTransposition : Date := ⟨2030, 7, 2⟩

/-- Art. 27 and Directive 2026/1472, Art. 2: the wording that binds the Member States. -/
inductive Version where
  /-- The 2012 wording (Art. 27: from 16 November 2015). -/
  | original
  /-- The wording as amended by Directive 2026/1472 (from 2 July 2028). -/
  | amended2026
  deriving DecidableEq, Repr

/-- Art. 27(1) and Directive 2026/1472, Art. 2(1): the wording whose obligations are due on a
    date; `none` before the transposition deadline of 16 November 2015. -/
def obligationsVersion (d : Date) : Option Version :=
  if d < transpositionDeadline then none
  else if d < amendmentTransposition then some .original
  else some .amended2026

/-- Art. 32 with recitals 70 and 71: bound Member States. Denmark is not bound (Protocol No 22);
    Ireland opted in (Protocol No 21). -/
def bound : State → Bool
  | .denmark => false
  | .ireland => true
  | .otherMemberState => true

/-- Art. 30: Framework Decision 2001/220/JHA is replaced for the Member States taking part. -/
def frameworkDecisionReplaced (s : State) : Bool := bound s

/-- Art. 31: the amending Directive entered into force on 20 July 2026. -/
theorem amendmentInForce_eq : amendmentInForce = ⟨2026, 7, 20⟩ := by decide

/-- Arts. 27 and 31 with Directive 2026/1472: the key dates are in order. -/
theorem dates_in_order :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < amendmentInForce ∧
    amendmentInForce < amendmentTransposition ∧ amendmentTransposition < art26bTransposition := by
  decide

/-- Directive 2026/1472, Art. 2(1): on 11 December 2026 the 2012 wording still binds. -/
theorem original_applies_on_11_december_2026 :
    obligationsVersion ⟨2026, 12, 11⟩ = some .original := by decide

/-- Art. 28 (2012 wording): data communications are three years apart. -/
theorem dataDue_step (n : Nat) : (dataDue (n + 1)).year = (dataDue n).year + 3 := by
  simp only [dataDue]
  omega

/-! ## Art. 2: definitions -/

/-- Art. 2(1)(b): relation of a person to the victim. -/
inductive Relation where
  /-- Art. 2(1)(b): the spouse. -/
  | spouse
  /-- Art. 2(1)(b): a person living with the victim in a committed intimate relationship, in a
      joint household and on a stable and continuous basis. -/
  | cohabitingPartner
  /-- A partner not meeting all the conditions of Art. 2(1)(b). -/
  | otherPartner
  /-- Art. 2(1)(b): a relative in direct line. -/
  | directRelative
  /-- Art. 2(1)(b): a sibling. -/
  | sibling
  /-- Art. 2(1)(b): a dependant. -/
  | dependant
  /-- Any other relation (friend, colleague, collateral relative other than a sibling). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1)(b): the relations that make a person a family member. -/
def Relation.isFamilyMember : Relation → Bool
  | .spouse | .cohabitingPartner | .directRelative | .sibling | .dependant => true
  | .otherPartner | .other => false

/-- Art. 2(1)(a): the facts relevant to victim status. -/
structure Claimant where
  /-- Art. 2(1)(a): only natural persons. -/
  naturalPerson : Bool
  /-- Art. 2(1)(a)(i): harm (physical, mental, emotional, economic) directly caused by a
      criminal offence. -/
  directHarm : Bool
  /-- Art. 2(1)(a)(ii): relation to a person whose death was directly caused by a criminal
      offence, if any. -/
  relationToDeceased : Option Relation
  /-- Art. 2(1)(a)(ii): harm suffered as a result of that death. -/
  harmFromDeath : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(a): whether the claimant is a victim. -/
def isVictim (c : Claimant) : Bool :=
  c.naturalPerson &&
    (c.directHarm ||
      match c.relationToDeceased with
      | some r => r.isFamilyMember && c.harmFromDeath
      | none => false)

/-- Art. 2(1)(c): a child is a person below 18 years of age. -/
def isChild (age : Nat) : Bool := decide (age < 18)

/-- Art. 24(2): presumption of minority. A known age decides; if the age is uncertain, the victim
    is presumed a child where there are reasons to believe so. -/
def presumedChild (age : Option Nat) (reasonsToBelieveChild : Bool) : Bool :=
  match age with
  | some a => isChild a
  | none => reasonsToBelieveChild

/-- Art. 2(2)(a): a Member State may limit the number of family members benefiting from the
    rights (`none` means no limit); the list is in the order of priority set under 2(2)(b). -/
def beneficiaries {α : Type} (limit : Option Nat) (familyInPriorityOrder : List α) : List α :=
  match limit with
  | none => familyInPriorityOrder
  | some n => familyInPriorityOrder.take n

/-- Art. 2(1)(a): a legal person is never a victim. -/
theorem legal_person_not_victim (c : Claimant) (h : c.naturalPerson = false) :
    isVictim c = false := by
  simp [isVictim, h]

/-- Art. 2(1)(a)(ii): a sibling harmed by the death of a person killed by an offence is a
    victim. -/
theorem sibling_of_deceased_is_victim :
    isVictim ⟨true, false, some .sibling, true⟩ = true := by decide

/-- Art. 2(1)(b), counterexample: a friend of the deceased is not a victim through the death. -/
theorem friend_of_deceased_not_victim :
    isVictim ⟨true, false, some .other, true⟩ = false := by decide

/-- Art. 2(2)(a): limiting never adds beneficiaries. -/
theorem beneficiaries_length_le {α : Type} (l : Option Nat) (xs : List α) :
    (beneficiaries l xs).length ≤ xs.length := by
  cases l with
  | none => simp [beneficiaries]
  | some n =>
    simp only [beneficiaries, List.length_take]
    exact Nat.min_le_right _ _

/-- Art. 24(2): a victim of known age below 18 is presumed a child. -/
theorem presumedChild_of_lt (a : Nat) (h : a < 18) (r : Bool) : presumedChild (some a) r = true := by
  simp [presumedChild, isChild, h]

/-! ## Art. 3: right to understand and to be understood -/

/-- Art. 3(2): a communication with the victim. -/
structure Communication where
  /-- Art. 3(2): simple and accessible language. -/
  simpleAndAccessible : Bool
  /-- Art. 3(2): account taken of personal characteristics, including disability. -/
  accountsForCharacteristics : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2): the communication is compliant. -/
def Communication.compliant (c : Communication) : Bool :=
  c.simpleAndAccessible && c.accountsForCharacteristics

/-- Art. 3(3): the victim may be accompanied by a person of their choice at the first contact
    where, due to the impact of the crime, assistance is required, unless contrary to the
    victim's interests or prejudicial to the course of proceedings. -/
def mayBeAccompanied (needsAssistance contraryToInterests prejudicesProceedings : Bool) : Bool :=
  needsAssistance && !contraryToInterests && !prejudicesProceedings

/-! ## Art. 4: information from the first contact -/

/-- Art. 4(1): the items of information to be offered. -/
inductive InfoItem where
  /-- Art. 4(1)(a): type of support and from whom. -/
  | support
  /-- Art. 4(1)(b): procedures for making complaints and the victim's role. -/
  | complaintProcedure
  /-- Art. 4(1)(c): how to obtain protection. -/
  | protection
  /-- Art. 4(1)(d): legal advice, legal aid and other advice. -/
  | legalAdvice
  /-- Art. 4(1)(e): access to compensation. -/
  | compensation
  /-- Art. 4(1)(f): interpretation and translation. -/
  | interpretation
  /-- Art. 4(1)(g): special arrangements for residents of another Member State. -/
  | crossBorderArrangements
  /-- Art. 4(1)(h): complaints where rights are not respected. -/
  | complaintsAboutAuthority
  /-- Art. 4(1)(i): contact details for communications about the case. -/
  | contactDetails
  /-- Art. 4(1)(j): available restorative justice services. -/
  | restorativeJustice
  /-- Art. 4(1)(k): reimbursement of expenses. -/
  | expenses
  deriving DecidableEq, Repr

/-- Art. 4(1): the information owed from the first contact with a competent authority. No
    complaint is required; point (g) only for victims resident in another Member State. -/
def art4Owed (firstContactMade residentInOtherState : Bool) : List InfoItem :=
  if firstContactMade then
    [.support, .complaintProcedure, .protection, .legalAdvice, .compensation, .interpretation] ++
      (if residentInOtherState then [.crossBorderArrangements] else []) ++
      [.complaintsAboutAuthority, .contactDetails, .restorativeJustice, .expenses]
  else []

/-- Art. 4(1): the information offered is compliant: every item owed is offered, without
    unnecessary delay. -/
def art4Compliant (firstContactMade residentInOtherState : Bool) (offered : List InfoItem)
    (withoutUnnecessaryDelay : Bool) : Bool :=
  (art4Owed firstContactMade residentInOtherState).all (fun i => offered.contains i) &&
    (!firstContactMade || withoutUnnecessaryDelay)

/-- Art. 4(1): from the first contact, the victim is owed information on support, protection,
    compensation and interpretation, whatever the residence. -/
theorem art4_from_first_contact (r : Bool) :
    InfoItem.support ∈ art4Owed true r ∧ InfoItem.protection ∈ art4Owed true r ∧
    InfoItem.compensation ∈ art4Owed true r ∧ InfoItem.interpretation ∈ art4Owed true r := by
  cases r <;> decide

/-- Art. 4(1)(g): a cross-border victim is owed everything a resident is owed, and more. -/
theorem art4_crossBorder_superset (f : Bool) (i : InfoItem) (h : i ∈ art4Owed f false) :
    i ∈ art4Owed f true := by
  revert h
  cases f <;> cases i <;> decide

/-- Art. 4(1)(g), counterexample: a resident victim is not owed the cross-border item. -/
theorem art4_resident_no_crossBorder :
    InfoItem.crossBorderArrangements ∉ art4Owed true false := by decide

/-! ## Art. 5: complaints -/

/-- Art. 5: the handling of a formal complaint. -/
structure ComplaintHandling where
  /-- Art. 5(1): written acknowledgement given. -/
  writtenAcknowledgement : Bool
  /-- Art. 5(1): it states the basic elements of the offence. -/
  statesBasicElements : Bool
  /-- Art. 5(2): the victim understands and speaks the language of the authority. -/
  understandsLanguage : Bool
  /-- Art. 5(2): complaint made in a language understood or with linguistic assistance. -/
  languageAssistance : Bool
  /-- Art. 5(3): translation of the acknowledgement requested. -/
  translationRequested : Bool
  /-- Art. 5(3): translation into a language understood provided. -/
  translationProvided : Bool
  /-- Art. 5(3): fee charged for the translation, in cents. -/
  translationFeeCents : Nat
  deriving DecidableEq, Repr

/-- Art. 5: the complaint handling is compliant. -/
def ComplaintHandling.compliant (c : ComplaintHandling) : Bool :=
  c.writtenAcknowledgement && c.statesBasicElements &&
    (c.understandsLanguage || c.languageAssistance) &&
    (c.understandsLanguage || !c.translationRequested ||
      (c.translationProvided && c.translationFeeCents == 0))

/-- Art. 5(3): a compliant translation of the acknowledgement is free of charge. -/
theorem art5_translation_free (c : ComplaintHandling) (h : c.compliant = true)
    (hl : c.understandsLanguage = false) (hr : c.translationRequested = true) :
    c.translationFeeCents = 0 := by
  simp [ComplaintHandling.compliant, hl, hr] at h
  exact h.2.2

/-! ## Art. 6: information about the case -/

/-- Art. 6(1) and (2): information about the case. -/
inductive CaseInfo where
  /-- Art. 6(1)(a): a decision not to proceed with or to end an investigation, or not to
      prosecute. -/
  | decisionNotToProceed
  /-- Art. 6(1)(b): the time and place of the trial and the nature of the charges. -/
  | trialTimeAndPlace
  /-- Art. 6(2)(a): any final judgment in a trial. -/
  | finalJudgment
  /-- Art. 6(2)(b): the state of the proceedings. -/
  | stateOfProceedings
  deriving DecidableEq, Repr

/-- Art. 6(1), (2) and (4): the item is owed. Proceedings must have been instituted following the
    victim's complaint, the victim must have asked (and not withdrawn the wish), unless the item
    is owed because of the victim's active participation; the state of proceedings may be
    withheld in exceptional cases (6(2)(b)). -/
def caseInfoOwed (i : CaseInfo) (complaintMade requested activeParticipationRequires
    exceptionalPrejudice : Bool) : Bool :=
  complaintMade && (requested || activeParticipationRequires) &&
    (i != .stateOfProceedings || !exceptionalPrejudice)

/-- Art. 6(3): reasons (or a brief summary) accompany the decision, except for a jury decision
    or confidential reasons. -/
def reasonsOwed (i : CaseInfo) (juryOrConfidential : Bool) : Bool :=
  (i == .decisionNotToProceed || i == .finalJudgment) && !juryOrConfidential

/-- Art. 6(5) and (6): notification of the release or escape of the offender is owed at least
    where requested and there is a danger or identified risk of harm to the victim, unless the
    notification creates an identified risk of harm to the offender. -/
def releaseNotificationOwed (requested dangerToVictim riskToOffender : Bool) : Bool :=
  requested && dangerToVictim && !riskToOffender

/-- Art. 6(1): no information about the case without a complaint, unlike Art. 4. -/
theorem caseInfo_needs_complaint (i : CaseInfo) (r a e : Bool) :
    caseInfoOwed i false r a e = false := by
  simp [caseInfoOwed]

/-- Arts. 4 and 6: information rights begin at the first contact, before any complaint. -/
theorem information_before_complaint (r : Bool) (i : CaseInfo) :
    (art4Owed true r).length > 0 ∧ caseInfoOwed i false true true false = false := by
  cases r <;> exact ⟨by decide, by simp [caseInfoOwed]⟩

/-- Art. 6(6), counterexample: a risk to the offender defeats the release notification even
    where the victim is in danger. -/
theorem release_notification_risk_to_offender :
    releaseNotificationOwed true true true = false := by decide

/-! ## Art. 7: interpretation and translation -/

/-- Art. 7(1): the settings in which interpretation is owed at least. -/
inductive Setting where
  /-- Art. 7(1): interviews or questioning, including police questioning. -/
  | interview
  /-- Art. 7(1): active participation in court hearings and necessary interim hearings. -/
  | courtHearing
  /-- Other contacts, for which Art. 7(1) imposes no minimum. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 7(1): interpretation is owed on request to a victim who does not understand or speak
    the language of the proceedings, at least in interviews and court hearings. -/
def interpretationOwed (understandsLanguage requested : Bool) (s : Setting) : Bool :=
  !understandsLanguage && requested && s != .other

/-- Art. 7(1) and (3): a provision of interpretation or translation. -/
structure LanguageAssistance where
  /-- Art. 7(1) and (3): provided at all. -/
  provided : Bool
  /-- Art. 7(1) and (3): fee charged to the victim, in cents. -/
  feeCents : Nat
  deriving DecidableEq, Repr

/-- Art. 7(1) and (3): compliant where owed: provided and free of charge. -/
def LanguageAssistance.compliant (owed : Bool) (a : LanguageAssistance) : Bool :=
  !owed || (a.provided && a.feeCents == 0)

/-- Art. 7(3): a document is essential if it is a decision ending the proceedings, or if the
    authority accepts it as essential (including on a reasoned request under 7(5)). -/
def essentialDocument (endsProceedings acceptedAsEssential : Bool) : Bool :=
  endsProceedings || acceptedAsEssential

/-- Art. 7(6) (2012 wording): an oral translation or summary may replace a written translation
    if it does not prejudice the fairness of the proceedings. -/
def oralSummaryAllowed (prejudicesFairness : Bool) : Bool := !prejudicesFairness

/-- Art. 7(1) and (3): interpretation and translation, when owed, are free of charge. -/
theorem interpretation_free_of_charge (a : LanguageAssistance)
    (h : LanguageAssistance.compliant true a = true) : a.feeCents = 0 := by
  simp [LanguageAssistance.compliant] at h
  exact h.2

/-- Art. 7(1): a victim who does not speak the language and asks is owed interpretation at
    police questioning. -/
theorem interpretation_at_interview : interpretationOwed false true .interview = true := by decide

/-- Art. 7(3): a decision ending the proceedings is always essential. -/
theorem decision_ending_essential (b : Bool) : essentialDocument true b = true := by
  simp [essentialDocument]

/-! ## Arts. 8 and 9: support services -/

/-- Art. 8(1) and (5): access to free and confidential victim support, according to the
    victim's needs; before and during the proceedings, and for an appropriate time after them;
    the formal complaint is irrelevant (8(5)). -/
def supportAccess (needs : Bool) (p : Phase) (withinAppropriateTimeAfter : Bool)
    (_complaintMade : Bool) : Bool :=
  needs &&
    match p with
    | .concluded => withinAppropriateTimeAfter
    | .beforeAwareness | .ongoing => true

/-- Art. 9(1): minimum services of victim support. -/
inductive SupportService where
  /-- Art. 9(1)(a): information, advice and support on rights, compensation and the role in the
      proceedings. -/
  | informationAndAdvice
  /-- Art. 9(1)(b): information about or referral to specialist support. -/
  | referral
  /-- Art. 9(1)(c): emotional and, where available, psychological support. -/
  | emotionalSupport
  /-- Art. 9(1)(d): advice on financial and practical issues. -/
  | practicalAdvice
  /-- Art. 9(1)(e): advice on risk and prevention of secondary and repeat victimisation. -/
  | riskAdvice
  deriving DecidableEq, Repr

/-- Art. 9(1): the services required; point (e) unless provided by other services. -/
def requiredServices (riskAdviceProvidedElsewhere : Bool) : List SupportService :=
  [.informationAndAdvice, .referral, .emotionalSupport, .practicalAdvice] ++
    (if riskAdviceProvidedElsewhere then [] else [.riskAdvice])

/-- Art. 9(1): a victim support service offers at least the required services. -/
def art9Compliant (riskAdviceProvidedElsewhere : Bool) (offered : List SupportService) : Bool :=
  (requiredServices riskAdviceProvidedElsewhere).all (fun s => offered.contains s)

/-- Art. 8(5): support does not depend on a formal complaint. -/
theorem support_without_complaint (n : Bool) (p : Phase) (w : Bool) :
    supportAccess n p w false = supportAccess n p w true := rfl

/-- Art. 8(1): a victim in need has support during the proceedings. -/
theorem support_during_proceedings (w c : Bool) : supportAccess true .ongoing w c = true := rfl

/-! ## Arts. 10 and 11: being heard and review of a decision not to prosecute -/

/-- Art. 10(1): victims may be heard and provide evidence; for a child, due account of age and
    maturity must be taken. -/
def hearingCompliant (heardAllowed : Bool) (child accountOfAgeAndMaturity : Bool) : Bool :=
  heardAllowed && (!child || accountOfAgeAndMaturity)

/-- Art. 11: right to a review of a decision not to prosecute. Where the victim's role arises
    only after a decision to prosecute (11(2)), at least victims of serious crimes have it; in
    other systems (11(1)) all victims have it, except where the decision results in an
    out-of-court settlement and national law so provides (11(5), which does not cover 11(2)). -/
def reviewRight (roleOnlyAfterProsecution seriousCrime settlementExcepted : Bool) : Bool :=
  if roleOnlyAfterProsecution then seriousCrime else !settlementExcepted

/-- Art. 11(4): the review of a decision of the highest prosecuting authority, against which
    national law allows no review, may be carried out by that same authority. -/
def sameAuthorityMayReview (highestAuthority noReviewUnderNationalLaw : Bool) : Bool :=
  highestAuthority && noReviewUnderNationalLaw

/-- Art. 11(1): the review right exists in an ordinary case. -/
theorem review_ordinary (s : Bool) : reviewRight false s false = true := by
  cases s <;> rfl

/-- Art. 11(2), counterexample: a victim of a non-serious crime, in a system where the role
    arises after prosecution, has no review right guaranteed by the Directive. -/
theorem no_review_minor_crime_late_role : reviewRight true false false = false := rfl

/-! ## Art. 12: restorative justice -/

/-- Art. 12(1): the conditions of a restorative justice process. -/
structure RestorativeProcess where
  /-- Art. 12(1)(a): in the interest of the victim, subject to safety considerations. -/
  inVictimInterest : Bool
  /-- Art. 12(1)(a): free and informed consent. -/
  consent : Bool
  /-- Art. 12(1)(a): consent withdrawn. -/
  consentWithdrawn : Bool
  /-- Art. 12(1)(b): full and unbiased information given beforehand. -/
  informedBeforehand : Bool
  /-- Art. 12(1)(c): the offender has acknowledged the basic facts. -/
  offenderAcknowledged : Bool
  /-- Art. 12(1)(d): any agreement reached voluntarily. -/
  agreementVoluntary : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1): the process may be used. -/
def RestorativeProcess.permitted (r : RestorativeProcess) : Bool :=
  r.inVictimInterest && r.consent && !r.consentWithdrawn && r.informedBeforehand &&
    r.offenderAcknowledged && r.agreementVoluntary

/-- Art. 12(1)(e): non-public discussions stay confidential unless the parties agree or national
    law requires disclosure for an overriding public interest. -/
def mayDisclose (partiesAgree overridingPublicInterest : Bool) : Bool :=
  partiesAgree || overridingPublicInterest

/-- Art. 12(1)(a): withdrawal of consent ends the process. -/
theorem withdrawal_ends_process (r : RestorativeProcess) (h : r.consentWithdrawn = true) :
    r.permitted = false := by
  simp [RestorativeProcess.permitted, h]

/-- Art. 12(1)(c): without acknowledgement of the basic facts by the offender, no process. -/
theorem no_process_without_acknowledgement (r : RestorativeProcess)
    (h : r.offenderAcknowledged = false) : r.permitted = false := by
  simp [RestorativeProcess.permitted, h]

/-! ## Arts. 13 to 17: participation rights -/

/-- Art. 13 (2012 wording): access to legal aid where the victim is a party to the criminal
    proceedings. -/
def legalAidAccess (partyToProceedings : Bool) : Bool := partyToProceedings

/-- Art. 14: possibility of reimbursement of expenses for victims who actively participate. -/
def reimbursementPossible (activelyParticipates : Bool) : Bool := activelyParticipates

/-- Art. 15: recoverable seized property is returned without delay after a decision of the
    competent authority, unless required for the proceedings. -/
def propertyReturned (decisionTaken recoverable requiredForProceedings : Bool) : Bool :=
  decisionTaken && recoverable && !requiredForProceedings

/-- Art. 16(1) (2012 wording): a decision on compensation by the offender within a reasonable
    time in the criminal proceedings, unless national law provides for another procedure. -/
def compensationDecisionOwed (otherProceedingsUnderNationalLaw : Bool) : Bool :=
  !otherProceedingsUnderNationalLaw

/-- Art. 17(2) (2012 wording): a victim of an offence committed in another Member State may
    complain in the Member State of residence if unable to do so where the offence was
    committed, or, for a serious offence, if unwilling to do so. -/
def mayComplainAtResidence (unableInOffenceState seriousOffence unwilling : Bool) : Bool :=
  unableInOffenceState || (seriousOffence && unwilling)

/-- Art. 17(3): the complaint is transmitted without delay to the State of the offence unless
    the State of the complaint exercised competence. -/
def mustTransmit (competenceExercised : Bool) : Bool := !competenceExercised

/-- Art. 15: property still required as evidence is not returned yet. -/
theorem property_kept_as_evidence (d r : Bool) : propertyReturned d r true = false := by
  simp [propertyReturned]

/-- Art. 17(2), counterexample: an unwilling victim of a non-serious offence, able to complain
    where it was committed, has no right to complain at home. -/
theorem no_home_complaint_minor : mayComplainAtResidence false false true = false := rfl

/-! ## Arts. 19 to 24: protection -/

/-- Art. 19 (2012 wording): contact between victim and offender in court premises is avoided
    where necessary, unless the proceedings require it. -/
def contactAvoided (necessary proceedingsRequireContact : Bool) : Bool :=
  necessary && !proceedingsRequireContact

/-- Art. 20: protection during criminal investigations. -/
structure Investigation where
  /-- Art. 20(a): interview without unjustified delay after the complaint. -/
  interviewWithoutDelay : Bool
  /-- Art. 20(b): number of interviews kept to the strict minimum. -/
  interviewsMinimal : Bool
  /-- Art. 20(c): accompaniment by legal representative and a person of choice refused. -/
  accompanimentRefused : Bool
  /-- Art. 20(c): a reasoned decision to the contrary exists. -/
  reasonedDecision : Bool
  /-- Art. 20(d): medical examinations kept to the strict minimum. -/
  medicalMinimal : Bool
  deriving DecidableEq, Repr

/-- Art. 20: the investigation is compliant. -/
def Investigation.compliant (i : Investigation) : Bool :=
  i.interviewWithoutDelay && i.interviewsMinimal && (!i.accompanimentRefused || i.reasonedDecision)
    && i.medicalMinimal

/-- Art. 22(1) and (4): the victim has specific protection needs. Child victims are presumed to
    have them (22(4)); other victims have them if the individual assessment of 22(1) to (3)
    finds them. -/
def specificProtectionNeeds (child assessedNeeds : Bool) : Bool := child || assessedNeeds

/-- Art. 22(1) and (4): every victim, children included, receives an individual assessment
    (for children, to decide which special measures apply). -/
def assessmentRequired (_child : Bool) : Bool := true

/-- Art. 22(4) and (6), Art. 23(1): a special measure applies where the victim has specific
    protection needs, the assessment identified the measure, the victim does not decline it,
    and no operational or practical constraint or urgent need to interview prevents it. -/
def specialMeasureApplies (needs identified victimDeclines constraints urgentInterview : Bool) :
    Bool :=
  needs && identified && !victimDeclines && !constraints && !urgentInterview

/-- Art. 23(2)(d): an interviewer of the same sex for victims of sexual violence, gender-based
    violence or violence in close relationships, if the victim so wishes, unless a prosecutor or
    judge conducts the interview or the proceedings would be prejudiced. -/
def sameSexInterviewer (qualifyingViolence wishes byProsecutorOrJudge prejudice : Bool) : Bool :=
  qualifyingViolence && wishes && !byProsecutorOrJudge && !prejudice

/-- Art. 24(1)(b): a special representative is appointed where the holders of parental
    responsibility are precluded by a conflict of interest, or where the child is unaccompanied
    or separated from the family. -/
def specialRepresentative (child conflictOfInterest unaccompanied : Bool) : Bool :=
  child && (conflictOfInterest || unaccompanied)

/-- Art. 24(1)(c): a child with a right to a lawyer has legal advice and representation in its
    own name where there is or could be a conflict of interest with the parents. -/
def ownLegalRepresentation (child rightToLawyer conflictPossible : Bool) : Bool :=
  child && rightToLawyer && conflictPossible

/-- Art. 22(4): a child victim is presumed to have specific protection needs. -/
theorem child_presumed_specific_needs (age : Nat) (h : age < 18) (assessed : Bool) :
    specificProtectionNeeds (isChild age) assessed = true := by
  simp [specificProtectionNeeds, isChild, h]

/-- Arts. 22(4) and 24(2): a victim of uncertain age believed to be a child is presumed to have
    specific protection needs. -/
theorem uncertain_age_presumed_needs (assessed : Bool) :
    specificProtectionNeeds (presumedChild none true) assessed = true := rfl

/-- Art. 22(4), counterexample: the presumption of needs does not make special measures
    automatic; a child who declines a measure (22(6)) does not receive it. -/
theorem presumption_not_automatic_measure :
    specificProtectionNeeds true false = true ∧
    specialMeasureApplies (specificProtectionNeeds true false) true true false false = false :=
  ⟨rfl, rfl⟩

/-- Art. 23(1): an urgent need to interview prevails over a special measure. -/
theorem urgent_interview_prevails (n i d c : Bool) : specialMeasureApplies n i d c true = false := by
  simp [specialMeasureApplies]

/-- Art. 22(1), counterexample: an adult whose assessment finds no needs has none. -/
theorem adult_without_assessed_needs : specificProtectionNeeds (isChild 30) false = false := by
  decide

/-- Non-vacuity for Arts. 2, 22(4) and 24(1)(b): a child victim of a parent, whose parents are in conflict of interest, gets a
    special representative and a protective measure. -/
theorem nonvacuous_child_protection :
    isVictim ⟨true, true, none, false⟩ = true ∧
    specialRepresentative (isChild 9) true false = true ∧
    specialMeasureApplies (specificProtectionNeeds (isChild 9) false) true false false false = true :=
  by decide

end EuLaw.CriminalProcedure.VictimsRights
