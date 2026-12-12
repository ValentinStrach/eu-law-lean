import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.CriminalProcedure.PresumptionOfInnocence
import EuLawLean.CriminalProcedure.VictimsRights

/-!
# Directive 2011/99/EU: the European protection order

Source: Directive 2011/99/EU of the European Parliament and of the Council of 13 December 2011
on the European protection order, OJ L 338, 21.12.2011, p. 2, ELI
<http://data.europa.eu/eli/dir/2011/99/oj>, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32011L0099>). Version used: the original text
`32011L0099`, which is the latest consolidated version recorded.

## Amendment checked: Directive (EU) 2023/2843

CELLAR records one amending act, Directive (EU) 2023/2843 of 13 December 2023 (OJ L, 2023/2843,
27.12.2023), on the digitalisation of judicial cooperation, read on CELLAR
(<http://publications.europa.eu/resource/celex/32023L2843>). Its Art. 10 replaces Art. 8(1)
(transmission "in accordance with Article 16a" instead of "by any means which leaves a written
record"), replaces Art. 8(3) and Art. 9(4) (the words "by any means which leaves a written record"
are dropped) and inserts Art. 16a (official communication through the decentralised IT system of
Art. 3 of Regulation (EU) 2023/2844). Under its Art. 13, Member States apply those changes from
the first day of the month following the period of two years after the entry into force of the
implementing act referred to in Art. 10(3)(b) of Regulation (EU) 2023/2844. That implementing act
was not read in this run, so its date is a parameter (`wording`); the module models the 2011
wording of Arts. 8 and 9(4), and records only the choice of channel under each wording. Art. 16a
is not in the article list of the version used and is not counted as covered.

Pending proposals were not checked against their text; none is modelled. CELLAR links no
judgment of the Court of Justice to the Directive; none is cited.

## Addressees

Denmark is not bound (recital 42, Protocol No 22). Ireland did not take part in the adoption and
is not bound (recital 41, Protocol No 21, "without prejudice to Article 4 of that Protocol"). The
United Kingdom took part (recital 40); it is no longer a Member State and is not modelled. The
`State` type of `PresumptionOfInnocence` is reused; for this Directive `bound` coincides with the
`State.bound` of that module.

## Criminal and civil protection measures

The Directive covers protection measures adopted in criminal matters only (recital 10). Recital 5
announces a complementary mechanism for civil matters: that is Regulation (EU) No 606/2013 on
mutual recognition of protection measures in civil matters, read on CELLAR
(<http://publications.europa.eu/resource/celex/32013R0606>): its recital 9 states that it
applies only to protection measures ordered in civil matters and that measures adopted in
criminal matters are covered by Directive 2011/99/EU; its Art. 2(1) limits it to civil matters;
its Art. 22 makes it apply from 11 January 2015, the transposition date of this Directive. The
Directive does not refer to the Regulation (Art. 20 names only Regulation 44/2001, Regulation
2201/2003 and the 1996 and 1980 Hague Conventions). Only the dispatch between the two instruments
is modelled (`instrument`), not the Regulation itself.

## Checked figures and rules

* Art. 1 and Art. 2(2): the protected interests are life, physical or psychological integrity,
  dignity, personal liberty and sexual integrity; the protection measure is a decision in
  criminal matters imposing at least one Art. 5 prohibition or restriction.
* Art. 2: definitions of the EPO, protection measure, protected person, person causing danger,
  issuing State, executing State and State of supervision.
* Art. 5: an EPO requires a protection measure previously adopted in the issuing State with at
  least one of (a) a prohibition from entering localities, places or defined areas, (b) a
  prohibition or regulation of contact in any form, (c) a prohibition or regulation on
  approaching closer than a prescribed distance. Point (a) is a prohibition only.
* Art. 6(1): the protected person resides or decides to reside, or stays or decides to stay, in
  another Member State; 6(2): only at the request of the protected person, after verifying
  Art. 5; 6(3): request to the issuing or the executing State, the latter transfers it as soon as
  possible; 6(4): right to be heard and to challenge; 6(5): information on the EPO when a measure
  with an Art. 5 restriction is adopted; 6(6): guardian or representative; 6(7): remedies on
  rejection.
* Art. 7: points (a) to (k) of content, with the form of Annex I (boxes (a) to (k)).
* Art. 8: transmission leaving a written record (2011 wording); forwarding by an authority that
  has no competence, with information to the issuing State (8(3)).
* Art. 9: recognition without undue delay and any measure available in a similar national case,
  criminal, administrative or civil (9(1)); correspondence to the highest degree possible
  (9(2)); information of three addressees, address withheld from the person causing danger unless
  necessary for enforcement (9(3)); incomplete information and a reasonable period (9(4)).
* Art. 10(1): nine optional grounds for non-recognition, points (a) to (i); 10(2): three duties
  on refusal.
* Art. 11: the law of the executing State governs (11(1)); on breach, criminal penalties if the
  breach is an offence there (a), non-criminal decisions (b), urgent and provisional measures (c);
  report to the issuing State where no measure is available in a similar case (11(3)).
* Art. 12: notification of breach with the Annex II form.
* Art. 13(1): exclusive competence of the issuing State to renew, review, modify, revoke and
  withdraw, and to impose a custodial measure after revocation (Framework Decisions 2008/947 and
  2009/829 only); 13(6): the executing State discontinues on revocation or withdrawal once duly
  notified; 13(7): on modification, it modifies or refuses the modified restriction.
* Art. 14(1): four optional grounds of discontinuation, (a) to (d); 14(2): immediate information;
  14(3): optional consultation before ground (b).
* Art. 17: translation into an official language of the executing State or a language it
  accepts by declaration; Art. 18: costs borne by the executing State except those arising
  exclusively in the issuing State.
* Art. 19(3): existing agreements notified by 11 April 2012, new ones within three months of
  signature. Art. 21(1): transposition by 11 January 2015. Art. 23: Commission report by
  11 January 2016. Art. 24: entry into force on the twentieth day after publication
  (21 December 2011), that is 10 January 2012.

## Assumptions

* Art. 7(a): "minor" is not defined; it is read as below 18 (`VictimsRights.isChild`).
* Art. 7(b): the date of arrival is required only if known, following box (b) of Annex I
  ("if known"), although Art. 7(b) places "if known" after the periods of stay.
* Art. 8(1), 2011 wording: the decentralised IT system leaves a written record and is accepted;
  under the 2023 wording only that system is compliant (the exceptions of Art. 3 of Regulation
  2023/2844 were not read and are not modelled).
* Art. 10(1)(a): the ground is assessed on the EPO as completed: it is available if the EPO was
  incomplete on receipt and was not completed, or was completed after the time limit set under
  Art. 9(4); without a time limit, a late completion still cures it.
* Art. 12: the notification goes to the State of supervision where a judgment or decision under
  Framework Decision 2008/947 or 2009/829 has been transferred to one, otherwise to the issuing
  State.
* Art. 13(6) and (7): renewal and review do not by themselves change the measures in the
  executing State.
* Qualitative duties (the factors of Art. 6(1), the correspondence of Art. 9(2), priority under
  Art. 15, consultations under Art. 16) are inputs, not computed.

Not modelled: the designation of authorities and central authorities (Arts. 3 and 4), the
enquiries through the European Judicial Network (Art. 8(2)), the transfer of decisions under the
Framework Decisions themselves (Art. 13(3)), data collection (Art. 22).
-/

namespace EuLaw.CriminalProcedure.ProtectionOrder

open EuLaw.Time
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)

/-! ## Dates and addressees (Arts. 19, 21, 23 to 25) -/

/-- Art. 24 and the OJ reference: publication in OJ L 338 of 21 December 2011. -/
def publication : Date := ⟨2011, 12, 21⟩

/-- Art. 24: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication (some .twentiethDay)

/-- Art. 19(3): existing agreements to be kept are notified by 11 April 2012. -/
def agreementsNotificationDeadline : Date := ⟨2012, 4, 11⟩

/-- Art. 19(3): a new agreement is notified within three months of its signature. -/
def newAgreementNotificationDeadline (signed : Date) : Date := signed.addMonths 3

/-- Art. 21(1): transposition by 11 January 2015. -/
def transpositionDeadline : Date := ⟨2015, 1, 11⟩

/-- Art. 23: Commission report on the application of the Directive by 11 January 2016. -/
def reviewReportDue : Date := ⟨2016, 1, 11⟩

/-- Art. 21(1): the national provisions must be in force from the transposition date. -/
def obligationsApply (d : Date) : Bool := decide (transpositionDeadline ≤ d)

/-- Art. 25 with recitals 41 and 42: the Directive binds the Member States except Denmark
    (Protocol No 22) and Ireland (Protocol No 21). -/
def bound : State → Bool
  | .denmark => false
  | .ireland => false
  | .otherMemberState => true

/-- Art. 24: the Directive entered into force on 10 January 2012. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2012, 1, 10⟩ := by decide

/-- Arts. 19, 21, 23 and 24: the dates are in order. -/
theorem dates_in_order :
    publication < entryIntoForce ∧ entryIntoForce < agreementsNotificationDeadline ∧
      agreementsNotificationDeadline < transpositionDeadline ∧
      transpositionDeadline < reviewReportDue := by
  decide

/-- Art. 21(1): once the obligations apply, they keep applying. -/
theorem obligationsApply_mono {d d' : Date} (h : d ≤ d') (hd : obligationsApply d = true) :
    obligationsApply d' = true := by
  unfold obligationsApply at *
  simp only [decide_eq_true_eq] at *
  exact Nat.le_trans hd h

/-- Art. 25 with recitals 41 and 42: the same addressees as Directive (EU) 2016/343. -/
theorem bound_eq_presumption (s : State) : bound s = s.bound := by
  cases s <;> rfl

/-! ## Directive (EU) 2023/2843: digital communication -/

/-- Art. 16 of Directive 2023/2843 and the OJ reference: publication on 27 December 2023. -/
def amendmentPublication : Date := ⟨2023, 12, 27⟩

/-- Art. 16 of Directive 2023/2843: entry into force on the twentieth day after publication. -/
def amendmentInForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce amendmentPublication (some .twentiethDay)

/-- Art. 13 of Directive 2023/2843: its Art. 10 applies from the first day of the month
    following the period of two years after the entry into force of the implementing act of
    Art. 10(3)(b) of Regulation 2023/2844 (the month after the month of the 24th month). -/
def amendedWordingFrom (implementingActInForce : Date) : Date :=
  EuLaw.Institutions.OfficialJournal.firstDayOfNthMonthFollowing implementingActInForce 25

/-- Arts. 8(1), 8(3), 9(4) and 16a: the 2011 wording or the wording of Directive 2023/2843. -/
inductive Wording where
  /-- The 2011 wording (written record). -/
  | original2011
  /-- The wording of Directive 2023/2843 (decentralised IT system, Art. 16a). -/
  | digital2023
  deriving DecidableEq, Repr

/-- Art. 13 of Directive 2023/2843: the wording applicable on `d`, given the entry into force of
    the implementing act (`none` if it has not entered into force). -/
def wording (implementingActInForce : Option Date) (d : Date) : Wording :=
  match implementingActInForce with
  | none => .original2011
  | some a => if amendedWordingFrom a ≤ d then .digital2023 else .original2011

/-- Art. 16 of Directive 2023/2843: in force on 16 January 2024. -/
theorem amendmentInForce_eq : amendmentInForce = ⟨2024, 1, 16⟩ := by decide

/-- Art. 13 of Directive 2023/2843: without the implementing act the 2011 wording applies. -/
theorem wording_none (d : Date) : wording none d = .original2011 := rfl

/-- Art. 13 of Directive 2023/2843: once the new wording applies, it keeps applying. -/
theorem wording_mono (i : Option Date) {d d' : Date} (h : d ≤ d')
    (hw : wording i d = .digital2023) : wording i d' = .digital2023 := by
  cases i with
  | none => cases hw
  | some a =>
    simp only [wording] at *
    by_cases h1 : amendedWordingFrom a ≤ d
    · have h2 : amendedWordingFrom a ≤ d' := Nat.le_trans h1 h
      simp [h2]
    · simp [h1] at hw

/-- Art. 8(1): the channel used to transmit the EPO. -/
inductive Channel where
  /-- A means leaving a written record (fax, registered post, secure e-mail). -/
  | writtenRecord
  /-- The decentralised IT system of Art. 3 of Regulation 2023/2844. -/
  | decentralisedIT
  /-- A means leaving no written record (telephone). -/
  | noWrittenRecord
  deriving DecidableEq, Repr

/-- Art. 8(1): 2011 wording, any means leaving a written record; 2023 wording, Art. 16a. -/
def transmissionCompliant : Wording → Channel → Bool
  | .original2011, .noWrittenRecord => false
  | .original2011, _ => true
  | .digital2023, .decentralisedIT => true
  | .digital2023, _ => false

/-- Art. 8(1): a telephone call never transmits an EPO. -/
theorem no_oral_transmission (w : Wording) : transmissionCompliant w .noWrittenRecord = false := by
  cases w <;> rfl

/-! ## Arts. 1, 2 and 5: the protection measure -/

/-- Art. 5: the prohibitions and restrictions of the protection measure. -/
inductive Restriction where
  /-- Art. 5(a): prohibition from entering localities, places or defined areas. -/
  | entryProhibition
  /-- Art. 5(b): prohibition of contact in any form. -/
  | contactProhibition
  /-- Art. 5(b): regulation of contact in any form. -/
  | contactRegulation
  /-- Art. 5(c): prohibition on approaching closer than a prescribed distance. -/
  | approachProhibition
  /-- Art. 5(c): regulation on approaching closer than a prescribed distance. -/
  | approachRegulation
  /-- Any other obligation (reporting to the police, treatment, financial guarantee). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5: whether the restriction is of a type listed in points (a) to (c). -/
def Restriction.art5Type : Restriction → Bool
  | .other => false
  | _ => true

/-- Art. 1 and Art. 2(2): the interests protected against the criminal act. -/
inductive Interest where
  /-- Life. -/
  | life
  /-- Physical integrity. -/
  | physicalIntegrity
  /-- Psychological integrity. -/
  | psychologicalIntegrity
  /-- Dignity. -/
  | dignity
  /-- Personal liberty. -/
  | personalLiberty
  /-- Sexual integrity. -/
  | sexualIntegrity
  deriving DecidableEq, Repr

/-- Art. 2(2) and recital 10: whether the measure is a decision in criminal or civil matters. -/
inductive Matter where
  /-- Criminal matters (this Directive). -/
  | criminal
  /-- Civil matters (Regulation 606/2013). -/
  | civil
  deriving DecidableEq, Repr

/-- Recital 10: the nature of the authority that adopted the measure, which is irrelevant. -/
inductive AuthorityNature where
  /-- A criminal court or prosecutor. -/
  | criminal
  /-- An administrative authority. -/
  | administrative
  /-- A civil court. -/
  | civil
  deriving DecidableEq, Repr

/-- Art. 2(2) and Art. 5: a protection measure adopted in the issuing State. -/
structure ProtectionMeasure where
  /-- Art. 2(2): a decision in criminal matters (recital 10). -/
  matter : Matter
  /-- Recital 10: the nature of the adopting authority. -/
  authorityNature : AuthorityNature
  /-- Art. 5: previously adopted in the issuing State. -/
  adoptedInIssuingState : Bool
  /-- Recital 10: an offence established by a final decision (not required). -/
  offenceEstablishedByFinalDecision : Bool
  /-- Art. 2(2): the interests protected against the criminal act. -/
  interests : List Interest
  /-- Art. 5: the prohibitions and restrictions imposed on the person causing danger. -/
  restrictions : List Restriction
  deriving Repr

/-- Arts. 2(2) and 5: the measure can found an EPO: criminal matters, previously adopted in the
    issuing State, protecting an Art. 2(2) interest, with at least one Art. 5 restriction. -/
def ProtectionMeasure.eligible (m : ProtectionMeasure) : Bool :=
  decide (m.matter = .criminal) && m.adoptedInIssuingState && !m.interests.isEmpty &&
    m.restrictions.any Restriction.art5Type

/-- Art. 6(5): a competent authority adopting a measure with an Art. 5 restriction informs the
    protected person of the possibility of requesting an EPO. -/
def ProtectionMeasure.mustInformOfEPO (m : ProtectionMeasure) : Bool :=
  m.restrictions.any Restriction.art5Type

/-- Art. 5: adding restrictions never removes eligibility. -/
theorem eligible_mono (m : ProtectionMeasure) (rs : List Restriction)
    (hsub : ∀ x ∈ m.restrictions, x ∈ rs) (h : m.eligible = true) :
    { m with restrictions := rs }.eligible = true := by
  simp only [ProtectionMeasure.eligible, Bool.and_eq_true, List.any_eq_true] at *
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, ⟨x, hx, hx2⟩⟩ := h
  exact ⟨⟨⟨h1, h2⟩, h3⟩, ⟨x, hsub x hx, hx2⟩⟩

/-- Recital 10: the nature of the adopting authority does not matter. -/
theorem eligible_authority_irrelevant (m : ProtectionMeasure) (a : AuthorityNature) :
    { m with authorityNature := a }.eligible = m.eligible := rfl

/-- Recital 10: no criminal offence need be established by a final decision. -/
theorem eligible_final_decision_irrelevant (m : ProtectionMeasure) (b : Bool) :
    { m with offenceEstablishedByFinalDecision := b }.eligible = m.eligible := rfl

/-- Recital 10: a measure in civil matters never founds an EPO. -/
theorem civil_not_eligible (m : ProtectionMeasure) (h : m.matter = .civil) :
    m.eligible = false := by
  simp [ProtectionMeasure.eligible, h]

/-- Recital 10 of this Directive, recital 9 and Art. 2(1) of Regulation 606/2013: the
    instrument for the cross-border recognition of a protection measure. -/
inductive Instrument where
  /-- Directive 2011/99/EU (criminal matters). -/
  | europeanProtectionOrder
  /-- Regulation (EU) No 606/2013 (civil matters). -/
  | reg606_2013
  deriving DecidableEq, Repr

/-- Recital 10 of this Directive and recital 9 of Regulation 606/2013: criminal measures go
    through the EPO, civil measures through the Regulation. -/
def instrument : Matter → Instrument
  | .criminal => .europeanProtectionOrder
  | .civil => .reg606_2013

/-- Art. 22 of Regulation 606/2013: it applies from 11 January 2015. -/
def reg606ApplicationDate : Date := ⟨2015, 1, 11⟩

/-- Art. 21(1) of this Directive and Art. 22 of Regulation 606/2013: both apply from the same
    day. -/
theorem reg606_same_day : reg606ApplicationDate = transpositionDeadline := rfl

/-- Art. 20(1) and recital 34: instruments not affected by the Directive. -/
inductive UnaffectedInstrument where
  /-- Regulation (EC) No 44/2001. -/
  | reg44_2001
  /-- Regulation (EC) No 2201/2003. -/
  | reg2201_2003
  /-- 1996 Hague Convention on parental responsibility and the protection of children. -/
  | hague1996
  /-- 1980 Hague Convention on international child abduction. -/
  | hague1980
  /-- Art. 20(2): Framework Decision 2008/947/JHA. -/
  | fd2008_947
  /-- Art. 20(2): Framework Decision 2009/829/JHA. -/
  | fd2009_829
  deriving DecidableEq, Repr

/-! ## Art. 6: issuing -/

/-- Art. 6(1): the link of the protected person with the executing State. -/
inductive Presence where
  /-- Already resides there. -/
  | resides
  /-- Has decided to reside there. -/
  | decidedToReside
  /-- Already stays there. -/
  | stays
  /-- Has decided to stay there. -/
  | decidedToStay
  /-- No link with another Member State. -/
  | noLink
  deriving DecidableEq, Repr

/-- Art. 6(1): residence or stay, present or decided, qualifies. -/
def Presence.qualifies : Presence → Bool
  | .noLink => false
  | _ => true

/-- Art. 6(2) and 6(6): who asked for the EPO. -/
inductive Requester where
  /-- The protected person. -/
  | protectedPerson
  /-- The guardian or representative of the protected person. -/
  | guardianOrRepresentative
  /-- The person causing danger. -/
  | personCausingDanger
  /-- An authority acting of its own motion. -/
  | ownMotion
  deriving DecidableEq, Repr

/-- Art. 6(2) and 6(6): the protected person, or the guardian or representative if there is
    one, may request an EPO. -/
def Requester.entitled (hasGuardian : Bool) : Requester → Bool
  | .protectedPerson => true
  | .guardianOrRepresentative => hasGuardian
  | _ => false

/-- Art. 6(3): the Member States involved. -/
inductive Side where
  /-- The issuing State. -/
  | issuing
  /-- The executing State. -/
  | executing
  deriving DecidableEq, Repr

/-- Art. 6: a request for an EPO. -/
structure Request where
  /-- Art. 6(2), 6(6): who asked. -/
  requester : Requester
  /-- Art. 6(6): the protected person has a guardian or representative. -/
  hasGuardian : Bool
  /-- Art. 6(1): residence or stay in the executing State. -/
  presence : Presence
  /-- Art. 6(3): where the request was submitted. -/
  submittedIn : Side
  /-- Art. 6(4): the person causing danger was heard and could challenge the measure, in the
      original procedure or before the EPO. -/
  dangerPersonHeard : Bool
  deriving Repr

/-- Art. 6(1), (2) and (4): the issuing authority may issue the EPO. Issuing remains a
    decision weighing the length of stay and the seriousness of the need (Art. 6(1)). -/
def mayIssue (m : ProtectionMeasure) (r : Request) : Bool :=
  m.eligible && r.requester.entitled r.hasGuardian && r.presence.qualifies && r.dangerPersonHeard

/-- Art. 6(2) and (3): the issuing State always decides on the request. -/
def decidingSide (_r : Request) : Side := .issuing

/-- Art. 6(3): a request submitted in the executing State is transferred as soon as possible. -/
def mustTransferRequest (r : Request) : Bool := decide (r.submittedIn = .executing)

/-- Art. 6(2) and (6): only the protected person or a guardian or representative asks. -/
theorem entitled_cases (g : Bool) (q : Requester) (h : q.entitled g = true) :
    q = .protectedPerson ∨ q = .guardianOrRepresentative := by
  cases q <;> simp_all [Requester.entitled]

/-- Art. 6(2): no EPO of the authority's own motion or at the request of the person causing
    danger. -/
theorem mayIssue_requester {m : ProtectionMeasure} {r : Request} (h : mayIssue m r = true) :
    r.requester = .protectedPerson ∨ r.requester = .guardianOrRepresentative := by
  unfold mayIssue at h
  simp only [Bool.and_eq_true] at h
  exact entitled_cases _ _ h.1.1.2

/-- Art. 6(2) and Art. 5: an EPO requires an Art. 5 restriction. -/
theorem mayIssue_art5 {m : ProtectionMeasure} {r : Request} (h : mayIssue m r = true) :
    ∃ x ∈ m.restrictions, x.art5Type = true := by
  unfold mayIssue ProtectionMeasure.eligible at h
  simp only [Bool.and_eq_true, List.any_eq_true] at h
  exact h.1.1.1.2

/-- Art. 6(1): an EPO requires a link with another Member State. -/
theorem mayIssue_presence {m : ProtectionMeasure} {r : Request} (h : mayIssue m r = true) :
    r.presence.qualifies = true := by
  unfold mayIssue at h
  simp only [Bool.and_eq_true] at h
  exact h.1.2

/-- Art. 6(4): an EPO requires that the person causing danger has been heard. -/
theorem mayIssue_heard {m : ProtectionMeasure} {r : Request} (h : mayIssue m r = true) :
    r.dangerPersonHeard = true := by
  unfold mayIssue at h
  simp only [Bool.and_eq_true] at h
  exact h.2

/-- Art. 6(1) and 6(3): the place of submission does not affect whether an EPO may issue. -/
theorem mayIssue_submission_irrelevant (m : ProtectionMeasure) (r : Request) (s : Side) :
    mayIssue m { r with submittedIn := s } = mayIssue m r := rfl

/-! ## Art. 7 and Annex I: content -/

/-- Art. 7: items of information in the EPO. -/
inductive Item where
  /-- Art. 7(a): identity and nationality of the protected person. -/
  | protectedIdentity
  /-- Art. 7(a): identity and nationality of the guardian or representative. -/
  | guardianIdentity
  /-- Art. 7(b): date of arrival in the executing State. -/
  | arrivalDate
  /-- Art. 7(b): period or periods of stay. -/
  | periodsOfStay
  /-- Art. 7(c): contact details of the issuing authority. -/
  | issuingAuthority
  /-- Art. 7(d): identification of the legal act containing the measure. -/
  | legalAct
  /-- Art. 7(e): summary of the facts and circumstances. -/
  | facts
  /-- Art. 7(f): restrictions, their duration and the penalty for breach. -/
  | restrictionsDurationPenalty
  /-- Art. 7(g): technical device. -/
  | technicalDevice
  /-- Art. 7(h): identity, nationality and contact details of the person causing danger. -/
  | dangerPersonIdentity
  /-- Art. 7(i): free legal aid. -/
  | legalAid
  /-- Art. 7(j): other circumstances relevant to the danger. -/
  | otherCircumstances
  /-- Art. 7(k): transfer of a judgment or supervision decision to a State of supervision. -/
  | supervisionTransfer
  deriving DecidableEq, Repr

/-- Art. 7: the facts that decide which conditional items are required. -/
structure Circumstances where
  /-- Art. 7(a): age of the protected person. -/
  protectedAge : Nat
  /-- Art. 7(a): the protected person is legally incapacitated. -/
  legallyIncapacitated : Bool
  /-- Art. 7(b) and Annex I box (b): the date of arrival is known. -/
  arrivalDateKnown : Bool
  /-- Art. 7(b): the periods of stay are known. -/
  periodsKnown : Bool
  /-- Art. 7(g): a technical device was provided. -/
  technicalDeviceUsed : Bool
  /-- Art. 7(i): legal aid is known without further inquiry. -/
  legalAidKnown : Bool
  /-- Art. 7(j): other circumstances are relevant ("where appropriate"). -/
  otherCircumstancesRelevant : Bool
  /-- Art. 7(k): a judgment or decision was transferred to a State of supervision other than
      the executing State. -/
  transferredToOtherSupervisionState : Bool
  deriving Repr

/-- Art. 7(a), (c) to (f) and (h): items required in every EPO. -/
def coreItems : List Item :=
  [.protectedIdentity, .issuingAuthority, .legalAct, .facts, .restrictionsDurationPenalty,
   .dangerPersonIdentity]

/-- Art. 7: the items required in the circumstances. -/
def requiredItems (c : Circumstances) : List Item :=
  coreItems ++
  (if VictimsRights.isChild c.protectedAge || c.legallyIncapacitated then [.guardianIdentity]
    else []) ++
  (if c.arrivalDateKnown then [.arrivalDate] else []) ++
  (if c.periodsKnown then [.periodsOfStay] else []) ++
  (if c.technicalDeviceUsed then [.technicalDevice] else []) ++
  (if c.legalAidKnown then [.legalAid] else []) ++
  (if c.otherCircumstancesRelevant then [.otherCircumstances] else []) ++
  (if c.transferredToOtherSupervisionState then [.supervisionTransfer] else [])

/-- Art. 7: every item of points (a) to (k). -/
def allItems : List Item :=
  [.protectedIdentity, .guardianIdentity, .arrivalDate, .periodsOfStay, .issuingAuthority,
   .legalAct, .facts, .restrictionsDurationPenalty, .technicalDevice, .dangerPersonIdentity,
   .legalAid, .otherCircumstances, .supervisionTransfer]

/-- Art. 7: the EPO contains every required item. -/
def complete (c : Circumstances) (provided : List Item) : Bool :=
  (requiredItems c).all (fun i => decide (i ∈ provided))

/-- Art. 7: the core items are always required. -/
theorem core_required (c : Circumstances) (i : Item) (h : i ∈ coreItems) :
    i ∈ requiredItems c := by
  simp [requiredItems, h]

/-- Art. 7: adding information never makes a complete EPO incomplete. -/
theorem complete_mono (c : Circumstances) {g g' : List Item} (hs : ∀ i ∈ g, i ∈ g')
    (h : complete c g = true) : complete c g' = true := by
  unfold complete at *
  simp only [List.all_eq_true, decide_eq_true_eq] at *
  exact fun i hi => hs i (h i hi)

/-- Art. 7: an EPO giving every item is complete in all circumstances. -/
theorem allItems_complete (c : Circumstances) : complete c allItems = true := by
  unfold complete
  simp only [List.all_eq_true, decide_eq_true_eq]
  intro i _
  cases i <;> simp [allItems]

/-! ## Arts. 9 and 10: recognition and refusal -/

/-- Art. 9(4) and Art. 10(1)(a): completeness of the EPO received. -/
structure Completion where
  /-- Art. 9(4): the EPO was complete on receipt. -/
  completeOnReceipt : Bool
  /-- Art. 9(4): the reasonable period set by the executing State, if any. -/
  limit : Option Date
  /-- Art. 9(4): the date on which the missing information was provided, if it was. -/
  completedOn : Option Date
  deriving Repr

/-- Art. 10(1)(a): the EPO is not complete, or was not completed within the time limit. -/
def Completion.groundA (c : Completion) : Bool :=
  !c.completeOnReceipt &&
    match c.completedOn, c.limit with
    | none, _ => true
    | some d, some l => decide (l < d)
    | some _, none => false

/-- Art. 10(1)(a): completing the EPO within the time limit removes the ground. -/
theorem groundA_completed_in_time (c : Completion) (d l : Date) (hd : c.completedOn = some d)
    (hl : c.limit = some l) (h : d ≤ l) : c.groundA = false := by
  have hn : ¬ (l < d) := Nat.not_lt.mpr h
  simp only [Completion.groundA, hd, hl]
  simp [hn]

/-- Art. 10(1): the grounds for non-recognition. -/
inductive Ground where
  /-- (a) incomplete EPO. -/
  | incomplete
  /-- (b) Art. 5 not met. -/
  | art5NotMet
  /-- (c) no criminal offence under the law of the executing State. -/
  | noDoubleCriminality
  /-- (d) amnesty. -/
  | amnesty
  /-- (e) immunity. -/
  | immunity
  /-- (f) prosecution statute-barred. -/
  | statuteBarred
  /-- (g) ne bis in idem. -/
  | neBisInIdem
  /-- (h) below the age of criminal responsibility. -/
  | belowAgeOfResponsibility
  /-- (i) territoriality. -/
  | territoriality
  deriving DecidableEq, Repr

/-- Art. 10(1): the facts assessed by the executing State. -/
structure ExecutingFacts where
  /-- (a) completeness and Art. 9(4) time limit. -/
  completion : Completion
  /-- (b) the requirements of Art. 5 are met. -/
  meetsArt5 : Bool
  /-- (c) the act is a criminal offence under the law of the executing State. -/
  offenceInExecutingState : Bool
  /-- (d) the penalty or measure is covered by an amnesty in the executing State. -/
  amnesty : Bool
  /-- (d) and (f) the act falls within the competence of the executing State. -/
  executingCompetence : Bool
  /-- (e) immunity making measures impossible. -/
  immunity : Bool
  /-- (f) prosecution statute-barred under the law of the executing State. -/
  statuteBarred : Bool
  /-- (g) recognition would contravene ne bis in idem. -/
  neBisInIdem : Bool
  /-- (h) the person causing danger is below the age of criminal responsibility there. -/
  belowAgeOfResponsibility : Bool
  /-- (i) the offence is regarded as committed wholly or for a major part in its territory. -/
  committedInTerritory : Bool
  deriving Repr

/-- Art. 10(1): the grounds available in the case, in the order of points (a) to (i). -/
def groundsAvailable (f : ExecutingFacts) : List Ground :=
  (if f.completion.groundA then [.incomplete] else []) ++
  (if f.meetsArt5 then [] else [.art5NotMet]) ++
  (if f.offenceInExecutingState then [] else [.noDoubleCriminality]) ++
  (if f.amnesty && f.executingCompetence then [.amnesty] else []) ++
  (if f.immunity then [.immunity] else []) ++
  (if f.statuteBarred && f.executingCompetence then [.statuteBarred] else []) ++
  (if f.neBisInIdem then [.neBisInIdem] else []) ++
  (if f.belowAgeOfResponsibility then [.belowAgeOfResponsibility] else []) ++
  (if f.committedInTerritory then [.territoriality] else [])

/-- Arts. 9(1) and 10(1): the decision of the executing State. -/
inductive Outcome where
  /-- Art. 9(1): recognition and adoption of a national measure. -/
  | recognised
  /-- Art. 10(1): refusal on a ground. -/
  | refused (g : Ground)
  deriving DecidableEq, Repr

/-- Arts. 9(1) and 10(1): recognition is always lawful (the grounds are optional, "may
    refuse"); a refusal is lawful only on an available ground. -/
def lawfulOutcome (f : ExecutingFacts) : Outcome → Bool
  | .recognised => true
  | .refused g => decide (g ∈ groundsAvailable f)

/-- Art. 10(1): a lawful refusal rests on an available ground. -/
theorem refusal_needs_ground (f : ExecutingFacts) (g : Ground)
    (h : lawfulOutcome f (.refused g) = true) : g ∈ groundsAvailable f := by
  simpa [lawfulOutcome] using h

/-- Art. 9(1): without a ground, recognition is the only lawful outcome. -/
theorem no_ground_must_recognise (f : ExecutingFacts) (h : groundsAvailable f = [])
    (o : Outcome) (ho : lawfulOutcome f o = true) : o = .recognised := by
  cases o with
  | recognised => rfl
  | refused g => simp [lawfulOutcome, h] at ho

/-- Art. 10(1) "may refuse": recognition remains lawful even when a ground is present. -/
theorem recognition_always_lawful (f : ExecutingFacts) : lawfulOutcome f .recognised = true :=
  rfl

/-- Art. 10(1)(d) and (f): amnesty and limitation count only for acts within the competence of
    the executing State. -/
theorem amnesty_needs_competence (f : ExecutingFacts) (hc : f.executingCompetence = false) :
    Ground.amnesty ∉ groundsAvailable f := by
  simp [groundsAvailable, hc]
  repeat' split <;> simp

/-- Art. 9(3): the addressees of the information on the measure adopted. -/
inductive Addressee where
  /-- The person causing danger. -/
  | personCausingDanger
  /-- The competent authority of the issuing State. -/
  | issuingAuthority
  /-- The protected person. -/
  | protectedPerson
  /-- The State of supervision (Art. 12). -/
  | stateOfSupervision
  deriving DecidableEq, Repr

/-- Art. 9(3): those informed of the measure adopted and of the consequences of a breach. -/
def measureInformed : List Addressee := [.personCausingDanger, .issuingAuthority, .protectedPerson]

/-- Art. 9(3): the address of the protected person is disclosed to the person causing danger
    only if necessary to enforce the measure. -/
def discloseAddress (necessaryForEnforcement : Bool) : Bool := necessaryForEnforcement

/-- Art. 10(2): the duties of the executing State on refusal. -/
inductive RefusalDuty where
  /-- (a) inform the issuing State and the protected person of the refusal and the grounds. -/
  | informRefusalAndGrounds
  /-- (b) where appropriate, inform of the possibility of a national protection measure. -/
  | informNationalMeasure
  /-- (c) inform the protected person of the legal remedies. -/
  | informRemedies
  deriving DecidableEq, Repr

/-- Art. 10(2): the duties owed, point (b) only where appropriate. -/
def refusalDuties (appropriate : Bool) : List RefusalDuty :=
  [.informRefusalAndGrounds] ++ (if appropriate then [.informNationalMeasure] else []) ++
    [.informRemedies]

/-- Art. 10(2)(a) and (c): the protected person always learns of the refusal and remedies. -/
theorem refusal_informs (b : Bool) :
    RefusalDuty.informRefusalAndGrounds ∈ refusalDuties b ∧
      RefusalDuty.informRemedies ∈ refusalDuties b := by
  cases b <;> decide

/-! ## Arts. 11 and 12: breach -/

/-- Art. 11(2): the powers of the executing State on breach. -/
inductive BreachPower where
  /-- (a) criminal penalties and other measures. -/
  | criminalPenalty
  /-- (b) non-criminal decisions. -/
  | nonCriminalDecision
  /-- (c) urgent and provisional measures to end the breach. -/
  | urgentProvisionalMeasure
  deriving DecidableEq, Repr

/-- Art. 11(2): criminal penalties only if the breach is an offence in the executing State. -/
def breachPowers (breachIsOffence : Bool) : List BreachPower :=
  (if breachIsOffence then [.criminalPenalty] else []) ++
    [.nonCriminalDecision, .urgentProvisionalMeasure]

/-- Art. 11(3): with no measure available in a similar national case, the executing State
    reports any breach it is aware of to the issuing State. -/
def mustReportBreach (measureAvailable aware : Bool) : Bool := !measureAvailable && aware

/-- Art. 12 (assumption in the module docstring): the recipient of the Annex II notification. -/
def breachNotificationTo (supervisionTransfer : Bool) : Addressee :=
  if supervisionTransfer then .stateOfSupervision else .issuingAuthority

/-- Art. 11(2)(a): criminal penalties exactly when the breach is an offence there. -/
theorem criminalPenalty_iff (b : Bool) :
    BreachPower.criminalPenalty ∈ breachPowers b ↔ b = true := by
  cases b <;> decide

/-- Art. 11(2)(c): urgent and provisional measures are always available. -/
theorem urgent_always (b : Bool) : BreachPower.urgentProvisionalMeasure ∈ breachPowers b := by
  cases b <;> decide

/-! ## Arts. 11 and 13: competence -/

/-- Arts. 11 and 13: decisions concerning the EPO and the measures based on it. -/
inductive Decision where
  /-- Art. 11(1): adoption of the measure in the executing State. -/
  | adoptMeasure
  /-- Art. 11(1): enforcement of that measure. -/
  | enforceMeasure
  /-- Art. 11(2): response to a breach. -/
  | breachResponse
  /-- Art. 13(1)(a): renewal. -/
  | renew
  /-- Art. 13(1)(a): review. -/
  | review
  /-- Art. 13(1)(a): modification. -/
  | modify
  /-- Art. 13(1)(a): revocation. -/
  | revoke
  /-- Art. 13(1)(a): withdrawal. -/
  | withdraw
  /-- Art. 13(1)(b): custodial measure after revocation (Framework Decisions only). -/
  | custodialAfterRevocation
  deriving DecidableEq, Repr

/-- Art. 11(1) and Art. 13(1): the State competent for each decision. -/
def competent : Decision → Side
  | .adoptMeasure | .enforceMeasure | .breachResponse => .executing
  | _ => .issuing

/-- Art. 13(1): the decisions reserved to the issuing State. -/
def issuingDecisions : List Decision :=
  [.renew, .review, .modify, .revoke, .withdraw, .custodialAfterRevocation]

/-- Art. 13(1): the issuing State is competent exactly for the decisions of Art. 13(1). -/
theorem issuing_exclusive (d : Decision) : competent d = .issuing ↔ d ∈ issuingDecisions := by
  cases d <;> decide

/-- Art. 13(1)(b): a custodial measure after revocation is possible only for a measure based on
    a judgment under Framework Decision 2008/947 or a decision under 2009/829. -/
def custodialPossible (basedOnFrameworkDecision : Bool) : Bool := basedOnFrameworkDecision

/-- Art. 13(1): decisions of the issuing State notified to the executing State. -/
inductive IssuingChange where
  /-- Renewal. -/
  | renewed
  /-- Review. -/
  | reviewed
  /-- Modification, with the new restrictions. -/
  | modified (rs : List Restriction)
  /-- Revocation. -/
  | revoked
  /-- Withdrawal. -/
  | withdrawn
  deriving DecidableEq, Repr

/-- Art. 13(6) and (7): the reaction of the executing State. -/
inductive Reaction where
  /-- The measures continue unchanged. -/
  | maintain
  /-- Art. 13(6): discontinue the measures. -/
  | discontinue
  /-- Art. 13(7)(a): modify the measures under Art. 9. -/
  | modify
  /-- Art. 13(7)(b): refuse to enforce the modified restriction. -/
  | refuseModified
  deriving DecidableEq, Repr

/-- Art. 13(6) and (7): the reaction to a change notified by the issuing State, given whether
    the information was completed in time (Art. 9(4)). -/
def reaction (infoComplete : Bool) : IssuingChange → Reaction
  | .revoked | .withdrawn => .discontinue
  | .modified rs => if rs.all Restriction.art5Type && infoComplete then .modify else .refuseModified
  | .renewed | .reviewed => .maintain

/-- Art. 13(6): revocation always leads to discontinuation. -/
theorem revoked_discontinue (b : Bool) : reaction b .revoked = .discontinue := rfl

/-- Art. 13(7)(b): a modified restriction outside Art. 5 is refused. -/
theorem modified_other_refused (b : Bool) (rs : List Restriction) (h : Restriction.other ∈ rs) :
    reaction b (.modified rs) = .refuseModified := by
  have hall : rs.all Restriction.art5Type = false := by
    cases hc : rs.all Restriction.art5Type with
    | false => rfl
    | true =>
      rw [List.all_eq_true] at hc
      exact absurd (hc _ h) (by decide)
  simp [reaction, hall]

/-! ## Art. 14: discontinuation -/

/-- Art. 14(1): the facts that may justify discontinuation. -/
structure DiscontinuationFacts where
  /-- (a) clear indication that the protected person does not reside or stay, or has left. -/
  protectedPersonLeft : Bool
  /-- (b) the maximum duration under national law has expired. -/
  maxDurationExpired : Bool
  /-- (c) the case of Art. 13(7)(b). -/
  modifiedRefused : Bool
  /-- (d) a judgment or supervision decision was transferred to the executing State after
      recognition. -/
  frameworkDecisionTransferred : Bool
  deriving Repr

/-- Art. 14(1): one of the four grounds is present. -/
def mayDiscontinue (f : DiscontinuationFacts) : Bool :=
  f.protectedPersonLeft || f.maxDurationExpired || f.modifiedRefused ||
    f.frameworkDecisionTransferred

/-- Art. 14(1)(b): the maximum duration under the national law of the executing State
    (`none` if national law sets none) has expired on `d`. -/
def maxDurationExpired (start : Date) (maxDays : Option Nat) (d : Date) : Bool :=
  match maxDays with
  | none => false
  | some n => decide (start.addDays n ≤ d)

/-- Arts. 13(6) and 14(1): discontinuation is required, permitted or not allowed. -/
inductive DiscontinuationStatus where
  /-- Art. 13(6): revocation or withdrawal duly notified. -/
  | required
  /-- Art. 14(1): a ground is present. -/
  | permitted
  /-- No ground. -/
  | notAllowed
  deriving DecidableEq, Repr

/-- Arts. 13(6) and 14(1): the status of discontinuation. -/
def discontinuation (revokedOrWithdrawnNotified : Bool) (f : DiscontinuationFacts) :
    DiscontinuationStatus :=
  if revokedOrWithdrawnNotified then .required
  else if mayDiscontinue f then .permitted else .notAllowed

/-- Art. 14(2): those informed immediately of a discontinuation (the protected person where
    possible). -/
def discontinuationInformed (protectedReachable : Bool) : List Addressee :=
  [.issuingAuthority] ++ (if protectedReachable then [.protectedPerson] else [])

/-- Art. 13(6): notified revocation or withdrawal makes discontinuation mandatory. -/
theorem discontinuation_required (f : DiscontinuationFacts) :
    discontinuation true f = .required := rfl

/-- Art. 14(1): without a ground and without revocation, the measures continue. -/
theorem discontinuation_needs_ground (f : DiscontinuationFacts) (h : mayDiscontinue f = false) :
    discontinuation false f = .notAllowed := by
  simp [discontinuation, h]

/-- Art. 14(1)(c): a refused modification permits discontinuation. -/
theorem refusedModification_permits (f : DiscontinuationFacts) (h : f.modifiedRefused = true) :
    discontinuation false f = .permitted := by
  simp [discontinuation, mayDiscontinue, h]

/-- Art. 14(1)(b): once expired, the maximum duration stays expired. -/
theorem maxDurationExpired_mono (s : Date) (n : Option Nat) {d d' : Date} (h : d ≤ d')
    (he : maxDurationExpired s n d = true) : maxDurationExpired s n d' = true := by
  cases n with
  | none => cases he
  | some k =>
    simp only [maxDurationExpired, decide_eq_true_eq] at *
    exact Nat.le_trans he h

/-! ## Arts. 17 to 19: languages, costs and agreements -/

/-- Art. 17(1) and (3): the language of the translation is an official language of the
    executing State or a language it accepts by declaration. -/
def translationAccepted (target : EuLaw.Institutions.OfficialJournal.Language)
    (executingOfficial accepted : List EuLaw.Institutions.OfficialJournal.Language) : Bool :=
  decide (target ∈ executingOfficial) || decide (target ∈ accepted)

/-- Art. 18: the State bearing a cost. -/
def costBearer (arisesExclusivelyInIssuingTerritory : Bool) : Side :=
  if arisesExclusivelyInIssuingTerritory then .issuing else .executing

/-- Art. 19(1) and (2): an agreement may be applied if it extends the objectives or simplifies
    the procedures. -/
def agreementAllowed (extendsOrSimplifies : Bool) : Bool := extendsOrSimplifies

/-- Art. 17(1): a translation into an official language of the executing State is accepted. -/
theorem translation_official (t : EuLaw.Institutions.OfficialJournal.Language)
    (o a : List EuLaw.Institutions.OfficialJournal.Language) (h : t ∈ o) :
    translationAccepted t o a = true := by
  simp [translationAccepted, h]

end EuLaw.CriminalProcedure.ProtectionOrder
