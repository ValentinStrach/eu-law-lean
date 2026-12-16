import EuLawLean.CivilJustice.Jurisdiction
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive (EU) 2024/1069 (Anti-SLAPP Directive)

Directive (EU) 2024/1069 of the European Parliament and of the Council of 11 April 2024 on
protecting persons who engage in public participation from manifestly unfounded claims or abusive
court proceedings ("Strategic lawsuits against public participation") (OJ L, 2024/1069,
16.4.2024).

ELI: <http://data.europa.eu/eli/dir/2024/1069/oj>. Version used: original text (CELEX
32024L1069), retrieved from CELLAR on 11 December 2026. CELLAR records no amending act and no
corrigendum, and links no judgment of the Court of Justice to the Directive. Recitals 19, 29, 30,
37, 39, 40, 43, 44, 53 and 54 were read for the readings below. Pending proposals were not checked
against their text; none is modelled.

Domicile (Art. 5(2)) reuses the Brussels Ia model `EuLaw.CivilJustice.BrusselsIa.Person`
(Arts. 62 and 63 of Regulation (EU) No 1215/2012).

## Checked figures and rules

* Art. 1: safeguards against manifestly unfounded claims and abusive court proceedings in civil
  matters with cross-border implications brought against persons on account of their engagement
  in public participation.
* Art. 2: civil or commercial matters, including interim and precautionary measures and
  counteractions, whatever the nature of the court; not revenue, customs or administrative
  matters, acta iure imperii, criminal matters or arbitration.
* Art. 3: minimum harmonisation; implementation is no ground for reducing existing safeguards.
* Art. 4(1) and (2): public participation is a statement or activity in the exercise of the
  freedom of expression and information, of the arts and sciences, or of assembly and
  association, concerning a matter of public interest; the areas (a) to (e) are examples
  ("such as").
* Art. 4(3): abusive proceedings are not brought to genuinely assert a right, have as their main
  purpose the prevention, restriction or penalisation of public participation and pursue
  unfounded claims; the imbalance of power ("frequently") and indications (a) to (d) are not
  conditions.
* Art. 5: a matter has cross-border implications unless both parties are domiciled in the
  Member State of the court seised and all other relevant elements are located only there;
  domicile under Regulation (EU) No 1215/2012.
* Art. 6: the defendant can apply for security, early dismissal and remedies; Member States may
  allow the court to act ex officio for Chapters III and IV only.
* Art. 7: applications for security and early dismissal are treated in an accelerated manner;
  applications for remedies may also be, where possible.
* Art. 8: amendments to or withdrawal of the claims do not affect the application for remedies.
* Art. 9: entities with a legitimate interest may support the defendant, with the defendant's
  approval, or provide information.
* Art. 10: security for the estimated costs of the proceedings, which may include the
  defendant's costs of legal representation and, if national law so provides, damages.
* Art. 11: early dismissal of manifestly unfounded claims after appropriate examination.
* Art. 12: burden of proof on the claimant; where the defendant applied for early dismissal the
  claimant must substantiate the claim.
* Art. 13: a decision granting early dismissal is subject to appeal.
* Art. 14: the claimant in abusive proceedings can be ordered to bear all costs, including the
  full costs of the defendant's legal representation unless excessive; costs beyond statutory
  fee tables are covered by other means.
* Art. 15: penalties or other equally effective measures, including compensation or publication
  of the decision where national law provides, on the party who brought the proceedings.
* Art. 16: recognition and enforcement of a third-country judgment in proceedings against public
  participation by a person domiciled in a Member State is refused if the proceedings are
  manifestly unfounded or abusive under the law of the Member State addressed.
* Art. 17: a person domiciled in a Member State sued abusively in a third-country court by a
  claimant domiciled outside the Union may claim compensation for damage and costs in the courts
  of its domicile; Member States may limit this while the third-country proceedings are pending.
* Art. 18: conventions with third States concluded before 6 May 2024 are not affected.
* Art. 19: information on safeguards; legal aid under Directive 2003/8/EC; publication of final
  judgments of courts of appeal or of the highest instance.
* Art. 20: annual data on (a) abusive proceedings initiated, (b) proceedings by type of party,
  (c) type of claim.
* Art. 21: data by 7 May 2030; Commission report by 7 May 2031 and every five years thereafter.
* Art. 22: transposition by 7 May 2026.
* Art. 23: entry into force on the twentieth day following publication (16 April 2024), that is
  6 May 2024.
* Art. 24 with recitals 53 and 54: addressed to the Member States; Denmark is not bound, Ireland
  takes part.

## Assumptions

* "Member State" in Arts. 5, 16 and 17 means a Member State bound by the Directive (all except
  Denmark, recital 53); "outside the Union" in Art. 17 means no domicile in any Member State,
  Denmark included.
* Art. 5: a party is "domiciled in the same Member State as the court seised" only if every
  domicile it has under Arts. 62 and 63 of Brussels Ia is that State; a company with a seat,
  central administration or principal place of business elsewhere makes the matter
  cross-border.
* Art. 5: whether all other relevant elements are located in the forum is the court's finding
  (recital 30), given as an input.
* Art. 2 with recital 19: a civil claim brought in criminal proceedings counts as
  `civilCommercial` if its consideration is fully governed by civil procedural law, otherwise as
  `criminal`.
* Art. 2: civil matters outside Brussels Ia (status, matrimonial property, succession,
  maintenance, insolvency) are not excluded by Art. 2 and are treated as in scope.
* Arts. 4, 11, 14, 15 and 16: whether a matter is of public interest, whether proceedings are
  abusive or manifestly unfounded, and whether legal costs are excessive are findings, given as
  inputs.
* Art. 12(2) read with recital 39: where the defendant applied for early dismissal, a claim the
  claimant substantiated enough to show it is not manifestly unfounded cannot be dismissed early;
  one not so substantiated may be.
* Art. 14: excessive legal costs are reduced to the amount the court finds not excessive; the
  part above statutory fee tables is the part covered "by other means" under Art. 14(2).
* Art. 9: the defendant's approval is required for support, not for the provision of
  information.
* Art. 3 compares protection levels on an ordinal scale.
-/

namespace EuLaw.CivilJustice.AntiSLAPP

open EuLaw.Time
open EuLaw.CivilJustice.BrusselsIa (Country Person)

/-! ## Member States bound (Art. 24, recitals 53 and 54) -/

/-- Art. 24 with recitals 53 and 54: the Member States bound by the Directive, every Member State
    except Denmark (Protocol No 22); Ireland takes part (Protocol No 21). -/
def bound (c : Country) : Bool := c.isMS && c != .DK

/-! ## Scope (Arts. 1 and 2) -/

/-- Art. 2: the nature of the matter in which the proceedings are brought. -/
inductive Matter where
  /-- Art. 2: a civil or commercial matter, including interim and precautionary measures and
      counteractions, whatever the nature of the court or tribunal. -/
  | civilCommercial
  /-- Art. 2: a civil matter outside Brussels Ia (status, matrimonial property, succession,
      maintenance, insolvency), not excluded by Art. 2 (assumption). -/
  | otherCivil
  /-- Art. 2: revenue, customs or administrative matters. -/
  | revenueCustomsAdministrative
  /-- Art. 2: liability of the State for acta iure imperii. -/
  | actaIureImperii
  /-- Art. 2: criminal matters; with recital 19, this includes civil claims brought in criminal
      proceedings whose consideration is governed even partly by criminal procedural law. -/
  | criminal
  /-- Art. 2: arbitration. -/
  | arbitration
  deriving DecidableEq, Repr

/-- Art. 2: the matter falls within the material scope. -/
def Matter.inScope : Matter → Bool
  | .civilCommercial | .otherCivil => true
  | _ => false

/-! ## Public participation (Art. 4(1) and (2)) -/

/-- Art. 4(1): the freedoms whose exercise is public participation. -/
inductive Freedom where
  /-- Art. 4(1): freedom of expression and information. -/
  | expressionInformation
  /-- Art. 4(1): freedom of the arts and sciences. -/
  | artsSciences
  /-- Art. 4(1): freedom of assembly and association. -/
  | assemblyAssociation
  deriving DecidableEq, Repr

/-- Art. 4(2)(a) to (e): areas given as examples of matters of public interest. -/
inductive Area where
  /-- Art. 4(2)(a): fundamental rights, public health, safety, the environment or the climate. -/
  | rightsHealthSafetyEnvironment
  /-- Art. 4(2)(b): activities of a public figure. -/
  | publicFigure
  /-- Art. 4(2)(c): matters before a legislative, executive or judicial body. -/
  | officialProceedings
  /-- Art. 4(2)(d): allegations of corruption, fraud or other offences. -/
  | corruptionFraud
  /-- Art. 4(2)(e): protection of the values of Art. 2 TEU, including against disinformation. -/
  | article2TEUValues
  /-- Art. 4(2): any other area. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4(1): what the defendant did. -/
inductive ActKind where
  /-- Art. 4(1): a statement. -/
  | statement
  /-- Art. 4(1): an activity. -/
  | activity
  /-- Art. 4(1): a preparatory, supporting or assisting action directly linked to one. -/
  | linkedAction
  deriving DecidableEq, Repr

/-- Art. 4(1) and (2): the facts on the defendant's conduct. -/
structure Conduct where
  /-- Art. 4(1): statement, activity or directly linked action. -/
  kind : ActKind
  /-- Art. 4(1): the freedom exercised, if any. -/
  freedom : Option Freedom
  /-- Art. 4(2): the matter affects the public so that it may legitimately take an interest. -/
  publicMayLegitimatelyTakeInterest : Bool
  /-- Art. 4(2)(a) to (e): areas concerned (illustrative). -/
  areas : List Area
  deriving DecidableEq, Repr

/-- Art. 4(2): a matter of public interest; the areas are examples only. -/
def Conduct.matterOfPublicInterest (c : Conduct) : Bool := c.publicMayLegitimatelyTakeInterest

/-- Art. 4(1): public participation. -/
def Conduct.isPublicParticipation (c : Conduct) : Bool :=
  c.freedom.isSome && c.matterOfPublicInterest

/-- Art. 4(2): the listed areas are neither necessary nor sufficient. -/
theorem isPublicParticipation_areas (c : Conduct) (l : List Area) :
    ({ c with areas := l } : Conduct).isPublicParticipation = c.isPublicParticipation := rfl

/-- Art. 4(1): a directly linked preparatory action counts as much as the statement itself. -/
theorem isPublicParticipation_kind (c : Conduct) (k : ActKind) :
    ({ c with kind := k } : Conduct).isPublicParticipation = c.isPublicParticipation := rfl

/-! ## Abusive court proceedings (Art. 4(3)) -/

/-- Art. 4(3)(a) to (d): indications of an abusive purpose. -/
inductive Indication where
  /-- Art. 4(3)(a): disproportionate, excessive or unreasonable claim or dispute value. -/
  | disproportionateClaim
  /-- Art. 4(3)(b): multiple proceedings on similar matters. -/
  | multipleProceedings
  /-- Art. 4(3)(c): intimidation, harassment or threats. -/
  | intimidation
  /-- Art. 4(3)(d): procedural tactics in bad faith, such as abusive forum shopping. -/
  | badFaithTactics
  deriving DecidableEq, Repr

/-- Art. 4(3): the findings on the proceedings. -/
structure AbuseFacts where
  /-- Art. 4(3): brought to genuinely assert or exercise a right. -/
  genuine : Bool
  /-- Art. 4(3): main purpose is to prevent, restrict or penalise public participation. -/
  mainPurposeSuppression : Bool
  /-- Art. 4(3) with recital 29: pursues claims that are fully or partially unfounded. -/
  unfoundedClaims : Bool
  /-- Art. 4(3): imbalance of power between the parties ("frequently"). -/
  imbalanceOfPower : Bool
  /-- Art. 4(3)(a) to (d): indications found. -/
  indications : List Indication
  deriving DecidableEq, Repr

/-- Art. 4(3): abusive court proceedings against public participation. -/
def AbuseFacts.abusive (f : AbuseFacts) : Bool :=
  !f.genuine && f.mainPurposeSuppression && f.unfoundedClaims

/-- Art. 4(3): neither the imbalance of power nor the indications are conditions. -/
theorem abusive_ignores_indicia (f : AbuseFacts) (b : Bool) (l : List Indication) :
    ({ f with imbalanceOfPower := b, indications := l } : AbuseFacts).abusive = f.abusive := rfl

/-- Art. 4(3): proceedings genuinely asserting a right are never abusive. -/
theorem not_abusive_of_genuine (f : AbuseFacts) (h : f.genuine = true) : f.abusive = false := by
  simp [AbuseFacts.abusive, h]

/-! ## Cross-border implications (Art. 5) -/

/-- Helper for Art. 5(1): every domicile of the party under Brussels Ia (Art. 5(2)) is `c`. -/
def domiciledOnlyIn (p : Person) (c : Country) : Bool := p.domiciles.all (· == c)

/-- Art. 5(2): a natural person domiciled in `c` is domiciled only in `c`. -/
theorem domiciledOnlyIn_natural (c : Country) : domiciledOnlyIn (.natural c) c = true := by
  simp [domiciledOnlyIn, Person.domiciles]

/-- Arts. 1, 2, 5 and 6: proceedings brought in a court of a Member State. -/
structure Proceedings where
  /-- Art. 2: the nature of the matter. -/
  matter : Matter
  /-- Art. 5(1): the State of the court seised. -/
  forum : Country
  /-- Art. 5(1): the claimant. -/
  claimant : Person
  /-- Art. 5(1): the defendant. -/
  defendant : Person
  /-- Art. 5(1) with recital 30: all other relevant elements are located only in the forum. -/
  otherElementsOnlyInForum : Bool
  /-- Arts. 1 and 6(1): brought on account of the defendant's engagement in public
      participation. -/
  onAccountOfPublicParticipation : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1): the matter has cross-border implications. -/
def Proceedings.crossBorder (p : Proceedings) : Bool :=
  !(domiciledOnlyIn p.claimant p.forum && domiciledOnlyIn p.defendant p.forum &&
    p.otherElementsOnlyInForum)

/-- Arts. 1, 2, 5 and 24: the Directive applies to the proceedings. -/
def Proceedings.applies (p : Proceedings) : Bool :=
  bound p.forum && p.matter.inScope && p.crossBorder

/-- Art. 6(1): proceedings against public participation to which the Directive applies, in which
    the defendant can apply for the safeguards. -/
def Proceedings.safeguardsAvailable (p : Proceedings) : Bool :=
  p.applies && p.onAccountOfPublicParticipation

/-- Art. 5(1): a matter is purely domestic only if both parties are domiciled only in the forum
    and every other element is there. -/
theorem crossBorder_eq_false_iff (p : Proceedings) :
    p.crossBorder = false ↔ (domiciledOnlyIn p.claimant p.forum = true ∧
      domiciledOnlyIn p.defendant p.forum = true ∧ p.otherElementsOnlyInForum = true) := by
  unfold Proceedings.crossBorder
  generalize domiciledOnlyIn p.claimant p.forum = a
  generalize domiciledOnlyIn p.defendant p.forum = b
  generalize p.otherElementsOnlyInForum = c
  cases a <;> cases b <;> cases c <;> simp

/-- Helper for Art. 5(1): a domicile outside the forum defeats "domiciled only in". -/
theorem domiciledOnlyIn_false {q : Person} {c f : Country} (h : c ∈ q.domiciles) (hc : c ≠ f) :
    domiciledOnlyIn q f = false := by
  unfold domiciledOnlyIn
  rw [Bool.eq_false_iff]
  intro hall
  rw [List.all_eq_true] at hall
  have h2 := hall c h
  simp at h2
  exact hc h2

/-- Art. 5(1): a defendant with a domicile outside the forum State makes the matter
    cross-border. -/
theorem crossBorder_of_defendant {p : Proceedings} {c : Country} (h : c ∈ p.defendant.domiciles)
    (hc : c ≠ p.forum) : p.crossBorder = true := by
  simp [Proceedings.crossBorder, domiciledOnlyIn_false h hc]

/-- Art. 5(1): a claimant with a domicile outside the forum State makes the matter
    cross-border. -/
theorem crossBorder_of_claimant {p : Proceedings} {c : Country} (h : c ∈ p.claimant.domiciles)
    (hc : c ≠ p.forum) : p.crossBorder = true := by
  simp [Proceedings.crossBorder, domiciledOnlyIn_false h hc]

/-- Art. 5(1): a relevant element abroad makes the matter cross-border even if both parties
    are domiciled in the forum. -/
theorem crossBorder_of_element (p : Proceedings) (h : p.otherElementsOnlyInForum = false) :
    p.crossBorder = true := by
  simp [Proceedings.crossBorder, h]

/-- Arts. 5 and 6: a purely domestic case gets no safeguard under the Directive (Art. 3 leaves
    national law free). -/
theorem domestic_not_applies (p : Proceedings) (h : p.crossBorder = false) :
    p.safeguardsAvailable = false := by
  simp [Proceedings.safeguardsAvailable, Proceedings.applies, h]

/-- Art. 24 and recital 53: the Danish courts do not apply the Directive. -/
theorem not_applies_DK (p : Proceedings) (h : p.forum = .DK) : p.applies = false := by
  simp [Proceedings.applies, h, bound]

/-- Art. 2: criminal, arbitration, administrative and acta iure imperii matters are outside. -/
theorem not_applies_outside (p : Proceedings) (h : p.matter.inScope = false) :
    p.applies = false := by
  simp [Proceedings.applies, h]

/-! ## Minimum harmonisation (Art. 3) -/

/-- Art. 3: a national level of protection (ordinal) is compatible if it is at least the
    Directive's (Art. 3(1)) and, where the Directive is the ground for change, does not fall below
    the previous level (Art. 3(2)). -/
def nationalLevelOk (directiveLevel previousLevel newLevel : Nat) (groundIsDirective : Bool) :
    Bool :=
  decide (directiveLevel ≤ newLevel) && (!groundIsDirective || decide (previousLevel ≤ newLevel))

/-- Art. 3(1): more favourable national provisions are always permitted. -/
theorem nationalLevelOk_more (d p n : Nat) (g : Bool) (hd : d ≤ n) (hp : p ≤ n) :
    nationalLevelOk d p n g = true := by
  simp [nationalLevelOk, hd, hp]

/-! ## Procedural safeguards (Arts. 6 to 9) -/

/-- Art. 6(1)(a) to (c): the safeguards the defendant can apply for. -/
inductive Safeguard where
  /-- Art. 6(1)(a) and Art. 10: security. -/
  | security
  /-- Art. 6(1)(b) and Chapter III: early dismissal. -/
  | earlyDismissal
  /-- Art. 6(1)(c) and Chapter IV: remedies. -/
  | remedies
  deriving DecidableEq, Repr

/-- Art. 6(1): the defendant can apply for each safeguard in proceedings within the Directive. -/
def canApply (p : Proceedings) (_s : Safeguard) : Bool := p.safeguardsAvailable

/-- Art. 6(2): Member States may allow the court to act ex officio for Chapters III and IV, not
    for security. -/
def Safeguard.exOfficioPermitted : Safeguard → Bool
  | .security => false
  | .earlyDismissal | .remedies => true

/-- Art. 7: how fast an application is treated. -/
inductive Treatment where
  /-- Art. 7(1): in an accelerated manner. -/
  | accelerated
  /-- Art. 7(2): may also be accelerated, where possible. -/
  | acceleratedWherePossible
  deriving DecidableEq, Repr

/-- Art. 7(1) and (2): the treatment of each application. -/
def Safeguard.treatment : Safeguard → Treatment
  | .security | .earlyDismissal => .accelerated
  | .remedies => .acceleratedWherePossible

/-- Art. 8: the later conduct of the claimant. -/
structure ClaimHistory where
  /-- Art. 8: the claims or pleadings were amended. -/
  amended : Bool
  /-- Art. 8: the claims were withdrawn. -/
  withdrawn : Bool
  deriving DecidableEq, Repr

/-- Art. 8: the defendant can still apply for remedies after amendment or withdrawal. -/
def remediesAfter (p : Proceedings) (_h : ClaimHistory) : Bool := canApply p .remedies

/-- Art. 8: amendment or withdrawal of the claims does not affect remedies. -/
theorem remediesAfter_withdrawal (p : Proceedings) (h : ClaimHistory) :
    remediesAfter p h = remediesAfter p ⟨false, false⟩ := rfl

/-- Art. 9: the role of a supporting entity. -/
inductive SupportRole where
  /-- Art. 9: support of the defendant. -/
  | supportDefendant
  /-- Art. 9: provision of information. -/
  | provideInformation
  deriving DecidableEq, Repr

/-- Art. 9: the court may accept the entity, which must have a legitimate interest under national
    criteria; support requires the defendant's approval. -/
def supportAdmissible (legitimateInterest : Bool) (role : SupportRole)
    (defendantApproves : Bool) : Bool :=
  legitimateInterest &&
    match role with
    | .supportDefendant => defendantApproves
    | .provideInformation => true

/-! ## Security (Art. 10) -/

/-- Art. 10: the estimated amounts, in cents. -/
structure CostEstimate where
  /-- Art. 10: estimated costs of the proceedings other than legal representation. -/
  proceedingCosts : Nat
  /-- Art. 10: estimated costs of the defendant's legal representation. -/
  legalRepresentation : Nat
  /-- Art. 10: damages, if national law so provides. -/
  damages : Nat
  deriving DecidableEq, Repr

/-- Art. 10: the highest security the court may require of the claimant, in cents. -/
def maxSecurity (e : CostEstimate) (nationalLawCoversDamages : Bool) : Nat :=
  e.proceedingCosts + e.legalRepresentation + (if nationalLawCoversDamages then e.damages else 0)

/-- Art. 10: the court may require security from the claimant. -/
def maySecurity (p : Proceedings) : Bool := canApply p .security

/-- Art. 10: without a national rule, damages are not part of the security. -/
theorem maxSecurity_no_damages (e : CostEstimate) :
    maxSecurity e false = e.proceedingCosts + e.legalRepresentation := by
  simp [maxSecurity]

/-- Art. 10: a national rule on damages can only raise the security. -/
theorem maxSecurity_mono (e : CostEstimate) : maxSecurity e false ≤ maxSecurity e true := by
  simp [maxSecurity]

/-! ## Early dismissal (Arts. 11 to 13) -/

/-- Art. 12: a party to the proceedings. -/
inductive Party where
  /-- Art. 12: the claimant. -/
  | claimant
  /-- Art. 12: the defendant. -/
  | defendant
  deriving DecidableEq, Repr

/-- Art. 12(1): the burden of proving that the claim is well founded. -/
def burdenOfProof : Party := .claimant

/-- Art. 12(2): who must substantiate the claim, where the defendant applied for early
    dismissal. -/
def substantiationBy (defendantApplied : Bool) : Option Party :=
  if defendantApplied then some .claimant else none

/-- Arts. 6(2), 11 and 12(2): the facts on early dismissal. -/
structure DismissalFacts where
  /-- Art. 6(1)(b): the defendant applied for early dismissal. -/
  defendantApplied : Bool
  /-- Art. 12(2) with recital 39: the claimant substantiated the claim enough for the court to
      conclude that it is not manifestly unfounded. -/
  claimantSubstantiated : Bool
  /-- Art. 6(2): national law lets the court act ex officio. -/
  exOfficioAllowed : Bool
  /-- Art. 11: the court itself finds the claim manifestly unfounded after appropriate
      examination. -/
  courtFindsManifestlyUnfounded : Bool
  deriving DecidableEq, Repr

/-- Arts. 11 and 12(2): the court may dismiss the claim early as manifestly unfounded. -/
def mayDismissEarly (p : Proceedings) (f : DismissalFacts) : Bool :=
  canApply p .earlyDismissal &&
    (if f.defendantApplied then !f.claimantSubstantiated
     else f.exOfficioAllowed && f.courtFindsManifestlyUnfounded)

/-- Art. 12(2): a substantiated claim escapes early dismissal on the defendant's application. -/
theorem not_dismiss_of_substantiated (p : Proceedings) (f : DismissalFacts)
    (ha : f.defendantApplied = true) (hs : f.claimantSubstantiated = true) :
    mayDismissEarly p f = false := by
  simp [mayDismissEarly, ha, hs]

/-- Art. 6(2): without an application, early dismissal needs a national ex officio power. -/
theorem not_dismiss_without_power (p : Proceedings) (f : DismissalFacts)
    (ha : f.defendantApplied = false) (hx : f.exOfficioAllowed = false) :
    mayDismissEarly p f = false := by
  simp [mayDismissEarly, ha, hx]

/-- Art. 13: the decision on early dismissal. -/
inductive DismissalDecision where
  /-- Art. 13: early dismissal granted. -/
  | granted
  /-- Art. 13 and recital 40: early dismissal refused (appeal left to national law). -/
  | refused
  deriving DecidableEq, Repr

/-- Art. 13: the decision must be subject to an appeal. -/
def DismissalDecision.appealRequired : DismissalDecision → Bool
  | .granted => true
  | .refused => false

/-! ## Award of costs (Art. 14) -/

/-- Art. 14: the defendant's costs, in cents. -/
structure LegalCosts where
  /-- Art. 14(1): costs of the proceedings other than legal representation awardable under
      national law. -/
  otherCosts : Nat
  /-- Art. 14(1): costs of legal representation incurred by the defendant. -/
  legalRepIncurred : Nat
  /-- Art. 14(1): `some r` if the court finds the legal costs excessive above `r`. -/
  nonExcessiveCap : Option Nat
  /-- Art. 14(2): the ceiling of the statutory fee tables, if any. -/
  feeTableCap : Option Nat
  deriving DecidableEq, Repr

/-- Art. 14(1): the legal representation costs to be borne in full unless excessive. -/
def LegalCosts.recoverableLegalRep (c : LegalCosts) : Nat :=
  match c.nonExcessiveCap with
  | none => c.legalRepIncurred
  | some r => min c.legalRepIncurred r

/-- Art. 14(1) and (2): the part awarded within the statutory fee tables. -/
def LegalCosts.withinFeeTable (c : LegalCosts) : Nat :=
  match c.feeTableCap with
  | none => c.recoverableLegalRep
  | some t => min c.recoverableLegalRep t

/-- Art. 14(2): the part beyond the fee tables, covered by other means under national law. -/
def LegalCosts.otherMeans (c : LegalCosts) : Nat := c.recoverableLegalRep - c.withinFeeTable

/-- Art. 14: the total costs the claimant in abusive proceedings can be made to bear. -/
def costsAward (p : Proceedings) (f : AbuseFacts) (c : LegalCosts) : Nat :=
  if canApply p .remedies && f.abusive then
    c.otherCosts + c.withinFeeTable + c.otherMeans
  else 0

/-- Art. 14(2): the fee table part and the other means cover the recoverable costs exactly. -/
theorem withinFeeTable_add_otherMeans (c : LegalCosts) :
    c.withinFeeTable + c.otherMeans = c.recoverableLegalRep := by
  unfold LegalCosts.otherMeans LegalCosts.withinFeeTable
  cases c.feeTableCap with
  | none => simp
  | some t => simp only [Nat.min_def]; split <;> omega

/-- Art. 14(1): legal costs that are not excessive are recovered in full. -/
theorem recoverable_full (c : LegalCosts) (h : c.nonExcessiveCap = none) :
    c.recoverableLegalRep = c.legalRepIncurred := by
  simp [LegalCosts.recoverableLegalRep, h]

/-- Art. 14(1): never more than the costs incurred. -/
theorem recoverable_le (c : LegalCosts) : c.recoverableLegalRep ≤ c.legalRepIncurred := by
  unfold LegalCosts.recoverableLegalRep
  cases c.nonExcessiveCap with
  | none => exact Nat.le_refl _
  | some r => exact Nat.min_le_left _ _

/-- Art. 14: the award is the other costs plus the recoverable legal costs. -/
theorem costsAward_eq (p : Proceedings) (f : AbuseFacts) (c : LegalCosts)
    (h : canApply p .remedies = true) (hf : f.abusive = true) :
    costsAward p f c = c.otherCosts + c.recoverableLegalRep := by
  have := withinFeeTable_add_otherMeans c
  simp only [costsAward, h, hf, Bool.and_self, ↓reduceIte]
  omega

/-- Art. 14: the award never exceeds the costs actually incurred. -/
theorem costsAward_le (p : Proceedings) (f : AbuseFacts) (c : LegalCosts) :
    costsAward p f c ≤ c.otherCosts + c.legalRepIncurred := by
  have h1 := withinFeeTable_add_otherMeans c
  have h2 := recoverable_le c
  unfold costsAward
  split <;> omega

/-- Art. 14: no award under the Directive unless the proceedings are abusive. -/
theorem costsAward_not_abusive (p : Proceedings) (f : AbuseFacts) (c : LegalCosts)
    (hf : f.abusive = false) : costsAward p f c = 0 := by
  simp [costsAward, hf]

/-! ## Penalties (Art. 15) -/

/-- Art. 15: the measures the court may impose. -/
inductive Measure where
  /-- Art. 15: effective, proportionate and dissuasive penalties. -/
  | penalty
  /-- Art. 15: payment of compensation for damage, where national law provides. -/
  | compensation
  /-- Art. 15: publication of the court decision, where national law provides. -/
  | publication
  /-- Art. 15: other equally effective appropriate measures. -/
  | otherEquallyEffective
  deriving DecidableEq, Repr

/-- Art. 15: compensation and publication depend on national law. -/
def Measure.available (nationalLawProvides : Bool) : Measure → Bool
  | .compensation | .publication => nationalLawProvides
  | .penalty | .otherEquallyEffective => true

/-- Art. 15: the court may impose the measure on the party who brought abusive proceedings. -/
def mayImpose (p : Proceedings) (f : AbuseFacts) (nationalLawProvides : Bool) (m : Measure) :
    Bool :=
  canApply p .remedies && f.abusive && m.available nationalLawProvides

/-- Art. 15: the measure is imposed on the party who brought the proceedings. -/
def measureAddressee : Party := .claimant

/-! ## Third-country judgments and proceedings (Arts. 16 and 17) -/

/-- Art. 16: a judgment given in a third country. -/
structure ThirdCountryJudgment where
  /-- Art. 16: the State of the court that gave it. -/
  court : Country
  /-- Art. 2: the nature of the matter. -/
  matter : Matter
  /-- Art. 16: the person against whom the proceedings were brought. -/
  defendant : Person
  /-- Art. 16: proceedings against public participation by that person. -/
  againstPublicParticipation : Bool
  /-- Art. 16: manifestly unfounded or abusive under the law of the Member State addressed. -/
  unfoundedOrAbusiveThere : Bool
  deriving DecidableEq, Repr

/-- Art. 16: the Member State `addressed` must refuse recognition and enforcement. -/
def mustRefuseRecognition (addressed : Country) (j : ThirdCountryJudgment) : Bool :=
  bound addressed && !j.court.isMS && j.matter.inScope && j.defendant.domiciles.any bound &&
    j.againstPublicParticipation && j.unfoundedOrAbusiveThere

/-- Art. 16: judgments of Member State courts are outside Art. 16. -/
theorem mustRefuse_EU_court (a : Country) (j : ThirdCountryJudgment) (h : j.court.isMS = true) :
    mustRefuseRecognition a j = false := by
  simp [mustRefuseRecognition, h]

/-- Art. 16: a judgment that is not unfounded or abusive under the law addressed is not refused
    under the Directive. -/
theorem mustRefuse_needs_finding (a : Country) (j : ThirdCountryJudgment)
    (h : j.unfoundedOrAbusiveThere = false) : mustRefuseRecognition a j = false := by
  simp [mustRefuseRecognition, h]

/-- Art. 17: proceedings brought in a third-country court. -/
structure ThirdCountryProceedings where
  /-- Art. 17(1): the State of the court seised. -/
  court : Country
  /-- Art. 2: the nature of the matter. -/
  matter : Matter
  /-- Art. 17(1): the claimant. -/
  claimant : Person
  /-- Art. 17(1): the defendant, who now claims compensation. -/
  defendant : Person
  /-- Art. 17(1): abusive court proceedings against public participation. -/
  abusive : Bool
  /-- Art. 17(2): still pending in the third country. -/
  pending : Bool
  deriving DecidableEq, Repr

/-- Art. 17(1): what the person may claim. -/
inductive Art17Head where
  /-- Art. 17(1): compensation for the damage. -/
  | damage
  /-- Art. 17(1): the costs incurred in the third-country proceedings. -/
  | costs
  deriving DecidableEq, Repr

/-- Art. 17(1): the Member States whose courts have jurisdiction for the compensation claim:
    those of the defendant's domicile. -/
def art17Fora (t : ThirdCountryProceedings) : List Country :=
  if !t.court.isMS && !t.claimant.euDomiciled && t.matter.inScope && t.abusive then
    t.defendant.domiciles.filter bound
  else []

/-- Art. 17(1) and (2): the court of `c` may exercise that jurisdiction now; a Member State may
    limit it while the third-country proceedings are pending. -/
def art17Exercisable (t : ThirdCountryProceedings) (limitWhilePending : Bool) (c : Country) :
    Bool :=
  (art17Fora t).contains c && !(t.pending && limitWhilePending)

/-- Art. 17(1): a claimant domiciled in the Union is outside Art. 17. -/
theorem art17Fora_eu_claimant (t : ThirdCountryProceedings) (h : t.claimant.euDomiciled = true) :
    art17Fora t = [] := by
  simp [art17Fora, h]

/-- Art. 17(1): the forum is always a domicile of the defendant in a bound Member State. -/
theorem mem_art17Fora {t : ThirdCountryProceedings} {c : Country} (h : c ∈ art17Fora t) :
    c ∈ t.defendant.domiciles ∧ bound c = true := by
  unfold art17Fora at h
  split at h
  · simpa [List.mem_filter] using h
  · simp at h

/-- Art. 17(2) and recital 44: without a national limitation, the claim lies even while the
    third-country proceedings are pending. -/
theorem art17_pending_unlimited (t : ThirdCountryProceedings) (c : Country) :
    art17Exercisable t false c = (art17Fora t).contains c := by
  simp [art17Exercisable]

/-! ## Final provisions and dates (Arts. 18 to 23) -/

/-- Art. 23: publication in the Official Journal, 16 April 2024. -/
def published : Date := ⟨2024, 4, 16⟩

/-- Art. 23: entry into force, 6 May 2024. -/
def inForce : Date := ⟨2024, 5, 6⟩

/-- Art. 23: the twentieth day following publication is 6 May 2024. -/
theorem inForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

/-- Art. 18: a convention with a third State is not affected if concluded before 6 May 2024. -/
def conventionUnaffected (concluded : Date) : Bool := decide (concluded < inForce)

/-- Art. 19(3): the level of the court. -/
inductive CourtLevel where
  /-- Art. 19(3): a first-instance court. -/
  | firstInstance
  /-- Art. 19(3): a court of appeal. -/
  | appeal
  /-- Art. 19(3): the highest instance. -/
  | highest
  deriving DecidableEq, Repr

/-- Art. 19(3): the judgment must be published in electronic format. -/
def mustPublishJudgment (level : CourtLevel) (final inScope : Bool) : Bool :=
  inScope && final &&
    match level with
    | .firstInstance => false
    | .appeal | .highest => true

/-- Art. 20(a) to (c): the data submitted each year. -/
inductive DataItem where
  /-- Art. 20(a): abusive proceedings initiated in the year. -/
  | abusiveCasesInitiated
  /-- Art. 20(b): proceedings by type of defendant and of claimant. -/
  | proceedingsByPartyType
  /-- Art. 20(c): type of claim submitted on the basis of the Directive. -/
  | typeOfClaim
  deriving DecidableEq, Repr

/-- Art. 20: the list of data items. -/
def dataItems : List DataItem := [.abusiveCasesInitiated, .proceedingsByPartyType, .typeOfClaim]

/-- Art. 20: the list is complete. -/
theorem dataItems_complete (d : DataItem) : d ∈ dataItems := by
  cases d <;> simp [dataItems]

/-- Art. 21: Member States provide the available data by 7 May 2030. -/
def dataDeadline : Date := ⟨2030, 5, 7⟩

/-- Art. 21: the `n`-th Commission report is due by 7 May 2031 plus five years per report. -/
def reportDue (n : Nat) : Date := ⟨2031 + 5 * n, 5, 7⟩

/-- Art. 22(1): transposition deadline, 7 May 2026. -/
def transpositionDeadline : Date := ⟨2026, 5, 7⟩

/-- Art. 22(1): national measures in force by the deadline are timely. -/
def transposedInTime (d : Date) : Bool := decide (d ≤ transpositionDeadline)

/-- Arts. 21, 22 and 23: the dates are in order. -/
theorem dates_in_order :
    inForce < transpositionDeadline ∧ transpositionDeadline < dataDeadline ∧
      dataDeadline < reportDue 0 := by
  decide

/-- Art. 21: each report is due after the previous one. -/
theorem reportDue_key_lt (n : Nat) : (reportDue n).key < (reportDue (n + 1)).key := by
  simp only [reportDue, Date.key]
  omega

/-- Art. 18: the cut-off date of Art. 18 is the date of entry into force. -/
theorem conventionUnaffected_cutoff :
    conventionUnaffected ⟨2024, 5, 5⟩ = true ∧ conventionUnaffected inForce = false := by
  decide

/-! ## Witnesses -/

/-- Non-vacuity witness for Arts. 5 and 6: a French company sues a journalist domiciled in
    Germany before a French court over an article on its activities. -/
def witness : Proceedings :=
  { matter := .civilCommercial, forum := .FR, claimant := .legal .FR .FR .FR,
    defendant := .natural .DE, otherElementsOnlyInForum := false,
    onAccountOfPublicParticipation := true }

/-- Art. 6: the witness has the safeguards. -/
theorem witness_available : witness.safeguardsAvailable = true := by decide

/-- Arts. 11 and 14 with recital 29: proceedings that are abusive but whose claim the claimant
    substantiated escape early dismissal, yet still give rise to an award of costs. -/
theorem abusive_without_dismissal :
    mayDismissEarly witness ⟨true, true, false, false⟩ = false ∧
      costsAward witness ⟨false, true, true, false, []⟩ ⟨100000, 500000, none, none⟩ =
        600000 := by
  decide

/-- Art. 5(1): the same dispute with both parties and every element in France is domestic. -/
theorem witness_domestic :
    ({ witness with defendant := .natural .FR, otherElementsOnlyInForum := true } :
      Proceedings).safeguardsAvailable = false := by
  decide

/-! ## Wave completion: Arts. 3, 4, 7, 9, 11, 12, 15 and 19 -/

/-- Art. 3(2): implementation never reduces the existing level of safeguards. -/
def art3NoReduction (newLevel oldLevel : Nat) : Bool := decide (oldLevel ≤ newLevel)

theorem reduction_barred : art3NoReduction 1 2 = false := rfl

/-- Art. 4(1): preparatory, supporting or assisting actions directly linked to the statement or
    activity are also public participation. -/
def linkedActionCovered (directlyLinked : Bool) : Bool := directlyLinked

/-- Art. 4(2): "areas such as": the listed areas are examples, not a closed list. -/
def publicInterestAreasClosed : Bool := false

/-- Art. 7(1)-(2): applications under Art. 6(1)(a)-(b) must be accelerated; under Art. 6(1)(c)
    they may be, where possible. -/
inductive Acceleration where
  | mandatory | wherePossible
  deriving DecidableEq, Repr

def accelerationFor (art6Point : Char) : Option Acceleration :=
  match art6Point with
  | 'a' | 'b' => some .mandatory
  | 'c' => some .wherePossible
  | _ => none

theorem point_c_optional : accelerationFor 'c' = some .wherePossible := rfl

/-- Art. 9: an entity with a legitimate interest may support the defendant only with the
    defendant's approval, or provide information. -/
def supportAllowed (legitimateInterest defendantApproves : Bool) : Bool :=
  legitimateInterest && defendantApproves

theorem support_needs_approval : supportAllowed true false = false := rfl

/-- Art. 11: early dismissal after appropriate examination, at the earliest possible stage. -/
def earlyDismissalAllowed (appropriateExamination manifestlyUnfounded : Bool) : Bool :=
  appropriateExamination && manifestlyUnfounded

/-- Art. 12(1)-(2): the claimant bears the burden of proof and, on an early-dismissal
    application, must substantiate the claim. -/
def mustSubstantiate (earlyDismissalApplied : Bool) : Bool := earlyDismissalApplied

/-- Art. 15: penalties or equally effective measures are imposed on the party that brought the
    abusive proceedings. -/
def penaltyTarget : String := "the party who brought the proceedings"

/-- Art. 19(1): information in one single place, easily accessible, e.g. the e-Justice Portal. -/
def art19InformationOk (singlePlace accessible : Bool) : Bool := singlePlace && accessible

/-- Art. 19(2): cross-border legal aid under Directive 2003/8. -/
def crossBorderLegalAidBasis : String := "Directive 2003/8/EC"

end EuLaw.CivilJustice.AntiSLAPP
