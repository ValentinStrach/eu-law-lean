import EuLawLean.CivilJustice.OrderForPayment
import EuLawLean.CivilJustice.EnforcementOrder
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 861/2007: European Small Claims Procedure

Regulation (EC) No 861/2007 of the European Parliament and of the Council of 11 July 2007
establishing a European Small Claims Procedure (OJ L 199, 31.7.2007, p. 1).

ELI: <http://data.europa.eu/eli/reg/2007/861/oj>. Version used: consolidated text
02007R0861-20250501 (CELEX 32007R0861), retrieved from CELLAR on 11 December 2026, the latest
consolidated version. Amendments checked: Council Regulation 517/2013 (Croatian accession),
Regulation 2015/2421 (marked M2 in the consolidated text: Arts. 2, 3, 4, 5, 8, 9, 11, 13, 15a,
17, 18, 20, 21, 21a, 23a and 25 to 28), Delegated Regulation 2017/1259 (Annexes I to IV,
standard forms A to D) and Regulation 2023/2844 (marked M4: Arts. 4(1), 13 and 15a(2)). All four
are included in the consolidated version; CELLAR records no later amending act. The original
text (OJ L 199, 31.7.2007) and Regulation 2015/2421 (OJ L 341, 24.12.2015) were also read on
CELLAR for Art. 2, the recitals on Denmark, Ireland and the United Kingdom, and the date of
application of the amendments; the texts of 517/2013, 2017/1259 and 2023/2844 were not read.
The standard forms of the annexes are not modelled.

## Member States bound

* Original Art. 2(3): "Member State" meant the Member States with the exception of Denmark;
  recital 38: Denmark does not take part in the adoption of the Regulation and is not bound by
  it or subject to its application (Protocol on the position of Denmark); recital 37: the United
  Kingdom and Ireland notified their wish to take part.
* Regulation 2015/2421, Art. 1(1): Art. 2 is replaced by a text with paragraphs 1 and 2 only, so
  the consolidated Art. 2 no longer defines "Member State"; recital 26: Denmark is not taking
  part in the adoption of Regulation 2015/2421 and is not bound by it or subject to its
  application (Protocol No 22); recital 25: the United Kingdom and Ireland notified their wish
  to take part.

The Member State type is `BrusselsIa.Country`. The module reuses `OrderForPayment.Party` and its
cross-border test, `OrderForPayment.EarlierDecision` (Art. 22(1)), `OrderForPayment.StayMeasure`
(Art. 23), `EnforcementOrder.EnforcementFile` (Art. 21(2)), `EnforcementOrder.securityRequirable`
(Art. 21(4)), `OfficialJournal.entryIntoForce` (Art. 29) and Regulation 1182/71
(`Reg1182_71.periodEnd`) for every period in days. It also feeds the scope computed here into
Art. 17(1)(a) of Regulation 1896/2006 (`OrderForPayment.continuation`).

## Checked figures and rules

* Art. 2(1): civil and commercial matters, whatever the nature of the court, where the value of
  the claim does not exceed EUR 5 000 at the time the claim form is received by the competent
  court, excluding all interest, expenses and disbursements; not revenue, customs or
  administrative matters or acta iure imperii.
* Art. 2(2): exclusions (a) status and capacity, (b) matrimonial and comparable property,
  (c) family maintenance, (d) wills and succession, (e) insolvency, (f) social security,
  (g) arbitration, (h) employment law, (i) tenancies of immovable property except actions on
  monetary claims, (j) privacy and personality rights, including defamation.
* Art. 3(1) and (3): cross-border case: at least one party domiciled or habitually resident in a
  Member State other than that of the court seised, on the date the claim form is received.
* Art. 4(3) and (4): claim out of scope: proceeds under national procedural law unless withdrawn;
  incomplete form: rectification (form B); clearly unfounded or inadmissible, or not rectified in
  time: dismissal.
* Art. 5(1a): oral hearing only if the written evidence is insufficient or a party requests one
  (the request may be refused as unnecessary, with written reasons).
* Art. 5(2): claim form and answer form dispatched within 14 days of receipt of the properly
  filled in claim form; Art. 5(3): response within 30 days of service; Art. 5(4): copy to the
  claimant within 14 days of receipt; Art. 5(5): decision on the value of a non-monetary claim
  within 30 days of dispatch to the claimant; Art. 5(6): counterclaim dispatched within 14 days,
  claimant's response within 30 days of service; Art. 5(7): a counterclaim above the limit sends
  claim and counterclaim to national procedure.
* Art. 7(1): within 30 days of receipt of the response: judgment, or (a) further details within a
  period not exceeding 30 days, (b) taking of evidence, (c) oral hearing within 30 days of the
  summons; Art. 7(2): judgment within 30 days of the hearing; Art. 7(3): judgment where no answer
  was received in time.
* Art. 8(1) to (3): hearing by distance communication technology (videoconference,
  teleconference) where available, unless inappropriate for the fair conduct of the proceedings;
  requests for distance or physical attendance.
* Art. 9(4): expert evidence or oral testimony only if the judgment cannot be given on other
  evidence.
* Art. 10: representation not mandatory.
* Art. 13(1) and (4): service by post, electronic service under Regulation 2020/1784 or the
  European electronic access point (prior express consent), attested by an acknowledgment of
  receipt; otherwise Arts. 13 or 14 of Regulation 1896/2006.
* Art. 14(2) and (3): extension only of the limits of Arts. 4(4), 5(3), 5(6) and 7(1); the
  court's own limits of Arts. 5(2) to (6) and 7 become "as soon as possible" in exceptional cases.
* Art. 15: enforceable notwithstanding appeal, no security; Art. 23 also applies in the Member
  State of origin.
* Art. 15a(1): court fees not disproportionate and not higher than for national simplified
  procedures.
* Art. 16: the unsuccessful party bears the costs; no award of costs unnecessarily incurred or
  disproportionate to the claim.
* Art. 18: a defendant who did not appear can seek review if the timing or manner of service of
  the claim form or summons to an oral hearing prevented the defence, or on ground (b), unless
  the defendant failed to challenge the judgment when possible. The 30 days run from effective
  acquaintance and ability to react, at the latest from the first measure making property
  non-disposable. The court cannot extend that period. A justified and timely review makes the
  judgment null and void.
* Art. 20: recognition and enforcement in another Member State without a declaration of
  enforceability and without any possibility of opposing recognition; certificate (form D) at no
  extra cost.
* Art. 21(2) to (4): documents for enforcement; no representative or postal address; no security
  on the ground of foreign nationality or residence.
* Art. 22: refusal for an irreconcilable earlier judgment, conditions (a) to (c) cumulative; no
  review as to substance.
* Art. 23: protective measures, security or (in exceptional circumstances) stay, where the
  judgment was challenged, a challenge is still possible, or review was applied for.
* Art. 23a: court settlements enforceable in the Member State of the procedure are recognised and
  enforced like judgments.
* Art. 29: entry into force on the day following publication (1 August 2007); application from
  1 January 2009.

## Case law (operative parts read on CELLAR)

* C-627/17 ZSE Energia (22 November 2018): the "parties" of Art. 3(1) are only the claimant and
  the defendant; a dispute in which both are domiciled or habitually resident in the Member State
  of the court seised is outside the scope of Arts. 2(1) and 3(1).
* C-554/17 Jonsson (14 February 2019): Art. 16 does not preclude national rules under
  which, where a party succeeds only in part, each party bears its own costs or the costs are
  apportioned, provided equivalence and effectiveness are respected.

## Assumptions

* Denmark is treated as a third State for the whole Regulation, also for Art. 3 (via
  `OrderForPayment.bound`), following original Art. 2(3) and recital 38, and recital 26 of
  Regulation 2015/2421. Strictly, Denmark remains bound by neither the original Regulation nor
  the 2015 amendments; the deletion of Art. 2(3) by the replacement of Art. 2 is read as not
  changing that. Ireland is bound (recital 37; recital 25 of Regulation 2015/2421). The United
  Kingdom is a third State today.
* The value of the claim (Art. 2(1)) is its amount at the time the claim form is received,
  excluding interest, expenses and disbursements, given in cents. For a non-monetary claim it is
  the value found by the court (Art. 5(5)). Only the text in force is modelled. Regulation
  2015/2421 applies from 14 July 2017 (its Art. 3); before that the limit was EUR 2 000
  (original Art. 2(1)). That earlier limit and the other earlier rules are not modelled, so for
  claim forms received before 14 July 2017 the model gives today's rules.
* Domicile (Art. 3(2), Arts. 62 and 63 of Brussels Ia) and habitual residence are given as one
  State each, as they stood when the claim form was received (Art. 3(3)).
* Every period is computed under Regulation 1182/71 with the public holidays of the Member State
  of the court, given as a list. A response is "submitted" in time if returned by the last day.
* Art. 14(2) "Article 5(3) and (6)" is read as the defendant's 30 days and the claimant's 30
  days to respond to a counterclaim (not the court's 14 days of Art. 5(6), first subparagraph);
  Art. 14(1) (information on consequences) is not modelled.
* Art. 14(2) "Article 7(1)" covers the 30 days of the first sentence and the periods of points (a)
  and (c).
* Art. 18(2): ability to react is assessed on the facts. Unless a later date is supplied, the
  defendant is assumed able to react upon learning the contents of the judgment. The first
  enforcement measure making property non-disposable can start the period earlier.
* Art. 5(7) is applied to the value of the counterclaim only; the subject matter of a
  counterclaim (Art. 2 mutatis mutandis) is not checked.
* Findings of the court are Boolean inputs: clearly unfounded or inadmissible (Art. 4(4)), oral
  hearing necessary (Arts. 5(1a), 8), proportionality of fees and costs (Arts. 15a, 16), grounds
  of review (Art. 18(1)) and the conditions of Arts. 22 and 23.
* Partial success (C-554/17): the allocation of costs is left to national law (`nationalLaw`).

Pending proposals were not checked against their text; none is modelled.
-/

namespace EuLaw.CivilJustice.SmallClaims

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.CivilJustice.BrusselsIa (Country)

/-! ## Territorial scope and application in time (Art. 29) -/

/-- Art. 3(1) and Art. 20(1): a Member State applying the Regulation. Denmark is excluded
    (original Art. 2(3), recital 38; recital 26 of Regulation 2015/2421), as in
    `OrderForPayment.bound`. -/
def bound (c : Country) : Bool := OrderForPayment.bound c

/-- Art. 29, first paragraph: the Regulation was published in OJ L 199 of 31 July 2007. -/
def publication : Date := ⟨2007, 7, 31⟩

/-- Art. 29, first paragraph: entry into force on the day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication (some .dayFollowing)

/-- Art. 29, second paragraph: the Regulation applies from 1 January 2009 (Art. 25 from 1 January
    2008). -/
def applicationDate : Date := ⟨2009, 1, 1⟩

/-- Art. 29, second paragraph: whether the Regulation applies to a claim form received on `d`.
    The rest of the model uses the text in force (as amended by Regulation 2015/2421, applicable
    from 14 July 2017) for every date from 1 January 2009 (assumption). -/
def applies (d : Date) : Bool := decide (applicationDate ≤ d)

/-! ## Material scope (Art. 2) -/

/-- Art. 2(1): the limit, EUR 5 000, in cents. -/
def limit : Nat := 500000

/-- Art. 2(1) and 2(2): the subject matter of the claim. -/
inductive Matter where
  /-- Art. 2(1): civil and commercial matters not excluded below. -/
  | civilCommercial
  /-- Art. 2(1): revenue, customs or administrative matters. -/
  | revenueCustomsAdministrative
  /-- Art. 2(1): liability of the State for acts and omissions in the exercise of State
      authority (acta iure imperii). -/
  | actaIureImperii
  /-- Art. 2(2)(a): status or legal capacity of natural persons. -/
  | statusCapacity
  /-- Art. 2(2)(b): rights in property arising out of a matrimonial or comparable
      relationship. -/
  | matrimonialProperty
  /-- Art. 2(2)(c): maintenance obligations arising from a family relationship, parentage,
      marriage or affinity. -/
  | familyMaintenance
  /-- Art. 2(2)(d): wills and succession, including maintenance by reason of death. -/
  | willsSuccession
  /-- Art. 2(2)(e): bankruptcy, winding-up, judicial arrangements, compositions. -/
  | insolvency
  /-- Art. 2(2)(f): social security. -/
  | socialSecurity
  /-- Art. 2(2)(g): arbitration. -/
  | arbitration
  /-- Art. 2(2)(h): employment law. -/
  | employment
  /-- Art. 2(2)(i): tenancies of immovable property, other than actions on monetary claims. -/
  | tenancy
  /-- Art. 2(2)(i), exception: tenancy of immovable property, action on a monetary claim. -/
  | tenancyMonetary
  /-- Art. 2(2)(j): violations of privacy and of rights relating to personality, including
      defamation. -/
  | privacyPersonality
  deriving DecidableEq, Repr

/-- Art. 2(1) and 2(2): whether the subject matter is within the scope. -/
def Matter.inScope : Matter → Bool
  | .civilCommercial | .tenancyMonetary => true
  | _ => false

/-- Art. 2(1): the claim, amounts in cents as at the receipt of the claim form. -/
structure Claim where
  /-- Art. 2: subject matter. -/
  matter : Matter := .civilCommercial
  /-- Art. 2(1): the value of the claim (principal), in cents. -/
  principal : Nat
  /-- Art. 2(1): interest claimed, in cents (excluded from the value). -/
  interest : Nat := 0
  /-- Art. 2(1): expenses claimed, in cents (excluded from the value). -/
  expenses : Nat := 0
  /-- Art. 2(1): disbursements claimed, in cents (excluded from the value). -/
  disbursements : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 2(1): the value relevant for the limit, excluding all interest, expenses and
    disbursements. -/
def Claim.value (c : Claim) : Nat := c.principal

/-- Art. 2(1): the total sum claimed, including interest, expenses and disbursements (not the
    relevant value). -/
def Claim.total (c : Claim) : Nat := c.principal + c.interest + c.expenses + c.disbursements

/-- Art. 2(1): the value does not exceed EUR 5 000. -/
def Claim.withinLimit (c : Claim) : Bool := decide (c.value ≤ limit)

/-- Art. 2(1) and 2(2): the claim is within the material scope. -/
def Claim.inScope (c : Claim) : Bool := c.matter.inScope && c.withinLimit

/-! ## Cross-border case (Art. 3) -/

/-- Arts. 2 and 3: a case brought by a claim form. -/
structure Case where
  /-- Art. 2: the claim. -/
  claim : Claim
  /-- Art. 3(1): the claimant (C-627/17: only claimant and defendant are parties). -/
  claimant : OrderForPayment.Party
  /-- Art. 3(1): the defendant. -/
  defendant : OrderForPayment.Party
  /-- Art. 3(1): the Member State of the court or tribunal seised. -/
  court : Country
  /-- Art. 2(1) and Art. 3(3): the date the claim form is received by the competent court. -/
  received : Date
  deriving Repr

/-- Art. 3(1) and (3): at least one party is domiciled or habitually resident in a Member State
    other than that of the court seised. -/
def Case.crossBorder (k : Case) : Bool :=
  k.claimant.otherMemberState k.court || k.defendant.otherMemberState k.court

/-- Arts. 2, 3 and 29: the case falls within the Regulation, under the text in force (the earlier
    limit, before Regulation 2015/2421, is not modelled). -/
def Case.inScope (k : Case) : Bool :=
  bound k.court && applies k.received && k.claim.inScope && k.crossBorder

/-! ## Commencement (Art. 4) -/

/-- Art. 4(3) and (4): what the court does with a claim form. -/
inductive Commencement where
  /-- Art. 5(2): the procedure goes on (answer form C). -/
  | proceed
  /-- Art. 4(4), first subparagraph: completion or rectification (form B). -/
  | rectify
  /-- Art. 4(4), second subparagraph: dismissal. -/
  | dismiss
  /-- Art. 4(3): outside the scope, national procedure. -/
  | nationalProcedure
  /-- Art. 4(3): outside the scope, claim withdrawn. -/
  | withdrawn
  deriving DecidableEq, Repr

/-- Art. 4(3) and (4): handling of a claim form. `formProper` says whether the form is properly
    filled in and the information adequate; `unfounded` whether the claim appears clearly
    unfounded or the application inadmissible. -/
def commence (k : Case) (formProper unfounded withdraws : Bool) : Commencement :=
  if !k.inScope then (if withdraws then .withdrawn else .nationalProcedure)
  else if unfounded then .dismiss
  else if !formProper then .rectify
  else .proceed

/-- Art. 4(4), second subparagraph: after a request to rectify, the application is dismissed
    unless completed or rectified within the period specified. -/
def afterRectification (rectifiedInTime : Bool) : Commencement :=
  if rectifiedInTime then .proceed else .dismiss

/-! ## Time limits (Arts. 5, 7 and 14) -/

/-- Art. 5(2): last day to dispatch the claim form and answer form to the defendant, 14 days from
    receipt of the properly filled in claim form. -/
def dispatchToDefendantBy (hol : List Date) (properReceipt : Date) : Nat :=
  periodEnd hol properReceipt (.days 14)

/-- Art. 5(3) and Art. 14(2): last day for the defendant's response, 30 days from service, plus
    any extension granted in exceptional circumstances. -/
def responseDeadline (hol : List Date) (service : Date) (extension : Nat := 0) : Nat :=
  periodEnd hol service (.days (30 + extension))

/-- Art. 5(3): a response submitted on `submitted` is in time. -/
def responseInTime (hol : List Date) (service submitted : Date) (extension : Nat := 0) : Bool :=
  decide (submitted.toDays ≤ responseDeadline hol service extension)

/-- Art. 5(4): last day to dispatch the response to the claimant, 14 days from its receipt. -/
def dispatchToClaimantBy (hol : List Date) (responseReceipt : Date) : Nat :=
  periodEnd hol responseReceipt (.days 14)

/-- Art. 5(5): last day for the decision on the value of a non-monetary claim, 30 days from the
    dispatch of the response to the claimant. -/
def scopeDecisionBy (hol : List Date) (dispatched : Date) : Nat :=
  periodEnd hol dispatched (.days 30)

/-- Art. 5(6), first subparagraph: last day to dispatch a counterclaim, 14 days from receipt. -/
def counterclaimDispatchBy (hol : List Date) (counterclaimReceipt : Date) : Nat :=
  periodEnd hol counterclaimReceipt (.days 14)

/-- Art. 5(6), second subparagraph: last day for the claimant's response to a counterclaim, 30
    days from service. -/
def counterResponseDeadline (hol : List Date) (service : Date) (extension : Nat := 0) : Nat :=
  periodEnd hol service (.days (30 + extension))

/-- Art. 7(1): last day for the court to give judgment or take a step under points (a) to (c),
    30 days from receipt of the response. -/
def conclusionBy (hol : List Date) (responseReceipt : Date) : Nat :=
  periodEnd hol responseReceipt (.days 30)

/-- Art. 7(1)(c): last day for the oral hearing, 30 days from the summons. -/
def hearingBy (hol : List Date) (summons : Date) : Nat :=
  periodEnd hol summons (.days 30)

/-- Art. 7(2): last day for the judgment, 30 days from the oral hearing. -/
def judgmentAfterHearingBy (hol : List Date) (hearing : Date) : Nat :=
  periodEnd hol hearing (.days 30)

/-- Art. 7(1): the step taken by the court after the response. -/
inductive Step where
  /-- Art. 7(1): judgment. -/
  | judgment
  /-- Art. 7(1)(a): demand for further details within `period` days. -/
  | furtherDetails (period : Nat)
  /-- Art. 7(1)(b): taking of evidence under Art. 9. -/
  | takeEvidence
  /-- Art. 7(1)(c): summons on `summons` to a hearing held on `hearing`. -/
  | summonHearing (summons hearing : Date)
  deriving DecidableEq, Repr

/-- Art. 7(1)(a) and (c): the step respects the 30-day limits (further details within at most 30
    days; hearing on or after the summons and within 30 days of it). -/
def Step.lawful (hol : List Date) : Step → Bool
  | .furtherDetails n => decide (n ≤ 30)
  | .summonHearing s h => decide (s.toDays ≤ h.toDays) && decide (h.toDays ≤ hearingBy hol s)
  | .judgment | .takeEvidence => true

/-- Art. 7(3): the court gives judgment on the claim because no response was received within the
    time limit of Art. 5(3) (with any extension under Art. 14(2)). -/
def defaultJudgment (hol : List Date) (service : Date) (response : Option Date)
    (extension : Nat := 0) : Bool :=
  match response with
  | some r => !responseInTime hol service r extension
  | none => true

/-- Arts. 4(4), 5, 7 and 18(2): the time limits of the Regulation. -/
inductive TimeLimit where
  /-- Art. 4(4): period set by the court to complete or rectify the claim form. -/
  | rectification
  /-- Art. 5(2): dispatch to the defendant. -/
  | dispatchToDefendant
  /-- Art. 5(3): defendant's response. -/
  | response
  /-- Art. 5(4): dispatch of the response to the claimant. -/
  | dispatchToClaimant
  /-- Art. 5(5): decision on the value of a non-monetary claim. -/
  | scopeDecision
  /-- Art. 5(6), first subparagraph: dispatch of a counterclaim. -/
  | counterclaimDispatch
  /-- Art. 5(6), second subparagraph: claimant's response to a counterclaim. -/
  | counterclaimResponse
  /-- Art. 7(1): judgment or other step after the response. -/
  | conclusion
  /-- Art. 7(1)(a): period for further details. -/
  | furtherDetails
  /-- Art. 7(1)(c): oral hearing after the summons. -/
  | hearing
  /-- Art. 7(2): judgment after the hearing. -/
  | judgmentAfterHearing
  /-- Art. 18(2): application for review. -/
  | review
  deriving DecidableEq, Repr

/-- Arts. 5, 7 and 18(2): the length of each statutory period in days (`none` for the period of
    Art. 4(4), which the court specifies; Art. 7(1)(a) gives a maximum). -/
def TimeLimit.days : TimeLimit → Option Nat
  | .rectification => none
  | .dispatchToDefendant | .dispatchToClaimant | .counterclaimDispatch => some 14
  | _ => some 30

/-- Art. 14(2): the court may extend, in exceptional circumstances, the limits of Arts. 4(4),
    5(3), 5(6) and 7(1); Art. 18(2): the review period cannot be extended. -/
def TimeLimit.extendable : TimeLimit → Bool
  | .rectification | .response | .counterclaimResponse | .conclusion | .furtherDetails
  | .hearing => true
  | _ => false

/-- Art. 14(3): the limits of Art. 5(2) to (6) and Art. 7 addressed to the court, which become "as
    soon as possible" if they cannot be respected in exceptional circumstances. -/
def TimeLimit.courtLimit : TimeLimit → Bool
  | .dispatchToDefendant | .dispatchToClaimant | .scopeDecision | .counterclaimDispatch
  | .conclusion | .hearing | .judgmentAfterHearing => true
  | _ => false

/-! ## Counterclaims (Art. 5(7)) -/

/-- Arts. 4(3) and 5(7): the procedure in which the claim (and any counterclaim) is dealt with. -/
inductive Track where
  /-- European Small Claims Procedure. -/
  | european
  /-- Relevant national procedural law of the Member State of the procedure. -/
  | national
  deriving DecidableEq, Repr

/-- Arts. 4(3) and 5(7): a claim outside the scope, or a counterclaim whose value exceeds the
    limit, takes claim and counterclaim to national procedure. -/
def track (k : Case) (counterclaim : Option Claim) : Track :=
  if !k.inScope then .national
  else match counterclaim with
    | some c => if c.withinLimit then .european else .national
    | none => .european

/-! ## Oral hearing and evidence (Arts. 5(1a), 8, 9 and 10) -/

/-- Art. 5(1a): an oral hearing is held if the court cannot give judgment on the written
    evidence, or if a party requests one and the court does not refuse it as unnecessary. -/
def oralHearing (writtenInsufficient partyRequests refusedAsUnnecessary : Bool) : Bool :=
  writtenInsufficient || (partyRequests && !refusedAsUnnecessary)

/-- Art. 8: how a hearing is held. -/
inductive HearingMode where
  /-- Art. 8(1): distance communication technology (videoconference, teleconference). -/
  | distance
  /-- Art. 8(1) and (3): physical presence. -/
  | physical
  deriving DecidableEq, Repr

/-- Art. 8(1): the hearing is held by distance communication technology if available to the
    court, unless inappropriate for the fair conduct of the proceedings. -/
def hearingMode (technologyAvailable inappropriate : Bool) : HearingMode :=
  if technologyAvailable && !inappropriate then .distance else .physical

/-- Art. 8(2): a party summoned to be physically present may request distance technology if it
    is available, on the ground that physical presence would be disproportionate to the claim. -/
def distanceRequestGrounded (technologyAvailable disproportionate : Bool) : Bool :=
  technologyAvailable && disproportionate

/-- Art. 9(4): expert evidence or oral testimony only if judgment cannot be given on the basis of
    other evidence. -/
def expertOrOralEvidenceAllowed (otherEvidenceSufficient : Bool) : Bool :=
  !otherEvidenceSufficient

/-- Art. 10: representation by a lawyer or other legal professional is not mandatory. -/
def representationMandatory : Bool := false

/-! ## Service (Art. 13) -/

/-- Art. 13(1) and (4): methods of service of the claim form, answer form, counterclaim and
    judgment. -/
inductive ServiceMethod where
  /-- Art. 13(1)(a): postal service. -/
  | postal
  /-- Art. 13(1)(b): electronic service under Arts. 19 and 19a of Regulation 2020/1784. -/
  | electronic
  /-- Art. 13(1)(c): the European electronic access point (Regulation 2023/2844). -/
  | accessPoint
  /-- Art. 13(4): a method of Art. 13 or 14 of Regulation 1896/2006. -/
  | orderForPaymentMethod
  deriving DecidableEq, Repr

/-- Art. 13(1) and (4): whether service by method `m` is valid. `consent` is the addressee's
    prior express consent to the access point; `art13_1Possible` whether service under
    Art. 13(1) is possible; `acknowledged` whether there is an acknowledgment of receipt with
    the date. -/
def ServiceMethod.valid (consent art13_1Possible acknowledged : Bool) : ServiceMethod → Bool
  | .postal | .electronic => acknowledged
  | .accessPoint => consent && acknowledged
  | .orderForPaymentMethod => !art13_1Possible

/-! ## Enforceability, fees and costs (Arts. 15, 15a and 16) -/

/-- Art. 15(1): a judgment given is enforceable notwithstanding any possible appeal. -/
def enforceableInOrigin (judgmentGiven _appealPending : Bool) : Bool := judgmentGiven

/-- Art. 15(1): no security may be required for enforceability. -/
def securityForEnforceability : Bool := false

/-- Art. 15a(1): court fees are lawful if not disproportionate and not higher than those for
    national simplified court procedures (amounts in cents). -/
def feeCompliant (fee nationalSimplifiedFee : Nat) (disproportionate : Bool) : Bool :=
  !disproportionate && decide (fee ≤ nationalSimplifiedFee)

/-- Art. 16: the outcome of the proceedings. -/
inductive Outcome where
  /-- The claimant succeeds in full. -/
  | claimantWins
  /-- The defendant succeeds in full (claim dismissed). -/
  | defendantWins
  /-- Each party succeeds in part (C-554/17). -/
  | partialSuccess
  deriving DecidableEq, Repr

/-- Art. 16: who bears the costs. -/
inductive CostBearer where
  /-- The claimant bears the costs. -/
  | claimant
  /-- The defendant bears the costs. -/
  | defendant
  /-- C-554/17: national law may let each party bear its own costs or apportion them. -/
  | nationalLaw
  deriving DecidableEq, Repr

/-- Art. 16, first sentence: the unsuccessful party bears the costs; partial success is left to
    national law (C-554/17). -/
def costBearer : Outcome → CostBearer
  | .claimantWins => .defendant
  | .defendantWins => .claimant
  | .partialSuccess => .nationalLaw

/-- Art. 16: the costs of the successful party, in cents. -/
structure Costs where
  /-- Costs incurred. -/
  incurred : Nat
  /-- Art. 16, second sentence: the part unnecessarily incurred or disproportionate to the
      claim (finding). -/
  excluded : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 16, second sentence: the costs awarded to the successful party. -/
def Costs.award (c : Costs) : Nat := c.incurred - c.excluded

/-! ## Review (Art. 18) -/

/-- Art. 18(1): facts relevant to a review. -/
structure ReviewGrounds where
  /-- Art. 18(1): the defendant entered an appearance (then no review). -/
  enteredAppearance : Bool := false
  /-- Art. 18(1)(a): the claim form was not served in sufficient time to arrange a defence. -/
  notServedInTime : Bool := false
  /-- Art. 18(1)(a): an oral hearing took place and the defendant was not summoned in
      sufficient time to arrange a defence. -/
  notSummonedInTime : Bool := false
  /-- Art. 18(1)(b): prevented by force majeure or extraordinary circumstances, without fault. -/
  forceMajeure : Bool := false
  /-- Art. 18(1), last part: he failed to challenge the judgment when it was possible. -/
  failedToChallenge : Bool := false
  /-- Art. 18(1)(a): the manner of serving the claim form prevented the defendant from
      arranging a defence, even if it arrived on time. -/
  claimServicePreventedDefence : Bool := false
  /-- Art. 18(1)(a): an oral hearing took place and the manner of summoning the defendant
      prevented the defendant from arranging a defence, even if the summons arrived on time. -/
  hearingSummonsPreventedDefence : Bool := false
  deriving DecidableEq, Repr

/-- Art. 18(1): a review is justified. -/
def ReviewGrounds.justified (g : ReviewGrounds) : Bool :=
  let claimDefect := g.notServedInTime || g.claimServicePreventedDefence
  let hearingDefect := g.notSummonedInTime || g.hearingSummonsPreventedDefence
  !g.enteredAppearance && (claimDefect || hearingDefect || g.forceMajeure) && !g.failedToChallenge

/-- Art. 18(2): both effective acquaintance with the judgment and ability to react are needed.
    The first enforcement measure making any of the defendant's property non-disposable starts
    the period sooner if it precedes the day both conditions hold. -/
def reviewStart (acquainted : Date) (firstMeasure : Option Date)
    (ableToReactOn : Date := acquainted) : Date :=
  let ready := if ableToReactOn.toDays < acquainted.toDays then acquainted else ableToReactOn
  match firstMeasure with
  | some m => if m.toDays < ready.toDays then m else ready
  | none => ready

/-- Art. 18(2): last day to apply for a review, 30 days from the start, never extended. -/
def reviewDeadline (hol : List Date) (acquainted : Date) (firstMeasure : Option Date)
    (ableToReactOn : Date := acquainted) : Nat :=
  periodEnd hol (reviewStart acquainted firstMeasure ableToReactOn) (.days 30)

/-- Art. 18(2): an application lodged on `applied` is in time. -/
def reviewInTime (hol : List Date) (acquainted : Date) (firstMeasure : Option Date)
    (applied : Date) (ableToReactOn : Date := acquainted) : Bool :=
  decide (applied.toDays ≤ reviewDeadline hol acquainted firstMeasure ableToReactOn)

/-- Art. 18(3): the effect of an application for review. -/
inductive ReviewResult where
  /-- Art. 18(3), first subparagraph: the judgment remains in force. -/
  | remainsInForce
  /-- Art. 18(3), second subparagraph: the judgment is null and void. -/
  | nullAndVoid
  deriving DecidableEq, Repr

/-- Art. 18(2) and (3): outcome of a review application lodged on `applied`. -/
def review (hol : List Date) (acquainted : Date) (firstMeasure : Option Date) (applied : Date)
    (g : ReviewGrounds) (ableToReactOn : Date := acquainted) : ReviewResult :=
  if reviewInTime hol acquainted firstMeasure applied ableToReactOn && g.justified then .nullAndVoid
  else .remainsInForce

/-! ## Recognition and enforcement (Arts. 20 to 23a) -/

/-- Art. 20(1): a judgment given in Member State `origin` is recognised and enforced in another
    Member State `enforcement` without a declaration of enforceability. -/
def recognisedWithoutDeclaration (origin enforcement : Country) : Bool :=
  bound origin && bound enforcement && origin != enforcement

/-- Art. 20(1): there is no possibility of opposing recognition. -/
def recognitionOpposable : Bool := false

/-- Art. 20(2): the extra cost of the certificate (form D), in cents. -/
def certificateExtraCost : Nat := 0

/-- Art. 21(2): the file for enforcement (copy of the judgment, the certificate of Art. 20(2) and,
    where necessary, its translation) is complete; same structure as Art. 20(2) of Regulation
    805/2004. -/
def enforcementFileComplete (f : EnforcementOrder.EnforcementFile) : Bool := f.complete

/-- Art. 21(3): an authorised representative or a postal address in the Member State of
    enforcement may not be required (other than with enforcement agents). -/
def representativeOrAddressRequired : Bool := false

/-- Art. 21(4): security may not be required on the ground of foreign nationality or of not being
    domiciled or resident in the Member State of enforcement. -/
def securityRequirable (onForeignGround : Bool) : Bool :=
  EnforcementOrder.securityRequirable onForeignGround

/-- Art. 22(1): enforcement is refused, on application by the debtor, for an irreconcilable
    earlier judgment meeting conditions (a) to (c) (same test as Art. 22(1) of Regulation
    1896/2006). -/
def enforcementRefused (debtorApplied : Bool) (earlier : Option OrderForPayment.EarlierDecision) :
    Bool :=
  debtorApplied && match earlier with
    | some e => e.refuses
    | none => false

/-- Art. 22(2): the judgment may never be reviewed as to its substance. -/
def substanceReviewable : Bool := false

/-- Art. 23 (and Art. 15(2)): a measure is available, on application by the debtor, where the
    judgment was challenged, a challenge is still possible, or review under Art. 18 was applied
    for; a stay (point (c)) also needs exceptional circumstances. -/
def stayAvailable (challenged challengePossible reviewApplied exceptional : Bool) :
    OrderForPayment.StayMeasure → Bool
  | .protectiveOnly | .security => challenged || challengePossible || reviewApplied
  | .stay => (challenged || challengePossible || reviewApplied) && exceptional

/-- Art. 23a: a court settlement approved or concluded in the procedure and enforceable in the
    Member State of the procedure is recognised and enforced as a judgment. -/
def settlementRecognised (origin enforcement : Country) (approvedInProcedure enforceable : Bool) :
    Bool :=
  approvedInProcedure && enforceable && recognisedWithoutDeclaration origin enforcement

/-! ## Link with the European order for payment (Art. 17(1)(a) of Regulation 1896/2006) -/

/-- Arts. 2 and 3: after opposition to a European order for payment, the claim can continue in
    the Small Claims Procedure only if it is within this Regulation. -/
def eopContinuation (hol : List Date) (a : OrderForPayment.Application) (service : Date)
    (sent : Option Date) (k : Case) : OrderForPayment.Continuation :=
  OrderForPayment.continuation hol a service sent k.inScope

/-! ## Theorems -/

/-- Art. 29: the Regulation entered into force on 1 August 2007. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2007, 8, 1⟩ := by decide

/-- Art. 2(1): a claim whose value exceeds EUR 5 000 is outside the scope. -/
theorem above_limit_out_of_scope (c : Claim) (h : limit < c.principal) : c.inScope = false := by
  have h' : ¬ c.principal ≤ limit := by omega
  simp [Claim.inScope, Claim.withinLimit, Claim.value, h']

/-- Art. 2(1): a claim whose value exceeds EUR 5 000 is outside the scope whatever the interest,
    expenses and disbursements claimed. -/
theorem above_limit_out_of_scope_any_interest (c : Claim) (h : limit < c.principal)
    (i e d : Nat) :
    ({ c with interest := i, expenses := e, disbursements := d } : Claim).inScope = false :=
  above_limit_out_of_scope _ h

/-- Art. 2(1): interest, expenses and disbursements never change whether a claim is in scope. -/
theorem inScope_interest_irrelevant (c : Claim) (i e d : Nat) :
    ({ c with interest := i, expenses := e, disbursements := d } : Claim).inScope = c.inScope :=
  rfl

/-- Art. 2(1): interest never pushes a claim out of scope. -/
theorem interest_never_excludes (c : Claim) (h : c.inScope = true) (i e d : Nat) :
    ({ c with interest := i, expenses := e, disbursements := d } : Claim).inScope = true := by
  rw [inScope_interest_irrelevant]; exact h

/-- Arts. 2(1) and 3: the same holds for the whole case: interest, expenses and disbursements do
    not affect whether the Regulation applies. -/
theorem case_inScope_interest_irrelevant (k : Case) (i e d : Nat) :
    ({ k with claim := { k.claim with interest := i, expenses := e, disbursements := d } } :
      Case).inScope = k.inScope :=
  rfl

/-- Art. 2(1): exactly EUR 5 000 does not exceed the limit. -/
theorem limit_in_scope : ({ principal := limit } : Claim).inScope = true := by decide

/-- Art. 2(1): one cent more is outside the scope. -/
theorem limit_succ_out : ({ principal := limit + 1 } : Claim).inScope = false := by decide

/-- Art. 2(1): a claim with a smaller value and the same subject matter stays in scope. -/
theorem inScope_of_le (c d : Claim) (hm : d.matter = c.matter) (hv : d.principal ≤ c.principal)
    (h : c.inScope = true) : d.inScope = true := by
  simp only [Claim.inScope, Claim.withinLimit, Claim.value, Bool.and_eq_true, hm] at h ⊢
  exact ⟨h.1, decide_eq_true (Nat.le_trans hv (of_decide_eq_true h.2))⟩

/-- Helper for Art. 2(1): a claim whose principal is EUR 5 000 with EUR 1 200 interest. -/
def interestHeavy : Claim := { principal := 500000, interest := 120000 }

/-- Art. 2(1), counterexample: the total sum claimed may exceed EUR 5 000 while the claim is in
    scope, because interest is excluded from the value. -/
theorem total_above_limit_in_scope :
    limit < interestHeavy.total ∧ interestHeavy.inScope = true := by decide

/-- Art. 2(2)(i): a monetary claim from a tenancy of immovable property is in scope, other
    tenancy matters are not. -/
theorem tenancy_monetary_only :
    Matter.tenancyMonetary.inScope = true ∧ Matter.tenancy.inScope = false := by decide

/-- Art. 3(1) and C-627/17: if claimant and defendant are both domiciled and habitually resident
    in the Member State of the court, the case is not cross-border and is out of scope. -/
theorem same_state_out_of_scope (k : Case) (h1 : k.claimant.domicile = k.court)
    (h2 : k.claimant.habitualResidence = k.court) (h3 : k.defendant.domicile = k.court)
    (h4 : k.defendant.habitualResidence = k.court) : k.inScope = false := by
  simp [Case.inScope, Case.crossBorder, OrderForPayment.Party.otherMemberState, h1, h2, h3, h4]

/-- Art. 3(1): a cross-border element is necessary for the scope. -/
theorem inScope_crossBorder (k : Case) (h : k.inScope = true) : k.crossBorder = true := by
  simp only [Case.inScope, Bool.and_eq_true] at h
  exact h.2

/-- Art. 4(3): a claim outside the scope never proceeds in the European procedure. -/
theorem commence_out_of_scope (k : Case) (f u w : Bool) (h : k.inScope = false) :
    commence k f u w ≠ .proceed := by
  unfold commence
  cases w <;> simp [h]

/-- Art. 4(3) and 4(4): the procedure goes on only for a case in scope with a proper form. -/
theorem proceed_iff (k : Case) (f u w : Bool) :
    commence k f u w = .proceed ↔ k.inScope = true ∧ u = false ∧ f = true := by
  unfold commence
  cases hk : k.inScope <;> cases u <;> cases f <;> cases w <;> simp

/-- Art. 5(7): a counterclaim above the limit takes the case to national procedure, whatever the
    claim. -/
theorem counterclaim_above_limit_national (k : Case) (c : Claim) (h : limit < c.principal) :
    track k (some c) = .national := by
  have h' : ¬ c.principal ≤ limit := by omega
  unfold track
  cases k.inScope <;> simp [Claim.withinLimit, Claim.value, h']

/-- Arts. 4(3) and 5(7): the European procedure is used only for a case in scope. -/
theorem european_requires_scope (k : Case) (c : Option Claim) (h : track k c = .european) :
    k.inScope = true := by
  unfold track at h
  cases hk : k.inScope
  · simp [hk] at h
  · rfl

/-- Art. 5(3): the defendant has at least 30 days (plus any extension) from service. -/
theorem responseDeadline_ge (hol : List Date) (s : Date) (ext : Nat) :
    s.toDays + 30 + ext ≤ responseDeadline hol s ext := by
  have := days_le_periodEnd hol s (30 + ext)
  unfold responseDeadline
  omega

/-- Art. 5(3): a later service never brings the response deadline forward. -/
theorem responseDeadline_mono (hol : List Date) {a b : Date} (h : a ≤ b) (ext : Nat) :
    responseDeadline hol a ext ≤ responseDeadline hol b ext :=
  periodEnd_days_mono h hol (30 + ext)

/-- Art. 5(3) and 7(3): a response submitted within 30 days of service prevents a default
    judgment. -/
theorem no_default_if_within (hol : List Date) (s r : Date) (h : r.toDays ≤ s.toDays + 30) :
    defaultJudgment hol s (some r) = false := by
  have := responseDeadline_ge hol s 0
  simp only [defaultJudgment, responseInTime, Bool.not_eq_false', decide_eq_true_eq]
  omega

/-- Art. 7(3): without a response, the court gives judgment. -/
theorem default_without_response (hol : List Date) (s : Date) (ext : Nat) :
    defaultJudgment hol s none ext = true := rfl

/-- Arts. 5(4) and 7(1): the last day to dispatch the response to the claimant never falls after
    the last day for the court's judgment or step, both running from receipt of the response. -/
theorem dispatch_before_conclusion (hol : List Date) (r : Date) :
    dispatchToClaimantBy hol r ≤ conclusionBy hol r := by
  unfold dispatchToClaimantBy conclusionBy periodEnd
  simp only [Period.lastDay, Period.twoDaysOrMore]
  have h1 := nextWorkingDay_mono hol (show r.toDays + 14 ≤ r.toDays + 30 by omega)
  simp only [show (14 ≥ 2) = True from by decide, show (30 ≥ 2) = True from by decide,
    decide_true, ite_true]
  omega

/-- Art. 7(1)(a): a period for further details longer than 30 days is unlawful. -/
theorem furtherDetails_le_30 (hol : List Date) (n : Nat) (h : (Step.furtherDetails n).lawful hol = true) :
    n ≤ 30 := by
  simpa [Step.lawful] using h

/-- Art. 18(2): the review period cannot be extended. -/
theorem review_not_extendable : TimeLimit.review.extendable = false := rfl

/-- Art. 14(2) and (3): no time limit is both extendable under Art. 14(2) and outside the
    statutory lengths of 14 or 30 days, except the period the court sets under Art. 4(4). -/
theorem extendable_days (t : TimeLimit) (h : t.extendable = true) :
    t.days = none ∨ t.days = some 30 := by
  cases t <;> simp_all [TimeLimit.extendable, TimeLimit.days]

/-- Art. 18(2): an enforcement measure can only bring the review deadline forward. -/
theorem reviewDeadline_measure_le (hol : List Date) (a m : Date) (ableToReactOn : Date := a) :
    reviewDeadline hol a (some m) ableToReactOn ≤ reviewDeadline hol a none ableToReactOn := by
  simp only [reviewDeadline, reviewStart]
  generalize (if ableToReactOn.toDays < a.toDays then a else ableToReactOn) = ready
  split
  · rename_i h
    exact periodEnd_days_mono (show m ≤ ready from Nat.le_of_lt h) hol 30
  · exact Nat.le_refl _

/-- Art. 18(2): without a qualifying enforcement measure the defendant has a full 30 days
    after both effective knowledge of the judgment and the ability to react. -/
theorem reviewDeadline_ge_both (hol : List Date) (a ableToReactOn : Date) :
    max a.toDays ableToReactOn.toDays + 30 ≤ reviewDeadline hol a none ableToReactOn := by
  simp only [reviewDeadline, reviewStart]
  split
  · have := days_le_periodEnd hol a 30
    omega
  · have := days_le_periodEnd hol ableToReactOn 30
    omega

/-- Art. 18(2): the defendant has at least 30 days from acquaintance, if no enforcement measure
    was taken earlier. -/
theorem reviewDeadline_ge (hol : List Date) (a : Date) :
    a.toDays + 30 ≤ reviewDeadline hol a none := by
  simpa using reviewDeadline_ge_both hol a a

/-- Art. 18(1) and (3): a defendant who entered an appearance cannot have the judgment set
    aside. -/
theorem appearance_bars_review (hol : List Date) (a : Date) (m : Option Date) (d : Date)
    (g : ReviewGrounds) (h : g.enteredAppearance = true) (ableToReactOn : Date := a) :
    review hol a m d g ableToReactOn = .remainsInForce := by
  simp [review, ReviewGrounds.justified, h]

/-- Art. 18(1), last clause, and Art. 18(3): a defendant who failed to challenge the judgment
    when that was possible cannot have it set aside under any of the review grounds. -/
theorem failure_to_challenge_bars_review (hol : List Date) (a : Date) (m : Option Date) (d : Date)
    (g : ReviewGrounds) (h : g.failedToChallenge = true) (ableToReactOn : Date := a) :
    review hol a m d g ableToReactOn = .remainsInForce := by
  simp [review, ReviewGrounds.justified, h]

/-- Art. 18(3): a late application leaves the judgment in force whatever the grounds. -/
theorem late_review_in_force (hol : List Date) (a : Date) (m : Option Date) (d : Date)
    (g : ReviewGrounds) (h : reviewInTime hol a m d = false) :
    review hol a m d g = .remainsInForce := by
  simp [review, h]

/-- Art. 16, second sentence: the award never exceeds the costs incurred. -/
theorem award_le_incurred (c : Costs) : c.award ≤ c.incurred := by
  unfold Costs.award; omega

/-- Art. 16, second sentence: excluding more costs never increases the award. -/
theorem award_antitone (n : Nat) {e₁ e₂ : Nat} (h : e₁ ≤ e₂) :
    ({ incurred := n, excluded := e₂ } : Costs).award ≤
      ({ incurred := n, excluded := e₁ } : Costs).award := by
  simp only [Costs.award]; omega

/-- Art. 16, first sentence: after full success the other party bears the costs, never the
    winner. -/
theorem loser_pays : costBearer .claimantWins = .defendant ∧
    costBearer .defendantWins = .claimant := ⟨rfl, rfl⟩

/-- Art. 15(1): enforceability does not depend on a pending appeal. -/
theorem enforceable_despite_appeal (g : Bool) :
    enforceableInOrigin g true = enforceableInOrigin g false := rfl

/-- Art. 20(1): Denmark is not a Member State of enforcement under the Regulation (original
    Art. 2(3), recital 38; recital 26 of Regulation 2015/2421). -/
theorem denmark_no_recognition (c : Country) : recognisedWithoutDeclaration c .DK = false := by
  simp [recognisedWithoutDeclaration, bound, OrderForPayment.bound]

/-- Art. 23: where Art. 23 of Regulation 1896/2006 allows a measure (after a review application),
    Art. 23 of this Regulation allows it too; its triggers are wider. -/
theorem stay_wider_than_eop (r e c p : Bool) (m : OrderForPayment.StayMeasure)
    (h : OrderForPayment.stayAvailable r e m = true) : stayAvailable c p r e m = true := by
  cases m <;> cases r <;> cases e <;> cases c <;> cases p <;>
    simp_all [OrderForPayment.stayAvailable, stayAvailable]

/-- Art. 23, counterexample to the converse: a challenge still possible allows protective
    measures here, but not under Art. 23 of Regulation 1896/2006. -/
theorem stay_strictly_wider :
    stayAvailable false true false false .protectiveOnly = true ∧
      OrderForPayment.stayAvailable false false .protectiveOnly = false := ⟨rfl, rfl⟩

/-- Art. 22(1): without an application by the debtor, enforcement is never refused. -/
theorem no_refusal_without_application (e : Option OrderForPayment.EarlierDecision) :
    enforcementRefused false e = false := rfl

/-- Art. 17(1)(a) of Regulation 1896/2006 read with Arts. 2 and 3: an opposed order for payment
    continues in the Small Claims Procedure only if the case is within this Regulation. -/
theorem eop_smallClaims_requires_scope (hol : List Date) (a : OrderForPayment.Application)
    (service : Date) (sent : Option Date) (k : Case)
    (h : eopContinuation hol a service sent k = .smallClaims) : k.inScope = true := by
  cases hk : k.inScope with
  | true => rfl
  | false =>
    exfalso
    unfold eopContinuation OrderForPayment.continuation at h
    rw [hk] at h
    cases sent with
    | none => cases h
    | some s =>
      simp only [Bool.and_false] at h
      split at h <;> (try split at h) <;> (try split at h) <;> simp_all

/-- Non-vacuity witness, Arts. 2 and 3: a German consumer sues a French seller in France for
    EUR 1 500 plus interest. -/
def witness : Case where
  claim := { principal := 150000, interest := 9000 }
  claimant := { domicile := .DE }
  defendant := { domicile := .FR }
  court := .FR
  received := ⟨2026, 3, 2⟩

/-- Arts. 2 and 3, non-vacuity: the witness case is within the Regulation. -/
theorem witness_inScope : witness.inScope = true := by decide

end EuLaw.CivilJustice.SmallClaims
