import EuLawLean.Time.Calendar

/-!
# Directive (EU) 2016/343: presumption of innocence and right to be present at the trial

Source: Directive (EU) 2016/343 of the European Parliament and of the Council of 9 March 2016 on
the strengthening of certain aspects of the presumption of innocence and of the right to be
present at the trial in criminal proceedings, OJ L 65, 11.3.2016, p. 1, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32016L0343>), ELI
<http://data.europa.eu/eli/dir/2016/343/oj>.

## Legal status on 11 December 2026

In force. The Directive has never been amended or consolidated: the text used is the original
(CELLAR version `32016L0343`, 16 articles). It is a minimum-harmonisation Directive (Art. 1).
The United Kingdom and Ireland (Protocol No 21) and Denmark (Protocol No 22) did not take part in
its adoption and are not bound by it (recitals 47 and 48 of the preamble); the United Kingdom is
no longer a Member State, so only Ireland and Denmark remain relevant (`State.bound`). Ireland
may opt in later under Art. 4 of Protocol No 21; no such notification is modelled.

## What is modelled

* Arts. 1 and 2: scope. Natural persons who are suspects or accused persons in criminal
  proceedings, at all stages from the moment of suspicion or accusation until the decision on
  the final determination of guilt has become definitive (`inScope`).
* Art. 3: presumption of innocence until proved guilty according to law (`presumedInnocent`).
* Art. 4: public statements of public authorities and judicial decisions other than on guilt may
  not refer to the person as guilty; acts of the prosecution aiming to prove guilt and
  preliminary decisions of a procedural nature are outside the rule (4(1)); remedies (4(2));
  dissemination of information where strictly necessary for the investigation or the public
  interest (4(3)).
* Art. 5: no presentation as guilty in court or in public through physical restraint, except
  restraint required for case-specific reasons of security, absconding or contact with third
  persons.
* Art. 6: burden of proof on the prosecution (6(1)); doubt benefits the person (6(2)).
* Art. 7: right to remain silent (7(1)), right not to incriminate oneself (7(2)), lawful
  compulsory evidence independent of the will (7(3)), cooperative behaviour in sentencing
  (7(4)), no use of silence as evidence of guilt (7(5)), written minor-offence proceedings (7(6)).
* Art. 8: right to be present (8(1)); trial in absentia only if informed in due time of the trial
  and the consequences of non-appearance, or represented by a mandated lawyer (8(2));
  enforcement (8(3)); person who cannot be located (8(4)); temporary exclusion (8(5)).
* Art. 9: right to a new trial where not present and the Art. 8(2) conditions were not met.
* Art. 10: effective remedy (10(1)), fairness of the assessment of evidence obtained in breach of
  the right to silence or not to incriminate oneself (10(2)).
* Arts. 11, 12, 14, 15 and 16: data collection (1 April 2020 and every three years), Commission
  report (1 April 2021), transposition (1 April 2018), entry into force (twentieth day after
  publication), addressees.

## Assumptions

* "Proved guilty according to law" (Arts. 3, 4(1)) is a flag supplied by the caller. The
  Directive does not say whether a first-instance conviction suffices: this is left to national
  law. After the decision has become definitive the Directive no longer applies (Art. 2).
* Art. 7(5) "shall not be used against them" is read as also excluding aggravation of the
  sentence because of silence (`Sentencing.silenceAggravated`).
* Art. 8(2)(a) requires both being informed of the trial in due time and being informed of the
  consequences of non-appearance. Art. 8(2)(b) requires information about the trial and a
  mandated lawyer (appointed by the person or by the State); "in due time" is not repeated in (b).
* Whether reasonable efforts to locate a person were made (Art. 8(4)) is a fact supplied by the
  caller (`Trial.cannotBeLocated`).

Art. 13 (non-regression) is modelled on an ordinal level of protection (`appliedLevel`).

Not modelled: the admissibility rules of national law
(Art. 10(2) leaves them untouched), the content of national remedies, and the case law of the
Court of Justice (no judgment was read for this module, so none is cited).
-/

namespace EuLaw.CriminalProcedure.PresumptionOfInnocence

open EuLaw.Time

/-! ## Key dates and addressees (Arts. 11, 12, 14, 15, 16) -/

/-- Art. 15: publication in the Official Journal (OJ L 65, 11.3.2016). -/
def publication : Date := ⟨2016, 3, 11⟩

/-- Art. 15: entry into force on the twentieth day following publication (31 March 2016). -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 14(1): transposition deadline, 1 April 2018. -/
def transpositionDeadline : Date := ⟨2018, 4, 1⟩

/-- Art. 11: the `n`-th data submission to the Commission (n = 0 is 1 April 2020, then every
    three years). -/
def dataCollectionDue (n : Nat) : Date := ⟨2020 + 3 * n, 4, 1⟩

/-- Art. 12: the Commission report to the Parliament and the Council, 1 April 2021. -/
def commissionReportDue : Date := ⟨2021, 4, 1⟩

/-- Arts. 14 and 16 with the recitals on Protocols No 21 and No 22: the States considered. -/
inductive State where
  /-- Denmark (Protocol No 22). -/
  | denmark
  /-- Ireland (Protocol No 21). -/
  | ireland
  /-- Any other Member State. -/
  | otherMemberState
  deriving DecidableEq, Repr

/-- Art. 16 (addressees) and the recitals on Protocols No 21 and No 22: the Directive binds all
    Member States except Denmark and Ireland. -/
def State.bound : State → Bool
  | .denmark => false
  | .ireland => false
  | .otherMemberState => true

/-- Art. 15 and Art. 14(1): entry into force precedes the transposition deadline. -/
theorem entryIntoForce_before_transposition : entryIntoForce < transpositionDeadline := by
  decide

/-- Art. 11: data submissions are three years apart. -/
theorem dataCollectionDue_step (n : Nat) :
    (dataCollectionDue (n + 1)).year = (dataCollectionDue n).year + 3 := by
  simp only [dataCollectionDue]
  omega

/-! ## Scope (Arts. 1 and 2) -/

/-- Art. 2: the stage of the criminal proceedings relative to the person. -/
inductive Stage where
  /-- Before the person is suspected or accused of an offence. -/
  | notYetSuspected
  /-- From suspicion or accusation until the decision on the final determination is definitive
      (investigation, trial and appeals). -/
  | suspectedOrAccused
  /-- The decision on the final determination of guilt has become definitive. -/
  | decisionDefinitive
  deriving DecidableEq, Repr

/-- Art. 2: a person, as relevant for the scope. -/
structure Person where
  /-- Art. 2: the Directive applies to natural persons only. -/
  natural : Bool
  /-- Art. 2: the proceedings are criminal proceedings. -/
  criminalProceedings : Bool
  /-- Art. 2: the stage of the proceedings. -/
  stage : Stage

/-- Art. 2: the Directive applies to natural persons who are suspects or accused persons in
    criminal proceedings, at all stages from suspicion or accusation until the decision on
    final determination has become definitive. -/
def inScope (p : Person) : Bool :=
  p.natural && p.criminalProceedings && p.stage == Stage.suspectedOrAccused

/-- Art. 2: legal persons are never within the scope. -/
theorem legalPerson_not_in_scope (p : Person) (h : p.natural = false) : inScope p = false := by
  simp [inScope, h]

/-- Art. 2: before suspicion and after the definitive decision the Directive does not apply. -/
theorem outside_stage_not_in_scope (p : Person) (h : p.stage ≠ Stage.suspectedOrAccused) :
    inScope p = false := by
  simp [inScope, h]

/-! ## Presumption of innocence (Art. 3) -/

/-- Art. 3: suspects and accused persons are presumed innocent until proved guilty according to
    law. The second argument says whether guilt has been proved according to law. -/
def presumedInnocent (p : Person) (provedGuiltyAccordingToLaw : Bool) : Bool :=
  inScope p && !provedGuiltyAccordingToLaw

/-- Art. 3: a person proved guilty according to law is no longer presumed innocent. -/
theorem not_presumed_innocent_if_proved (p : Person) : presumedInnocent p true = false := by
  simp [presumedInnocent]

/-! ## Public references to guilt (Art. 4) -/

/-- Art. 4(1): who or what makes a reference. -/
inductive Source where
  /-- A public statement made by a public authority. -/
  | publicAuthorityStatement
  /-- A judicial decision on guilt. -/
  | judicialDecisionOnGuilt
  /-- A judicial decision other than on guilt. -/
  | otherJudicialDecision
  /-- An act of the prosecution which aims to prove the guilt of the person. -/
  | prosecutionActToProveGuilt
  /-- A preliminary decision of a procedural nature based on suspicion or incriminating
      evidence. -/
  | preliminaryProceduralDecision
  /-- Anyone else (private person, media): outside Art. 4. -/
  | otherPerson
  deriving DecidableEq, Repr

/-- Art. 4(1): sources bound by the obligation not to refer to the person as guilty, namely
    public statements by public authorities and judicial decisions other than on guilt. The
    prosecution acts aiming to prove guilt and preliminary procedural decisions are expressly
    left aside. -/
def Source.restricted : Source → Bool
  | .publicAuthorityStatement => true
  | .otherJudicialDecision => true
  | .judicialDecisionOnGuilt => false
  | .prosecutionActToProveGuilt => false
  | .preliminaryProceduralDecision => false
  | .otherPerson => false

/-- Art. 4(1) and (3): a statement or decision. -/
structure Statement where
  /-- Art. 4(1): its source. -/
  source : Source
  /-- Art. 4(1): it refers to the person as being guilty. -/
  refersToGuilt : Bool
  /-- Art. 4(3): disclosure of information on the proceedings is strictly necessary. -/
  strictlyNecessaryDisclosure : Bool

/-- Art. 4(1): a breach of the obligation not to refer to the person as guilty, while guilt has
    not been proved according to law. -/
def breachesArt4 (s : Statement) (provedGuilty : Bool) : Bool :=
  s.source.restricted && s.refersToGuilt && !provedGuilty

/-- Art. 4(3): public authorities may publicly disseminate information on the proceedings where
    strictly necessary for reasons relating to the criminal investigation or to the public
    interest. -/
def disseminationPermitted (strictlyNecessary forInvestigation forPublicInterest : Bool) : Bool :=
  strictlyNecessary && (forInvestigation || forPublicInterest)

/-- Art. 4(3): the dissemination exception does not authorise a reference to guilt: whether
    Art. 4(1) is breached does not depend on the "strictly necessary" flag. -/
theorem art4_3_not_a_licence_to_call_guilty (s : Statement) (b provedGuilty : Bool) :
    breachesArt4 { s with strictlyNecessaryDisclosure := b } provedGuilty
      = breachesArt4 s provedGuilty := by
  rfl

/-- Art. 4(1): an authority statement calling an unproven suspect guilty is a breach. -/
theorem authority_guilt_statement_breaches (s : Statement)
    (h1 : s.source = Source.publicAuthorityStatement) (h2 : s.refersToGuilt = true) :
    breachesArt4 s false = true := by
  simp [breachesArt4, Source.restricted, h1, h2]

/-- Art. 4(1): once guilt has been proved according to law there is no breach. -/
theorem no_breach_after_proof (s : Statement) : breachesArt4 s true = false := by
  simp [breachesArt4]

/-- Art. 4(1), first sentence, last part: acts of the prosecution aiming to prove guilt and
    preliminary procedural decisions never breach Art. 4. -/
theorem prosecution_acts_not_restricted (s : Statement)
    (h : s.source = Source.prosecutionActToProveGuilt ∨
         s.source = Source.preliminaryProceduralDecision) (provedGuilty : Bool) :
    breachesArt4 s provedGuilty = false := by
  rcases h with h | h <;> simp [breachesArt4, Source.restricted, h]

/-! ## Presentation of suspects (Art. 5) -/

/-- Art. 5(2): the reasons for which restraint may be applied. -/
inductive RestraintReason where
  /-- Case-specific security reasons. -/
  | security
  /-- Case-specific reasons relating to the prevention of absconding. -/
  | absconding
  /-- Case-specific reasons relating to the prevention of contact with third persons. -/
  | contactWithThirdPersons
  /-- A general or routine practice, not case-specific. -/
  | routinePractice
  deriving DecidableEq, Repr

/-- Art. 5(2): only case-specific reasons relating to security, absconding or contact with third
    persons qualify. -/
def RestraintReason.caseSpecific : RestraintReason → Bool
  | .security => true
  | .absconding => true
  | .contactWithThirdPersons => true
  | .routinePractice => false

/-- Art. 5: a person shown in court or in public. -/
structure Presentation where
  /-- Art. 5(1): shown in court or in public. -/
  inCourtOrPublic : Bool
  /-- Art. 5(1): physical restraint (handcuffs, glass box, cage, leg irons) is used. -/
  restrained : Bool
  /-- Art. 5(2): the reason given for the restraint, if any. -/
  reason : Option RestraintReason

/-- Art. 5(1) and (2): presenting the person in court or in public in physical restraint, with no
    case-specific security, absconding or contact reason, is a breach. -/
def breachesArt5 (p : Presentation) : Bool :=
  p.inCourtOrPublic && p.restrained && !(p.reason.any RestraintReason.caseSpecific)

/-- Art. 5(1): restraint without any reason is a breach when shown in public. -/
theorem restraint_without_reason_breaches :
    breachesArt5 ⟨true, true, none⟩ = true := by
  decide

/-- Art. 5(2): restraint with a case-specific reason is not a breach. -/
theorem restraint_with_case_specific_reason_ok (p : Presentation) (r : RestraintReason)
    (h : p.reason = some r) (hr : r.caseSpecific = true) : breachesArt5 p = false := by
  simp [breachesArt5, h, hr]

/-- Art. 5(2): a routine practice is not a case-specific reason. -/
theorem routine_restraint_breaches :
    breachesArt5 ⟨true, true, some .routinePractice⟩ = true := by
  decide

/-- Art. 5(1): without restraint there is no breach. -/
theorem no_restraint_no_breach (p : Presentation) (h : p.restrained = false) :
    breachesArt5 p = false := by
  simp [breachesArt5, h]

/-! ## Burden of proof (Art. 6) -/

/-- Art. 6(1): the parties to the proceedings. -/
inductive Party where
  /-- The prosecution. -/
  | prosecution
  /-- The defence. -/
  | defence
  deriving DecidableEq, Repr

/-- Art. 6(1): the burden of proof for establishing guilt is on the prosecution. The duty of the
    court to seek inculpatory and exculpatory evidence and the right of the defence to submit
    evidence are left untouched. -/
def burdenOfProof : Party := Party.prosecution

/-- Art. 6(2): guilt may be held established only if the prosecution proved it and no doubt as
    to guilt remains. -/
def mayConvict (prosecutionProved doubtRemains : Bool) : Bool :=
  prosecutionProved && !doubtRemains

/-- Art. 6(2): any doubt benefits the suspect or accused person: no conviction. -/
theorem doubt_benefits_suspect (proved : Bool) : mayConvict proved true = false := by
  simp [mayConvict]

/-- Art. 6(1): where the prosecution has not proved guilt, there is no conviction. -/
theorem no_conviction_without_proof (doubt : Bool) : mayConvict false doubt = false := by
  simp [mayConvict]

/-! ## Right to remain silent and not to incriminate oneself (Art. 7) -/

/-- Art. 7(3) and (5): the kinds of material that a court may meet. -/
inductive EvidenceKind where
  /-- The person exercised the right to remain silent. -/
  | silence
  /-- The person exercised the right not to incriminate himself or herself. -/
  | refusalToIncriminate
  /-- A voluntary statement. -/
  | voluntaryStatement
  /-- Material evidence gathered lawfully with powers of compulsion and existing independently
      of the will of the person (Art. 7(3)), for example documents or samples. -/
  | independentMaterial
  deriving DecidableEq, Repr

/-- Art. 7(5): the exercise of the right to remain silent or not to incriminate oneself shall
    not be considered to be evidence of guilt. -/
def EvidenceKind.countsAsEvidenceOfGuilt : EvidenceKind → Bool
  | .silence => false
  | .refusalToIncriminate => false
  | .voluntaryStatement => true
  | .independentMaterial => true

/-- Art. 7(5): the items on which a finding of guilt may be based. -/
def usableItems (l : List EvidenceKind) : List EvidenceKind :=
  l.filter EvidenceKind.countsAsEvidenceOfGuilt

/-- Art. 7(5): silence is never among the usable evidence of guilt. -/
theorem silence_never_evidence (l : List EvidenceKind) :
    EvidenceKind.silence ∉ usableItems l := by
  simp [usableItems, List.mem_filter, EvidenceKind.countsAsEvidenceOfGuilt]

/-- Art. 7(5): refusing to incriminate oneself is never evidence of guilt either. -/
theorem refusal_never_evidence (l : List EvidenceKind) :
    EvidenceKind.refusalToIncriminate ∉ usableItems l := by
  simp [usableItems, List.mem_filter, EvidenceKind.countsAsEvidenceOfGuilt]

/-- Art. 7(3): the right not to incriminate oneself does not prevent gathering, by lawful powers
    of compulsion, evidence which exists independently of the will of the person. -/
def compulsoryGatheringPermitted (lawfulPowerOfCompulsion independentOfWill : Bool) : Bool :=
  lawfulPowerOfCompulsion && independentOfWill

/-- Art. 7(6): for minor offences, proceedings (or stages) may be in writing or without
    questioning the person, provided this complies with the right to a fair trial. -/
def writtenProceedingsPermitted (minorOffence fairTrialRespected : Bool) : Bool :=
  minorOffence && fairTrialRespected

/-- Art. 7(4) and (5): what a judgment did with the person's conduct in the proceedings. -/
structure Sentencing where
  /-- Art. 7(5): silence or refusal to incriminate was used as evidence of guilt. -/
  silenceUsedAsEvidence : Bool
  /-- Art. 7(5): the sentence was increased because of silence. -/
  silenceAggravated : Bool
  /-- Art. 7(4): reduction granted for cooperative behaviour (units of the national scale,
      0 if none). -/
  cooperationReduction : Nat
  /-- Art. 7(4): national law allows judicial authorities to take cooperation into account. -/
  nationalLawAllowsCooperation : Bool

/-- Arts. 7(4) and 7(5): silence is not used against the person, and a reduction for cooperative
    behaviour is granted only if national law allows it (Member States "may" allow it). -/
def art7Compliant (j : Sentencing) : Bool :=
  !j.silenceUsedAsEvidence && !j.silenceAggravated &&
    (j.cooperationReduction == 0 || j.nationalLawAllowsCooperation)

/-- Art. 7(4): a sentencing benefit for cooperative behaviour is compatible with the Directive
    (counterexample to the natural claim that sentencing may never depend on the conduct of the
    person in the proceedings). -/
theorem cooperation_benefit_allowed :
    ∃ j : Sentencing, j.cooperationReduction > 0 ∧ art7Compliant j = true :=
  ⟨⟨false, false, 6, true⟩, by decide, by decide⟩

/-- Art. 7(5): using silence as evidence is a breach whatever else the judgment contains. -/
theorem silence_as_evidence_breaches (j : Sentencing) (h : j.silenceUsedAsEvidence = true) :
    art7Compliant j = false := by
  simp [art7Compliant, h]

/-- Art. 7(5): a sentence increased because of silence is a breach. -/
theorem silence_aggravation_breaches (j : Sentencing) (h : j.silenceAggravated = true) :
    art7Compliant j = false := by
  simp [art7Compliant, h]

/-- Art. 7(4): the benefit is optional for Member States; without a national rule it is not
    compliant to grant it (the Directive "may allow" but does not require it). -/
theorem cooperation_benefit_needs_national_rule (j : Sentencing)
    (h : j.cooperationReduction > 0) (hn : j.nationalLawAllowsCooperation = false) :
    art7Compliant j = false := by
  have : (j.cooperationReduction == 0) = false := by
    simp only [beq_eq_false_iff_ne, ne_eq]; omega
  simp [art7Compliant, this, hn]

/-! ## Right to be present at the trial (Arts. 8 and 9) -/

/-- Art. 8: the facts of a trial relevant for the person's presence. -/
structure Trial where
  /-- Art. 8(1): the person was present. -/
  present : Bool
  /-- Art. 8(2): national law provides that a trial may be held in absence. -/
  nationalLawAllowsAbsentia : Bool
  /-- Art. 8(2): the person was informed of the trial. -/
  informedOfTrial : Bool
  /-- Art. 8(2)(a): information was given in due time. -/
  informedInDueTime : Bool
  /-- Art. 8(2)(a): the person was informed of the consequences of non-appearance. -/
  informedOfConsequences : Bool
  /-- Art. 8(2)(b): a lawyer mandated by the person or appointed by the State represented the
      person. -/
  mandatedLawyer : Bool
  /-- Art. 8(4): the person cannot be located despite reasonable efforts. -/
  cannotBeLocated : Bool

/-- Art. 8(2)(a): informed, in due time, of the trial and of the consequences of non-appearance. -/
def Trial.condA (t : Trial) : Bool :=
  t.informedOfTrial && t.informedInDueTime && t.informedOfConsequences

/-- Art. 8(2)(b): informed of the trial and represented by a mandated lawyer. -/
def Trial.condB (t : Trial) : Bool :=
  t.informedOfTrial && t.mandatedLawyer

/-- Art. 8(2): the conditions for a trial in absence, (a) or (b). -/
def Trial.conditionsMet (t : Trial) : Bool := t.condA || t.condB

/-- Art. 8(2) and (4): a trial in absence may be held if national law provides for it and either
    the Art. 8(2) conditions are met or the person cannot be located despite reasonable
    efforts. -/
def Trial.mayProceedInAbsence (t : Trial) : Bool :=
  t.nationalLawAllowsAbsentia && (t.conditionsMet || t.cannotBeLocated)

/-- Art. 8(3) and (4): a decision taken in the absence of the person may be enforced if it was
    taken in accordance with Art. 8(2), or under Art. 8(4). A person present is not concerned. -/
def Trial.decisionEnforceable (t : Trial) : Bool :=
  t.present || t.mayProceedInAbsence

/-- Art. 9: where the person was not present and the Art. 8(2) conditions were not met, the
    person has the right to a new trial or to another legal remedy allowing a fresh
    determination of the merits, including new evidence, which may lead to reversal. -/
def Trial.entitledToNewTrial (t : Trial) : Bool :=
  !t.present && !t.conditionsMet

/-- Art. 8(4), last sentence: a person who could not be located and is later informed of the
    decision must be told of the possibility to challenge it and of the right to a new trial. -/
def Trial.mustBeInformedOfRemedy (t : Trial) : Bool :=
  !t.present && !t.conditionsMet && t.cannotBeLocated && t.nationalLawAllowsAbsentia

/-- Art. 8(5): temporary exclusion from the trial, where necessary for the proper conduct of the
    proceedings and provided that the rights of the defence are complied with. -/
def temporaryExclusionPermitted (necessaryForProperConduct rightsOfDefenceComplied : Bool) :
    Bool :=
  necessaryForProperConduct && rightsOfDefenceComplied

/-- Arts. 8(2) and 9: a decision in absence without the Art. 8(2) conditions entitles the person
    to a new trial or another remedy. -/
theorem absentia_without_conditions_new_trial (t : Trial) (hp : t.present = false)
    (hc : t.conditionsMet = false) : t.entitledToNewTrial = true := by
  simp [Trial.entitledToNewTrial, hp, hc]

/-- Art. 9: when the Art. 8(2) conditions were met, there is no Art. 9 right to a new trial. -/
theorem conditions_met_no_new_trial (t : Trial) (hc : t.conditionsMet = true) :
    t.entitledToNewTrial = false := by
  simp [Trial.entitledToNewTrial, hc]

/-- Art. 9: a person who was present has no Art. 9 right to a new trial. -/
theorem present_no_new_trial (t : Trial) (hp : t.present = true) :
    t.entitledToNewTrial = false := by
  simp [Trial.entitledToNewTrial, hp]

/-- Arts. 8(4) and 9: if a trial in absence took place although the Art. 8(2) conditions were
    not met, it can only have been under Art. 8(4) (person not located), and the person is
    entitled to a new trial and must be informed of the remedy. -/
theorem absentia_without_conditions_is_art8_4 (t : Trial) (hp : t.present = false)
    (hm : t.mayProceedInAbsence = true) (hc : t.conditionsMet = false) :
    t.cannotBeLocated = true ∧ t.entitledToNewTrial = true ∧ t.mustBeInformedOfRemedy = true := by
  simp only [Trial.mayProceedInAbsence, hc, Bool.false_or, Bool.and_eq_true] at hm
  simp [Trial.entitledToNewTrial, Trial.mustBeInformedOfRemedy, hp, hc, hm.1, hm.2]

/-- Art. 8(2): a trial in absence with neither (a) nor (b) satisfied, and where the person could
    be located, may not be held. -/
theorem no_absentia_without_conditions (t : Trial) (hc : t.conditionsMet = false)
    (hl : t.cannotBeLocated = false) : t.mayProceedInAbsence = false := by
  simp [Trial.mayProceedInAbsence, hc, hl]

/-- Art. 8(2)(b): the conditions of point (b) can be met without the person ever being informed
    of the consequences of non-appearance. -/
theorem lawyer_route_without_consequences_info :
    ∃ t : Trial, t.condB = true ∧ t.condA = false ∧ t.conditionsMet = true :=
  ⟨⟨false, true, true, false, false, true, false⟩, by decide, by decide, by decide⟩

/-! ## Remedies (Art. 10) -/

/-- Art. 10(1): the rights whose breach calls for an effective remedy. -/
inductive Right where
  /-- Art. 4: not to be referred to as guilty. -/
  | noGuiltReference
  /-- Art. 5: not to be presented as guilty through restraint. -/
  | noRestraintPresentation
  /-- Art. 7: silence and not to incriminate oneself. -/
  | silence
  /-- Art. 9: a new trial. -/
  | newTrial
  deriving DecidableEq, Repr

/-- Arts. 4 to 10: the facts of proceedings checked for breaches. -/
structure Proceedings where
  /-- Art. 2: the person. -/
  person : Person
  /-- Art. 4(1): guilt has been proved according to law. -/
  provedGuilty : Bool
  /-- Art. 4: statements and decisions made. -/
  statements : List Statement
  /-- Art. 5: presentations in court or in public. -/
  presentations : List Presentation
  /-- Art. 7: the judgment. -/
  sentencing : Sentencing
  /-- Arts. 8 and 9: the trial. -/
  trial : Trial
  /-- Art. 9: a new trial or other remedy was granted to the person. -/
  newTrialGranted : Bool

/-- Arts. 4, 5, 7 and 9: the rights breached in the proceedings. -/
def breaches (c : Proceedings) : List Right :=
  (if c.statements.any (breachesArt4 · c.provedGuilty) then [Right.noGuiltReference] else []) ++
  (if c.presentations.any breachesArt5 then [Right.noRestraintPresentation] else []) ++
  (if art7Compliant c.sentencing then [] else [Right.silence]) ++
  (if c.trial.entitledToNewTrial && !c.newTrialGranted then [Right.newTrial] else [])

/-- Art. 10(1): an effective remedy is due if some right under the Directive was breached. -/
def remedyDue (c : Proceedings) : Bool := !(breaches c).isEmpty

/-- Art. 10(2): in the assessment of statements or of evidence obtained in breach of the right
    to remain silent or not to incriminate oneself, the rights of the defence and the fairness of
    the proceedings must be respected (admissibility is left to national law). -/
def fairAssessment (obtainedInBreach rightsOfDefence fairness : Bool) : Bool :=
  !obtainedInBreach || (rightsOfDefence && fairness)

/-- Art. 10(1): proceedings without any breach give rise to no remedy under the Directive. -/
theorem no_breach_no_remedy (c : Proceedings) (h : breaches c = []) : remedyDue c = false := by
  simp [remedyDue, h]

/-- Art. 10(1) with Art. 9: if the person is entitled to a new trial and none was granted, a
    remedy is due. -/
theorem missing_new_trial_needs_remedy (c : Proceedings) (h1 : c.trial.entitledToNewTrial = true)
    (h2 : c.newTrialGranted = false) : remedyDue c = true := by
  have : Right.newTrial ∈ breaches c := by
    simp [breaches, h1, h2]
  cases hb : breaches c with
  | nil => simp [hb] at this
  | cons x xs => simp [remedyDue, hb]

/-- Arts. 2, 3 and 10, non-vacuity of the general theorems: a person within the scope, presumed innocent, and
    proceedings in which every right is respected, with no remedy due. -/
theorem compliant_proceedings_exist :
    ∃ c : Proceedings, inScope c.person = true ∧ presumedInnocent c.person c.provedGuilty = true ∧
      remedyDue c = false :=
  ⟨⟨⟨true, true, .suspectedOrAccused⟩, false,
    [⟨.publicAuthorityStatement, false, true⟩],
    [⟨true, true, some .security⟩],
    ⟨false, false, 0, false⟩,
    ⟨true, true, true, true, true, false, false⟩, false⟩,
    by decide, by decide, by decide⟩

/-! ## Art. 13: non-regression -/

/-- Art. 13: the sources whose rights and procedural safeguards the Directive does not limit. -/
inductive HigherSource where
  | charter
  | echr
  | internationalLaw
  | nationalLaw
  deriving DecidableEq, Repr

/-- Art. 13: the level of protection a suspect or accused person enjoys, on an ordinal scale:
    the level the Directive requires, raised by any higher level ensured by the Charter, the
    ECHR, other international law or national law. Nothing in the Directive lowers it. -/
def appliedLevel (directive : Nat) (higher : List (HigherSource × Nat)) : Nat :=
  higher.foldl (fun acc p => max acc p.2) directive

private theorem foldl_max_ge (l : List (HigherSource × Nat)) (n : Nat) :
    n ≤ l.foldl (fun acc p => max acc p.2) n := by
  induction l generalizing n with
  | nil => exact Nat.le_refl n
  | cons p t ih => exact Nat.le_trans (Nat.le_max_left n p.2) (ih (max n p.2))

private theorem foldl_max_mem (l : List (HigherSource × Nat)) (n : Nat) (p : HigherSource × Nat)
    (h : p ∈ l) : p.2 ≤ l.foldl (fun acc p => max acc p.2) n := by
  induction l generalizing n with
  | nil => cases h
  | cons q t ih =>
    cases h with
    | head => exact Nat.le_trans (Nat.le_max_right n p.2) (foldl_max_ge t (max n p.2))
    | tail _ h' => exact ih (max n q.2) h'

/-- Art. 13: the Directive's own level is always ensured. -/
theorem directive_level_ensured (d : Nat) (l : List (HigherSource × Nat)) :
    d ≤ appliedLevel d l :=
  foldl_max_ge l d

/-- Art. 13: the Directive is never construed as limiting a higher level ensured by another
    source. -/
theorem higher_level_not_limited (d : Nat) (l : List (HigherSource × Nat))
    (p : HigherSource × Nat) (h : p ∈ l) : p.2 ≤ appliedLevel d l :=
  foldl_max_mem l d p h

/-- Art. 13, non-vacuity: national law at level 3 above a Directive level of 2 prevails. -/
theorem national_law_prevails : appliedLevel 2 [(.nationalLaw, 3)] = 3 := by decide

end EuLaw.CriminalProcedure.PresumptionOfInnocence
