import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.IP.Enforcement

/-!
# Customs enforcement of intellectual property rights, Regulation (EU) No 608/2013

Regulation (EU) No 608/2013 of the European Parliament and of the Council of 12 June 2013
concerning customs enforcement of intellectual property rights and repealing Council Regulation
(EC) No 1383/2003, OJ L 181, 29.6.2013, p. 15, CELEX 32013R0608,
ELI <http://data.europa.eu/eli/reg/2013/608/oj>. Version used: the original text 32013R0608,
retrieved from CELLAR on 11 December 2026. CELLAR records no amending act and no corrigendum;
no delegated act under Art. 26(10) changing the small-consignment quantities is recorded either.
Pending proposals were not checked against their text; none is modelled.

The Regulation still refers to the Community Customs Code (Regulation 2913/92); those references
are read as references to the Union Customs Code (`EuLaw.Customs.UCC`). This module does not
depend on the customs value rules.

## Checked figures and rules

* Art. 1(1): the Regulation applies to goods suspected of infringing an IP right that are, or
  should have been, subject to customs supervision or control in the customs territory.
  Art. 1(3) to (5): it does not apply to goods released for free circulation under the end-use
  regime, to goods of a non-commercial nature in travellers' personal luggage, nor to goods
  manufactured with the consent of the right-holder or overruns (recital 6 calls these
  "illegal parallel trade" and overruns; the operative text does not use "parallel trade").
* Art. 2(1): twelve kinds of IP right, (a) to (l). Art. 2(5), (6): counterfeit goods (trade mark,
  geographical indication), pirated goods (copyright or related right, design). Art. 2(7):
  suspected goods. Art. 2(19): a small consignment is a postal or express courier consignment
  with three units or less, or a gross weight of less than two kilograms (strictly less).
  Art. 2(20): perishable goods.
* Art. 3: who may submit a national or a Union application; Art. 3(1)(b), (c) refer to the
  bodies of Art. 4(1)(c), (d) of Directive 2004/48 (`EuLaw.IP.Enforcement.IPRED.Applicant`).
  Art. 4: a Union application only for rights based on Union law with Union-wide effect.
* Art. 5(3): an application after an ex officio suspension is a national application submitted
  within four working days of the notification of the suspension. Art. 5(4): one national and
  one Union application per Member State and right, except for exclusive licensees (Art. 3(3)).
* Art. 7: missing information within 10 working days of the request, failing which the
  application is rejected; the Art. 9(1) time-limit is suspended meanwhile.
  Art. 8 and Art. 12(6): no fee.
* Art. 9(1): decision within 30 working days of receipt; Art. 9(2): two working days where the
  applicant was notified of a suspension before applying.
* Art. 10: a decision takes effect on the day following adoption (other Member States of a Union
  application: on the day following notification, if translation costs are paid).
  Art. 11(1): the period of action begins when the decision takes effect and does not exceed
  one year from the day following adoption. Art. 11(2): a late application without the
  information of Art. 6(3)(g) to (i) covers only the goods suspended, unless that information
  arrives within 10 working days of the notification. Art. 11(3), 12(5): no action once the
  right lapses.
* Art. 12: extension on request, subject to discharge of debts; refusal possible if the request
  arrives less than 30 working days before expiry; decision within 30 working days; the extended
  period runs from the day after expiry and does not exceed one year. Art. 39: applications
  granted under Regulation 1383/2003 are not extended.
* Art. 13: rights added to a Union decision must satisfy Art. 4.
* Arts. 17(3), 18(3): the declarant or holder of the goods is notified within one working day
  of the suspension or detention; the holder of the decision (Art. 17) or the persons entitled to
  apply (Art. 18) on the same day or promptly after. Art. 18(1): no ex officio action for
  perishable goods. Art. 18(4): release if no entitled person is identified within one working
  day of the suspension, or no application is received under Art. 5(3), or it is rejected.
* Art. 23(1): destruction without determining infringement where, within 10 working days (three
  for perishable goods) of notification of the suspension, the holder of the decision confirms
  in writing the infringement and his agreement to destruction, and the declarant or holder of
  the goods confirms his agreement; where the latter neither agrees nor opposes in time, the
  customs authorities may deem him to have agreed. Second subparagraph: release if the holder of
  the decision has not given both confirmations, unless proceedings were notified. Art. 23(3):
  otherwise the holder of the decision initiates proceedings within the same period; Art. 23(4):
  extension by at most 10 working days, not for perishable goods; Art. 23(5): release.
* Art. 24: early release against a guarantee, only for designs, patents, utility models,
  semiconductor topographies and plant varieties.
* Art. 25: goods to be destroyed are not released for free circulation (save for recycling or
  disposal outside commercial channels with the holder's agreement), brought out, exported,
  re-exported, placed under a suspensive procedure or in a free zone.
* Art. 26: small consignments of suspected counterfeit or pirated, non-perishable goods covered
  by a decision whose holder requested the procedure: notification within one working day,
  10 working days to agree, deemed agreement, then 10 working days for the holder of the
  decision to notify proceedings after the paragraph 8 notification, failing which release.
  The holder of the decision does not have to confirm anything for destruction.
* Arts. 16, 21, 27, 28, 29: suspension grounds, permitted uses of information, liability and
  costs, as Boolean inputs. Art. 33(7): personal data kept at most six months after revocation or
  expiry. Art. 32: central database by 1 January 2015. Art. 38: repeal of 1383/2003 from
  1 January 2014. Art. 40: entry into force on the twentieth day after publication
  (19 July 2013, which is also the date of Art. 35(2)); application from 1 January 2014, Art. 6,
  Art. 12(7) and Art. 22(3) from 19 July 2013.

## Assumptions

* Days are day numbers (`EuLaw.Time.Date.toDays`). A period of `k` working days triggered on day
  `n` ends on `addWorkingDays hol n k` (`EuLaw.Institutions.AccessToDocuments`), the `k`-th
  working day after `n`, with the holidays `hol` of the Member State concerned as a parameter
  (the Regulation does not define working days; Regulation 1182/71 is followed).
* Each party's period under Arts. 23 and 26 runs from the notification of the suspension to that
  party (the text says "of notification of the suspension", without naming the addressee).
* An agreement or an opposition notified after the end of the period counts as neither: the
  declarant then "has not confirmed his agreement ... nor notified his opposition ... within those
  deadlines", so customs may still deem him to have agreed.
* "May deem" is a discretion of the customs authorities, taken as a Boolean input. Deeming is
  only possible once the period has ended (`mayDeemOn`). The outcome functions describe the
  situation after all periods have run.
* The proviso "unless ... duly informed about the initiation of proceedings" of Art. 23(1),
  second subparagraph, uses the same deadline as Art. 23(3) and (4).
* Art. 7(1), second subparagraph: the suspended 30 working days resume on receipt of the
  information, minus the working days already run (`elapsed`, an input). The suspension applies
  only to Art. 9(1), not to the two working days of Art. 9(2).
* Art. 11(1) and 12(4): "one year from" day `D` ends on the day before the anniversary of `D`,
  i.e. on the anniversary of the adoption (or of the expiry), as in Reg 1182/71 Art. 3(2)(c).
* Art. 12(2): a request is "less than 30 working days before the expiry" when the 30th working
  day after its receipt is later than the expiry day.
* Art. 5(4) counts applications per Member State, per right and per type, whoever the applicant.
* "Promptly" in Arts. 17(3) and 18(3) is not quantified; only the order of the notifications
  (declarant first or the same day, recital 19) is checked.

## Case law

The three judgments CELLAR links to the act were searched for references to it; C-146/23 has
none. C-159/20 Commission v Denmark (Feta), paragraph 207 (grounds, read), confirms that PDOs and PGIs are intellectual property rights for this Regulation
under Art. 2(1)(d) and 2(4)(a). C-144/23 KUBERA concerned a detention under Art. 17 but rules only
on Article 267 TFEU; it does not decide whether Art. 1(5) covers goods made by the right-holder.
The transit case law under Regulation 1383/2003 (C-446/09 and C-495/09 Philips and Nokia) was not
read in this run and is not modelled.

Not modelled: the application form and data protection (Arts. 6, 31, 33(1) to (6)), information
exchange with third countries (Art. 22), storage (Art. 20), penalties (Art. 30), committee and
delegation (Arts. 34, 35), mutual assistance (Art. 36), reporting (Art. 37).
-/

namespace EuLaw.Customs.IPEnforcement

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments
  (addWorkingDays addWorkingDays_add addWorkingDays_mono addWorkingDays_mono_start)

/-! ## Dates (Arts. 32, 35, 38, 40) -/

/-- Publication in the Official Journal: OJ L 181, 29.6.2013 (Art. 40(1) reference date). -/
def published : Date := ⟨2013, 6, 29⟩

/-- Art. 40(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 40(1): the Regulation entered into force on 19 July 2013, the date from which Art. 35(2)
    confers the delegated power. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2013, 7, 19⟩ := by decide

/-- Art. 40(2): general date of application. -/
def applicationDate : Date := ⟨2014, 1, 1⟩

/-- Art. 40(2)(a): Art. 6, Art. 12(7) and Art. 22(3) apply from 19 July 2013. -/
def earlyApplicationDate : Date := ⟨2013, 7, 19⟩

/-- Art. 40(2)(a): the early provisions apply from entry into force. -/
theorem early_eq_entryIntoForce : earlyApplicationDate = entryIntoForce := by decide

/-- Art. 38: Regulation 1383/2003 is repealed with effect from 1 January 2014. -/
def repealOf1383 : Date := ⟨2014, 1, 1⟩

/-- Arts. 38, 40(2): no gap between the repeal and the application of this Regulation. -/
theorem repeal_eq_application : repealOf1383 = applicationDate := rfl

/-- Art. 32: the central database is operational not later than 1 January 2015. -/
def databaseDeadline : Date := ⟨2015, 1, 1⟩

/-! ## Intellectual property rights (Arts. 2(1) to 2(6), 4) -/

/-- Art. 2(1): the intellectual property rights covered, points (a) to (l). -/
inductive RightKind where
  /-- (a) trade mark (Art. 2(2)). -/
  | tradeMark
  /-- (b) design (Art. 2(3)). -/
  | design
  /-- (c) copyright or related right. -/
  | copyright
  /-- (d) geographical indication (Art. 2(4)). -/
  | geographicalIndication
  /-- (e) patent. -/
  | patent
  /-- (f) SPC for medicinal products (Reg 469/2009). -/
  | spcMedicinal
  /-- (g) SPC for plant protection products (Reg 1610/96). -/
  | spcPlantProtection
  /-- (h) Community plant variety right (Reg 2100/94). -/
  | communityPlantVariety
  /-- (i) national plant variety right. -/
  | nationalPlantVariety
  /-- (j) topography of semiconductor product. -/
  | semiconductorTopography
  /-- (k) utility model, in so far as protected as an IP right. -/
  | utilityModel
  /-- (l) trade name, in so far as protected as an exclusive IP right. -/
  | tradeName
  deriving DecidableEq, Repr

/-- Art. 2(1): the list of rights, in the order of the text. -/
def allRightKinds : List RightKind :=
  [.tradeMark, .design, .copyright, .geographicalIndication, .patent, .spcMedicinal,
   .spcPlantProtection, .communityPlantVariety, .nationalPlantVariety, .semiconductorTopography,
   .utilityModel, .tradeName]

/-- Art. 2(1): the list is complete. -/
theorem mem_allRightKinds (k : RightKind) : k ∈ allRightKinds := by
  cases k <;> decide

/-- Art. 2(1): twelve kinds of right. -/
theorem allRightKinds_length : allRightKinds.length = 12 := rfl

/-- An intellectual property right relied on in an application (Arts. 2(1), 4, 11(3)). -/
structure IPRight where
  /-- Its kind, Art. 2(1). -/
  kind : RightKind
  /-- Art. 4: based on Union law and producing effects throughout the Union (EU trade mark,
      Community design, PDO or PGI, Community plant variety right, ...). -/
  unionWide : Bool
  /-- Art. 11(3), 12(5): the right still has effect. -/
  inEffect : Bool := true
  deriving DecidableEq, Repr

/-- Art. 2(5), (6): the class of an infringement. -/
inductive Infringement where
  /-- Art. 2(5): counterfeit goods (trade mark or geographical indication). -/
  | counterfeit
  /-- Art. 2(6): pirated goods (copyright, related right or design). -/
  | pirated
  /-- Any other suspected infringement (Art. 2(7)). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(5), (6): counterfeit goods bear an identical or indistinguishable sign (trade mark,
    geographical indication); pirated goods are or contain copies made without consent
    (copyright, related right, design). -/
def classify (k : RightKind) (identicalSign copiesWithoutConsent : Bool) : Infringement :=
  match k with
  | .tradeMark | .geographicalIndication => if identicalSign then .counterfeit else .other
  | .copyright | .design => if copiesWithoutConsent then .pirated else .other
  | _ => .other

/-- Art. 26(1)(a): counterfeit or pirated goods. -/
def Infringement.counterfeitOrPirated : Infringement → Bool
  | .counterfeit | .pirated => true
  | .other => false

/-- Art. 2(5), (6): a patent infringement is never counterfeit or pirated, so Art. 26 never
    applies to it. -/
theorem patent_not_counterfeit (a b : Bool) :
    (classify .patent a b).counterfeitOrPirated = false := rfl

/-! ## Scope (Arts. 1, 2(7), 2(20)) -/

/-- Art. 2(7): reasonable indications that the goods are prima facie (a) infringing, (b)
    circumvention devices, or (c) moulds or matrices for infringing goods. -/
structure Suspicion where
  /-- Art. 2(7): there are reasonable indications. -/
  reasonableIndications : Bool
  /-- Art. 2(7)(a). -/
  infringing : Bool
  /-- Art. 2(7)(b). -/
  circumventionDevice : Bool := false
  /-- Art. 2(7)(c). -/
  mould : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(7): goods suspected of infringing an intellectual property right. -/
def Suspicion.suspected (s : Suspicion) : Bool :=
  s.reasonableIndications && (s.infringing || s.circumventionDevice || s.mould)

/-- Goods examined under Art. 1. -/
structure Goods where
  /-- Art. 1(1): the goods are, or should have been, under customs supervision or control. -/
  underCustomsSupervision : Bool
  /-- Art. 2(7). -/
  suspicion : Suspicion
  /-- Art. 1(3): released for free circulation under the end-use regime. -/
  releasedUnderEndUse : Bool := false
  /-- Art. 1(4): non-commercial goods in travellers' personal luggage. -/
  nonCommercialPersonalLuggage : Bool := false
  /-- Art. 1(5), first case: manufactured with the consent of the right-holder (recital 6:
      illegal parallel trade). -/
  manufacturedWithConsent : Bool := false
  /-- Art. 1(5), second case: overruns by an authorised manufacturer. -/
  overrun : Bool := false
  /-- Art. 2(20): customs consider that they deteriorate if kept up to 20 days. -/
  perishable : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(1), (3) to (5): the goods fall within the Regulation. -/
def Goods.inScope (g : Goods) : Bool :=
  g.underCustomsSupervision && g.suspicion.suspected && !g.releasedUnderEndUse &&
    !g.nonCommercialPersonalLuggage && !g.manufacturedWithConsent && !g.overrun

/-- Art. 1(4): personal luggage of a non-commercial nature is excluded. -/
theorem luggage_excluded (g : Goods) (h : g.nonCommercialPersonalLuggage = true) :
    g.inScope = false := by
  simp [Goods.inScope, h]

/-- Art. 1(5): goods manufactured with the consent of the right-holder are excluded. -/
theorem consent_excluded (g : Goods) (h : g.manufacturedWithConsent = true) :
    g.inScope = false := by
  simp [Goods.inScope, h]

/-- Art. 1(5): overruns are excluded. -/
theorem overrun_excluded (g : Goods) (h : g.overrun = true) : g.inScope = false := by
  simp [Goods.inScope, h]

/-- Art. 1(3): end-use goods are excluded. -/
theorem endUse_excluded (g : Goods) (h : g.releasedUnderEndUse = true) : g.inScope = false := by
  simp [Goods.inScope, h]

/-- Art. 1(1): goods outside customs supervision are outside the Regulation. -/
theorem supervision_required (g : Goods) (h : g.underCustomsSupervision = false) :
    g.inScope = false := by
  simp [Goods.inScope, h]

/-! ## Applicants and applications (Arts. 3 to 5, 13) -/

/-- Art. 2(10), (11): national or Union application. -/
inductive ApplicationType where
  /-- Art. 2(10). -/
  | national
  /-- Art. 2(11). -/
  | union
  deriving DecidableEq, Repr

/-- Art. 3: the persons and entities entitled to apply. -/
inductive Applicant where
  /-- Art. 3(1)(a). -/
  | rightHolder
  /-- Art. 3(1)(b): collective rights management bodies of Art. 4(1)(c) of Directive 2004/48. -/
  | collectiveManagementBody
  /-- Art. 3(1)(c): professional defence bodies of Art. 4(1)(d) of Directive 2004/48. -/
  | professionalDefenceBody
  /-- Art. 3(1)(d): groups, operators and inspection bodies under Union GI law. -/
  | unionGIGroup
  /-- Art. 3(2)(a): persons formally authorised by the right-holder to initiate proceedings. -/
  | authorisedUser
  /-- Art. 3(2)(b): groups, operators and inspection bodies under national GI law. -/
  | nationalGIGroup
  /-- Art. 3(3): holder of an exclusive licence covering the entire territory of
      `memberStates` Member States, formally authorised in them. -/
  | exclusiveLicensee (memberStates : Nat)
  deriving DecidableEq, Repr

/-- Art. 3(1)(b), (c): the IPRED categories map onto the applicants of this Regulation; a
    licensee under Art. 4(b) of Directive 2004/48 applies as an authorised user (Art. 3(2)(a)). -/
def Applicant.ofIPRED : EuLaw.IP.Enforcement.IPRED.Applicant → Applicant
  | .rightholder => .rightHolder
  | .licensee => .authorisedUser
  | .collectiveManagementBody => .collectiveManagementBody
  | .professionalDefenceBody => .professionalDefenceBody

/-- Art. 3: which type of application each applicant may submit. -/
def Applicant.mayApplyFor : Applicant → ApplicationType → Bool
  | .rightHolder, _ | .collectiveManagementBody, _ | .professionalDefenceBody, _
  | .unionGIGroup, _ => true
  | .authorisedUser, t | .nationalGIGroup, t => t == .national
  | .exclusiveLicensee n, t => t == .union && decide (2 ≤ n)

/-- Art. 3 chapeau and Art. 4: entitlement to submit an application for a right, given whether the
    applicant is entitled to initiate infringement proceedings in the Member States concerned. -/
def mayApply (a : Applicant) (t : ApplicationType) (r : IPRight)
    (entitledToInitiateProceedings : Bool) : Bool :=
  entitledToInitiateProceedings && a.mayApplyFor t && (t != .union || r.unionWide)

/-- Art. 4: no Union application for a right without Union-wide effect, whoever applies. -/
theorem union_needs_unionWide (a : Applicant) (r : IPRight) (b : Bool) (h : r.unionWide = false) :
    mayApply a .union r b = false := by
  simp [mayApply, h]

/-- Art. 3(1)(b), (c): IPRED collective and professional bodies may file Union applications. -/
theorem ipred_bodies_union :
    (Applicant.ofIPRED .collectiveManagementBody).mayApplyFor .union = true ∧
    (Applicant.ofIPRED .professionalDefenceBody).mayApplyFor .union = true := ⟨rfl, rfl⟩

/-- Art. 3(2)(a): an IPRED licensee may file only a national application. -/
theorem ipred_licensee_national :
    (Applicant.ofIPRED .licensee).mayApplyFor .union = false := rfl

/-- Art. 3(3): an exclusive licence for a single Member State gives no Union application. -/
theorem exclusiveLicensee_one_state : (Applicant.exclusiveLicensee 1).mayApplyFor .union = false :=
  rfl

/-- Art. 5(4): a further application of the same type for the same right in the same Member State
    is admissible only if none exists, or if it is a Union application of an exclusive licensee
    under Art. 3(3). -/
def admissibleFurther (existing : Nat) (t : ApplicationType) (a : Applicant) : Bool :=
  existing == 0 ||
    (t == .union && match a with
      | .exclusiveLicensee _ => true
      | _ => false)

/-- Art. 5(4): a right-holder cannot hold two national applications for the same right. -/
theorem no_second_national (n : Nat) (h : 0 < n) :
    admissibleFurther n .national .rightHolder = false := by
  simp [admissibleFurther]; omega

/-- Art. 5(3): an application after notification of an ex officio suspension must be national and
    submitted within four working days of that notification. -/
def lateApplicationAdmissible (hol : List Date) (notified submitted : Nat) (t : ApplicationType) :
    Bool :=
  decide (submitted ≤ addWorkingDays hol notified 4) && t == .national

/-- Art. 13: rights added to a decision on a Union application must satisfy Art. 4. -/
def mayAddRight (t : ApplicationType) (r : IPRight) : Bool := t != .union || r.unionWide

/-! ## Decisions on applications (Arts. 7 to 9) -/

/-- Arts. 8, 12(6): no fee is charged for an application or an extension request (cents). -/
def applicationFee : Nat := 0

/-- Art. 7(1): the applicant supplies missing information within 10 working days of
    notification of the request. -/
def missingInfoDeadline (hol : List Date) (requestNotified : Nat) : Nat :=
  addWorkingDays hol requestNotified 10

/-- Art. 7(2): rejection where the information is not supplied in time. -/
def rejectedAsIncomplete (hol : List Date) (requestNotified : Nat) (supplied : Option Nat) : Bool :=
  match supplied with
  | some d => decide (missingInfoDeadline hol requestNotified < d)
  | none => true

/-- Art. 9(1), (2): the decision is notified within 30 working days of receipt, or two working
    days where the applicant had been notified of a suspension before applying. -/
def decisionDeadline (hol : List Date) (receipt : Nat) (afterSuspension : Bool) : Nat :=
  addWorkingDays hol receipt (if afterSuspension then 2 else 30)

/-- Art. 7(1), second subparagraph: the Art. 9(1) time-limit is suspended until the missing
    information arrives; `elapsed` working days had already run (assumption). -/
def suspendedDecisionDeadline (hol : List Date) (infoReceived elapsed : Nat) : Nat :=
  addWorkingDays hol infoReceived (30 - elapsed)

/-- Art. 9(2): the decision after a suspension is never later than the ordinary one. -/
theorem afterSuspension_faster (hol : List Date) (receipt : Nat) :
    decisionDeadline hol receipt true ≤ decisionDeadline hol receipt false :=
  addWorkingDays_mono hol receipt (by decide)

/-- Art. 7(1): a suspension never brings the Art. 9(1) deadline forward, provided `elapsed`
    working days had run by the time the information is received. -/
theorem suspension_never_shortens (hol : List Date) (receipt elapsed infoReceived : Nat)
    (he : elapsed ≤ 30) (hr : addWorkingDays hol receipt elapsed ≤ infoReceived) :
    decisionDeadline hol receipt false ≤ suspendedDecisionDeadline hol infoReceived elapsed := by
  show addWorkingDays hol receipt 30 ≤ addWorkingDays hol infoReceived (30 - elapsed)
  calc addWorkingDays hol receipt 30
      = addWorkingDays hol receipt (elapsed + (30 - elapsed)) := by rw [Nat.add_sub_of_le he]
    _ = addWorkingDays hol (addWorkingDays hol receipt elapsed) (30 - elapsed) :=
        addWorkingDays_add hol receipt elapsed (30 - elapsed)
    _ ≤ addWorkingDays hol infoReceived (30 - elapsed) := addWorkingDays_mono_start hol hr _

/-! ## Period of action and extension (Arts. 10 to 12, 39) -/

/-- Art. 10(1), 10(2)(a): a decision takes effect on the day following its adoption. -/
def takesEffect (adoption : Date) : Nat := adoption.toDays + 1

/-- Art. 10(2)(b): in the other Member States of a Union application, on the day following the
    notification, provided the translation costs of Art. 29(3) are paid. -/
def takesEffectElsewhere (notified : Date) (translationsPaid : Bool) : Option Nat :=
  if translationsPaid then some (notified.toDays + 1) else none

/-- Art. 11(1): the last possible day of the period of action, one year from the day following
    adoption (assumption: the anniversary of the adoption). -/
def maxActionEnd (adoption : Date) : Nat := Period.lastDay adoption (.years 1)

/-- Art. 11(1): a period of action from `start` to `stop` is lawful if it starts when the decision
    takes effect (or later, elsewhere) and ends within the one-year cap counted from adoption. -/
def validActionPeriod (adoption : Date) (start stop : Nat) : Bool :=
  decide (takesEffect adoption ≤ start) && decide (start ≤ stop) &&
    decide (stop ≤ maxActionEnd adoption)

/-- Art. 11(2): a late application lacking the information of Art. 6(3)(g) to (i) is granted only
    for the goods suspended, unless that information arrives within 10 working days of the
    notification of the suspension. -/
def limitedToSuspendedGoods (hol : List Date) (notified : Nat) (infoOmitted : Bool)
    (infoSupplied : Option Nat) : Bool :=
  infoOmitted &&
    match infoSupplied with
    | some d => decide (addWorkingDays hol notified 10 < d)
    | none => true

/-- Arts. 11(3), 12(5), 17(1): customs act only within the period, while the right has effect and
    the applicant remains entitled. -/
def customsAct (r : IPRight) (applicantEntitled : Bool) (start stop day : Nat) : Bool :=
  r.inEffect && applicantEntitled && decide (start ≤ day) && decide (day ≤ stop)

/-- Art. 11(3): no action once the right has ceased to have effect. -/
theorem no_action_lapsed (r : IPRight) (h : r.inEffect = false) (b : Bool) (s e d : Nat) :
    customsAct r b s e d = false := by
  simp [customsAct, h]

/-- Art. 12(1), Art. 39: an extension is possible only after discharge of any debt owed under the
    Regulation, and never for applications granted under Regulation 1383/2003. -/
def extensionPossible (debtsDischarged grantedUnder1383 : Bool) : Bool :=
  debtsDischarged && !grantedUnder1383

/-- Art. 39: decisions under Regulation 1383/2003 are not extended. -/
theorem legacy_not_extended (b : Bool) : extensionPossible b true = false := by
  cases b <;> rfl

/-- Art. 12(2): the request may be refused if received less than 30 working days before expiry. -/
def mayRefuseExtension (hol : List Date) (received expiry : Nat) : Bool :=
  decide (expiry < addWorkingDays hol received 30)

/-- Art. 12(2): a later request can be refused whenever an earlier one could. -/
theorem mayRefuse_later (hol : List Date) {r₁ r₂ : Nat} (h : r₁ ≤ r₂) (expiry : Nat)
    (h₁ : mayRefuseExtension hol r₁ expiry = true) : mayRefuseExtension hol r₂ expiry = true := by
  simp only [mayRefuseExtension, decide_eq_true_eq] at h₁ ⊢
  exact Nat.lt_of_lt_of_le h₁ (addWorkingDays_mono_start hol h 30)

/-- Art. 12(3): the decision on extension is notified within 30 working days of the request. -/
def extensionDecisionDeadline (hol : List Date) (received : Nat) : Nat :=
  addWorkingDays hol received 30

/-- Art. 12(4): the extended period runs from the day following expiry of the previous one. -/
def extensionStart (expiry : Date) : Nat := expiry.toDays + 1

/-- Art. 12(4): the extended period does not exceed one year (assumption: it ends at the latest on
    the anniversary of the previous expiry). -/
def maxExtensionEnd (expiry : Date) : Nat := Period.lastDay expiry (.years 1)

/-! ## Suspension of release or detention (Arts. 17, 18) -/

/-- Arts. 17(3), 18(3), 26(3): the declarant or holder of the goods is notified within one
    working day of the suspension or detention. -/
def declarantNotificationDeadline (hol : List Date) (suspension : Nat) : Nat :=
  addWorkingDays hol suspension 1

/-- The notifications following a suspension under Art. 17. -/
structure Notifications where
  /-- Day of the suspension or detention. -/
  suspension : Nat
  /-- Day the declarant or holder of the goods is notified. -/
  declarantNotified : Nat
  /-- Day the holder of the decision is notified. -/
  holderNotified : Nat
  deriving DecidableEq, Repr

/-- Art. 17(3): the declarant is notified within one working day; the holder of the decision on
    the same day or after ("promptly" is not quantified). -/
def Notifications.compliant (hol : List Date) (n : Notifications) : Bool :=
  decide (n.suspension ≤ n.declarantNotified) &&
    decide (n.declarantNotified ≤ declarantNotificationDeadline hol n.suspension) &&
    decide (n.declarantNotified ≤ n.holderNotified)

/-- Art. 18(1): no ex officio suspension of perishable goods. -/
def exOfficioPermitted (perishable : Bool) : Bool := !perishable

/-- An ex officio suspension under Art. 18. -/
structure ExOfficio where
  /-- Day of the suspension or detention. -/
  suspension : Nat
  /-- Day an entitled person was identified, if any (Art. 18(4)(a)). -/
  entitledIdentified : Option Nat
  /-- Day that person was notified (Art. 18(3), third subparagraph). -/
  applicantNotified : Nat
  /-- Day an application under Art. 5(3) was received, if any. -/
  application : Option Nat
  /-- Whether that application was rejected (Art. 18(4)(b)). -/
  applicationRejected : Bool := false
  deriving DecidableEq, Repr

/-- Art. 18(4): the goods are released (or their detention ended) where no entitled person was
    identified within one working day of the suspension, or no application was received under
    Art. 5(3) within four working days of the notification, or it was rejected. -/
def ExOfficio.mustRelease (hol : List Date) (e : ExOfficio) : Bool :=
  (match e.entitledIdentified with
    | some d => decide (addWorkingDays hol e.suspension 1 < d)
    | none => true) ||
  (match e.application with
    | some d => decide (addWorkingDays hol e.applicantNotified 4 < d)
    | none => true) ||
  e.applicationRejected

/-! ## Destruction procedure (Art. 23) -/

/-- Art. 23(1), (3): 10 working days, or three for perishable goods. -/
def destructionPeriod (perishable : Bool) : Nat := if perishable then 3 else 10

/-- Art. 23(1): the period is never longer than 10 working days. -/
theorem destructionPeriod_le (p : Bool) : destructionPeriod p ≤ 10 := by
  cases p <;> decide

/-- Art. 23(1): perishable goods have the shorter period. -/
theorem perishable_period_shorter (hol : List Date) (n : Nat) :
    addWorkingDays hol n (destructionPeriod true) ≤ addWorkingDays hol n (destructionPeriod false) :=
  addWorkingDays_mono hol n (by decide)

/-- Helper for Arts. 23 and 26: an act on day `some d` is in time if `d` is not after the
    deadline; no act is never in time. -/
def onTime (deadline : Nat) : Option Nat → Bool
  | some d => decide (d ≤ deadline)
  | none => false

/-- Arts. 23(1)(c), 26(5), (6): the reaction of the declarant or holder of the goods. -/
inductive Response where
  /-- Written confirmation of agreement to destruction, on the given day. -/
  | agrees (day : Nat)
  /-- Notification of opposition, on the given day. -/
  | opposes (day : Nat)
  /-- No reaction. -/
  | silent
  deriving DecidableEq, Repr

/-- Arts. 23(1)(c), 26(5): agreement confirmed within the period. -/
def Response.agreedBy (deadline : Nat) : Response → Bool
  | .agrees d => decide (d ≤ deadline)
  | _ => false

/-- Arts. 23(1)(c), 26(6): opposition notified within the period. -/
def Response.opposedBy (deadline : Nat) : Response → Bool
  | .opposes d => decide (d ≤ deadline)
  | _ => false

/-- Arts. 23(1)(c), 26(6): neither agreement nor opposition within the period, so customs may
    deem the declarant to have agreed. -/
def Response.deemable (deadline : Nat) (r : Response) : Bool :=
  !r.agreedBy deadline && !r.opposedBy deadline

/-- Arts. 23(1)(c), 26(5), (6): the declarant's agreement, actual or deemed (`customsDeem` is
    the discretion of the customs authorities). -/
def consents (deadline : Nat) (customsDeem : Bool) (r : Response) : Bool :=
  r.agreedBy deadline || (customsDeem && r.deemable deadline)

/-- Arts. 23(1)(c), 26(6): deemed consent from silence, where customs use their discretion. -/
theorem consents_silent (deadline : Nat) : consents deadline true .silent = true := rfl

/-- Arts. 23(1)(c), 26(6): without the customs' decision, silence is no consent. -/
theorem consents_silent_no_deem (deadline : Nat) : consents deadline false .silent = false := rfl

/-- Art. 23(1)(c): an opposition in time excludes consent, whatever customs decide. -/
theorem consents_timely_opposition {deadline d : Nat} (h : d ≤ deadline) (b : Bool) :
    consents deadline b (.opposes d) = false := by
  simp [consents, Response.deemable, Response.agreedBy, Response.opposedBy, h]

/-- Art. 23(1)(c) (assumption): an opposition after the period does not prevent deemed consent. -/
theorem consents_late_opposition {deadline d : Nat} (h : deadline < d) :
    consents deadline true (.opposes d) = true := by
  have : ¬ d ≤ deadline := by omega
  simp [consents, Response.deemable, Response.agreedBy, Response.opposedBy, this]

/-- Art. 23(1)(c): an agreement in time is consent, whatever customs decide. -/
theorem consents_agreement {deadline d : Nat} (h : d ≤ deadline) (b : Bool) :
    consents deadline b (.agrees d) = true := by
  simp [consents, Response.agreedBy, h]

/-- Art. 23(1)(c): the customs' discretion can only add consent, never remove it. -/
theorem consents_deem_mono (deadline : Nat) (r : Response)
    (h : consents deadline false r = true) : consents deadline true r = true := by
  simp only [consents, Bool.false_and, Bool.or_false] at h
  simp [consents, h]

/-- Arts. 23(1)(c), 26(6): customs may deem consent on `day` only once the period has ended. -/
def mayDeemOn (deadline day : Nat) (r : Response) : Bool :=
  decide (deadline < day) && r.deemable deadline

/-- Arts. 23(1)(c), 26(6): no deemed consent before the period has ended. -/
theorem no_deeming_before_expiry {deadline day : Nat} (h : day ≤ deadline) (r : Response) :
    mayDeemOn deadline day r = false := by
  have : ¬ deadline < day := by omega
  simp [mayDeemOn, this]

/-- The facts of an Art. 23 case. -/
structure DestructionCase where
  /-- Art. 2(20). -/
  perishable : Bool
  /-- Day the holder of the decision was notified of the suspension. -/
  holderNotified : Nat
  /-- Day the declarant or holder of the goods was notified of the suspension. -/
  declarantNotified : Nat
  /-- Art. 23(1)(a): day of the written confirmation of infringement, if any. -/
  confirmsInfringement : Option Nat
  /-- Art. 23(1)(b): day of the written agreement to destruction, if any. -/
  agreesToDestruction : Option Nat
  /-- Art. 23(1)(c): reaction of the declarant or holder of the goods. -/
  declarant : Response
  /-- Art. 23(1)(c): customs decide to deem silence as agreement. -/
  customsDeem : Bool
  /-- Art. 23(4): extension granted, in working days. -/
  extensionGranted : Nat := 0
  /-- Art. 23(3), (5): day customs were informed of proceedings, if any. -/
  proceedingsInformed : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 23(1)(a), (b): the period of the holder of the decision. -/
def holderDeadline (hol : List Date) (c : DestructionCase) : Nat :=
  addWorkingDays hol c.holderNotified (destructionPeriod c.perishable)

/-- Art. 23(1)(c): the period of the declarant or holder of the goods. -/
def declarantDeadline (hol : List Date) (c : DestructionCase) : Nat :=
  addWorkingDays hol c.declarantNotified (destructionPeriod c.perishable)

/-- Art. 23(1)(a), (b): both written confirmations of the holder of the decision in time. -/
def holderConfirms (hol : List Date) (c : DestructionCase) : Bool :=
  onTime (holderDeadline hol c) c.confirmsInfringement &&
    onTime (holderDeadline hol c) c.agreesToDestruction

/-- Art. 23(1)(c): actual or deemed agreement of the declarant or holder of the goods. -/
def declarantConsents (hol : List Date) (c : DestructionCase) : Bool :=
  consents (declarantDeadline hol c) c.customsDeem c.declarant

/-- Art. 23(4): at most 10 further working days, never for perishable goods. -/
def extension (c : DestructionCase) : Nat :=
  if c.perishable then 0 else min c.extensionGranted 10

/-- Art. 23(3), (4): the deadline to inform customs of proceedings. -/
def proceedingsDeadline (hol : List Date) (c : DestructionCase) : Nat :=
  addWorkingDays hol c.holderNotified (destructionPeriod c.perishable + extension c)

/-- Arts. 23, 26: what happens to the goods once the periods have run. -/
inductive Outcome where
  /-- Destruction under customs control (Arts. 23(1), (2), 26(5) to (7)). -/
  | destroy
  /-- Detention maintained pending proceedings on infringement (Arts. 23(3), 26(9)). -/
  | proceedings
  /-- Release or end of detention (Arts. 23(1) second subparagraph, 23(5), 26(9)). -/
  | release
  deriving DecidableEq, Repr

/-- Art. 23(1), (3) to (5): the outcome of the destruction procedure. -/
def outcome (hol : List Date) (c : DestructionCase) : Outcome :=
  if holderConfirms hol c && declarantConsents hol c then .destroy
  else if onTime (proceedingsDeadline hol c) c.proceedingsInformed then .proceedings
  else .release

/-- Art. 23(1): destruction if and only if the holder of the decision confirmed both points in
    time and the declarant agreed, actually or by deeming. -/
theorem destroy_iff (hol : List Date) (c : DestructionCase) :
    outcome hol c = .destroy ↔ holderConfirms hol c = true ∧ declarantConsents hol c = true := by
  unfold outcome
  cases holderConfirms hol c <;> cases declarantConsents hol c <;>
    cases onTime (proceedingsDeadline hol c) c.proceedingsInformed <;> simp

/-- Art. 23(1) second subparagraph, 23(5): release if and only if there is neither destruction
    nor timely notice of proceedings. -/
theorem release_iff (hol : List Date) (c : DestructionCase) :
    outcome hol c = .release ↔
      (holderConfirms hol c && declarantConsents hol c) = false ∧
      onTime (proceedingsDeadline hol c) c.proceedingsInformed = false := by
  unfold outcome
  cases holderConfirms hol c <;> cases declarantConsents hol c <;>
    cases onTime (proceedingsDeadline hol c) c.proceedingsInformed <;> simp

/-- Art. 23(1)(c): deemed consent. Where the holder of the decision has confirmed in time, the
    declarant stays silent and customs deem him to agree, the goods are destroyed. -/
theorem deemed_consent (hol : List Date) (c : DestructionCase)
    (hh : holderConfirms hol c = true) (hs : c.declarant = .silent) (hd : c.customsDeem = true) :
    outcome hol c = .destroy := by
  rw [destroy_iff]
  refine ⟨hh, ?_⟩
  simp only [declarantConsents, hs, hd, consents_silent]

/-- Art. 23(1)(c): an opposition in time always prevents destruction under Art. 23. -/
theorem timely_opposition_blocks (hol : List Date) (c : DestructionCase) (d : Nat)
    (ho : c.declarant = .opposes d) (hd : d ≤ declarantDeadline hol c) :
    outcome hol c ≠ .destroy := by
  intro h
  have h2 := ((destroy_iff hol c).mp h).2
  simp only [declarantConsents, ho, consents_timely_opposition hd] at h2
  exact Bool.false_ne_true h2

/-- Art. 23(1)(c): silence without a customs decision to deem it agreement never leads to
    destruction. -/
theorem silence_without_deeming (hol : List Date) (c : DestructionCase)
    (hs : c.declarant = .silent) (hd : c.customsDeem = false) : outcome hol c ≠ .destroy := by
  intro h
  have h2 := ((destroy_iff hol c).mp h).2
  simp only [declarantConsents, hs, hd, consents_silent_no_deem] at h2
  exact Bool.false_ne_true h2

/-- Art. 23(1) second subparagraph: destruction always needs both confirmations of the holder of
    the decision, even if the declarant agrees. -/
theorem destroy_needs_holder (hol : List Date) (c : DestructionCase)
    (h : outcome hol c = .destroy) : holderConfirms hol c = true :=
  ((destroy_iff hol c).mp h).1

/-- Art. 23(1)(c): non-vacuity of deemed consent, a silent declarant whose goods are destroyed. -/
theorem deemed_consent_witness :
    ∃ c : DestructionCase, c.declarant = .silent ∧ outcome [] c = .destroy :=
  ⟨⟨false, 0, 0, some 0, some 0, .silent, true, 0, none⟩, rfl,
    deemed_consent [] _ (by simp [holderConfirms, onTime]) rfl rfl⟩

/-- Art. 23(1) second subparagraph: no confirmation and no proceedings, release. -/
theorem no_confirmation_release (hol : List Date) (c : DestructionCase)
    (h : c.confirmsInfringement = none) (hp : c.proceedingsInformed = none) :
    outcome hol c = .release := by
  simp [outcome, holderConfirms, onTime, h, hp]

/-- Art. 23(4): the extension never exceeds 10 working days. -/
theorem extension_le (c : DestructionCase) : extension c ≤ 10 := by
  unfold extension
  split
  · exact Nat.zero_le _
  · exact Nat.min_le_right _ _

/-- Art. 23(4): no extension for perishable goods. -/
theorem perishable_no_extension (hol : List Date) (c : DestructionCase)
    (h : c.perishable = true) : proceedingsDeadline hol c = holderDeadline hol c := by
  simp [proceedingsDeadline, holderDeadline, extension, h]

/-- Art. 23(3), (4): the proceedings deadline is never before the confirmation deadline. -/
theorem holderDeadline_le_proceedings (hol : List Date) (c : DestructionCase) :
    holderDeadline hol c ≤ proceedingsDeadline hol c :=
  addWorkingDays_mono hol _ (Nat.le_add_right _ _)

/-- Art. 23(3), (4): proceedings must be notified within 20 working days at the latest. -/
theorem proceedingsDeadline_le (hol : List Date) (c : DestructionCase) :
    proceedingsDeadline hol c ≤ addWorkingDays hol c.holderNotified 20 := by
  have h1 := destructionPeriod_le c.perishable
  have h2 := extension_le c
  exact addWorkingDays_mono hol _ (by omega)

/-! ## Early release (Art. 24) and goods for destruction (Art. 25) -/

/-- Art. 24(1): early release is available only for designs, patents, utility models,
    semiconductor topographies and plant varieties. -/
def earlyReleaseRight : RightKind → Bool
  | .design | .patent | .utilityModel | .semiconductorTopography | .communityPlantVariety
  | .nationalPlantVariety => true
  | _ => false

/-- Art. 24(1), (2): early release on request where proceedings were notified, a sufficient
    guarantee is provided, no precautionary measures were authorised and formalities are done. -/
def earlyRelease (k : RightKind) (proceedingsNotified guarantee precautionaryMeasures
    formalitiesCompleted : Bool) : Bool :=
  earlyReleaseRight k && proceedingsNotified && guarantee && !precautionaryMeasures &&
    formalitiesCompleted

/-- Art. 24(1): no early release of goods suspected of infringing a trade mark. -/
theorem no_early_release_tradeMark (a b c d : Bool) : earlyRelease .tradeMark a b c d = false :=
  rfl

/-- Art. 24(1): supplementary protection certificates are not listed. -/
theorem no_early_release_spc : earlyReleaseRight .spcMedicinal = false := rfl

/-- Art. 25(1), (2): customs treatments of goods to be destroyed. -/
inductive Treatment where
  /-- Art. 25(1)(a). -/
  | freeCirculation
  /-- Art. 25(1)(b). -/
  | broughtOut
  /-- Art. 25(1)(c). -/
  | export
  /-- Art. 25(1)(d). -/
  | reExport
  /-- Art. 25(1)(e). -/
  | suspensiveProcedure
  /-- Art. 25(1)(f). -/
  | freeZone
  /-- Art. 25(2): movement under customs supervision with a view to destruction. -/
  | movementForDestruction
  deriving DecidableEq, Repr

/-- Art. 25: whether goods to be destroyed may receive a treatment; release for free circulation
    only for recycling or disposal outside commercial channels with the holder's agreement. -/
def treatmentAllowed (recyclingOrDisposal holderAgrees : Bool) : Treatment → Bool
  | .freeCirculation => recyclingOrDisposal && holderAgrees
  | .movementForDestruction => true
  | _ => false

/-- Art. 25(1)(c): goods to be destroyed are never exported. -/
theorem never_exported (a b : Bool) : treatmentAllowed a b .export = false := rfl

/-! ## Small consignments (Arts. 2(19), 26) -/

/-- Art. 2(19): a consignment. `units` counts goods by CN classification, a retail package or a
    set classified in one CN code being one unit and separate goods of the same CN code
    different units. -/
structure Consignment where
  /-- Postal or express courier consignment. -/
  postalOrExpress : Bool
  /-- Number of units. -/
  units : Nat
  /-- Gross weight in grams. -/
  grossWeightGrams : Nat
  deriving DecidableEq, Repr

/-- Art. 2(19): three units or less, or a gross weight of less than two kilograms. -/
def Consignment.isSmall (c : Consignment) : Bool :=
  c.postalOrExpress && (decide (c.units ≤ 3) || decide (c.grossWeightGrams < 2000))

/-- Art. 2(19): fewer units and less weight keep a consignment small. -/
theorem isSmall_mono (c c' : Consignment) (hp : c'.postalOrExpress = c.postalOrExpress)
    (hu : c'.units ≤ c.units) (hw : c'.grossWeightGrams ≤ c.grossWeightGrams)
    (h : c.isSmall = true) : c'.isSmall = true := by
  simp only [Consignment.isSmall, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  rw [hp]
  refine ⟨h.1, ?_⟩
  rcases h.2 with h2 | h2
  · exact Or.inl (by omega)
  · exact Or.inr (by omega)

/-- Art. 2(19): the two criteria are alternative: 100 units weighing 1.5 kg are small. -/
theorem small_by_weight : (Consignment.mk true 100 1500).isSmall = true := rfl

/-- Art. 2(19): exactly two kilograms is not "less than two kilograms": four units of 2 kg are
    not small. -/
theorem not_small_at_two_kg : (Consignment.mk true 4 2000).isSmall = false := rfl

/-- Art. 2(19): only postal or express courier consignments qualify. -/
theorem not_small_freight : (Consignment.mk false 1 100).isSmall = false := rfl

/-- Art. 26(1): conditions for the small consignments procedure. -/
structure SmallCase where
  /-- Art. 26(1)(a): suspected counterfeit or pirated goods. -/
  infringement : Infringement
  /-- Art. 26(1)(b). -/
  perishable : Bool
  /-- Art. 26(1)(c): covered by a decision granting an application. -/
  coveredByDecision : Bool
  /-- Art. 26(1)(d): requested in the application (Art. 6(3)(q)). -/
  requestedInApplication : Bool
  /-- Art. 26(1)(e). -/
  consignment : Consignment
  deriving DecidableEq, Repr

/-- Art. 26(1): the procedure applies only if all conditions (a) to (e) are met. -/
def SmallCase.applies (s : SmallCase) : Bool :=
  s.infringement.counterfeitOrPirated && !s.perishable && s.coveredByDecision &&
    s.requestedInApplication && s.consignment.isSmall

/-- Art. 26(1)(b): never for perishable goods. -/
theorem small_not_perishable (s : SmallCase) (h : s.perishable = true) : s.applies = false := by
  simp [SmallCase.applies, h]

/-- Art. 26(1)(c): never for ex officio suspensions without a decision. -/
theorem small_needs_decision (s : SmallCase) (h : s.coveredByDecision = false) :
    s.applies = false := by
  simp [SmallCase.applies, h]

/-- The facts of an Art. 26 procedure. -/
structure SmallProcedure where
  /-- Art. 26(3), (4): day the declarant or holder of the goods was notified. -/
  declarantNotified : Nat
  /-- Art. 26(5), (6). -/
  declarant : Response
  /-- Art. 26(6): customs decide to deem silence as agreement. -/
  customsDeem : Bool
  /-- Art. 26(8): day the holder of the decision was notified of the absence of agreement. -/
  holderNotified : Nat
  /-- Art. 26(9): day customs were informed of proceedings, if any. -/
  proceedingsInformed : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 26(4), (5): 10 working days from notification to agree or express a view. -/
def smallDeclarantDeadline (hol : List Date) (p : SmallProcedure) : Nat :=
  addWorkingDays hol p.declarantNotified 10

/-- Art. 26(9): 10 working days from the paragraph 8 notification to inform of proceedings. -/
def smallProceedingsDeadline (hol : List Date) (p : SmallProcedure) : Nat :=
  addWorkingDays hol p.holderNotified 10

/-- Art. 26(5) to (9): outcome of the small consignments procedure. -/
def smallOutcome (hol : List Date) (p : SmallProcedure) : Outcome :=
  if consents (smallDeclarantDeadline hol p) p.customsDeem p.declarant then .destroy
  else if onTime (smallProceedingsDeadline hol p) p.proceedingsInformed then .proceedings
  else .release

/-- Art. 26(5), (6): in the small consignments procedure destruction depends only on the
    declarant's actual or deemed agreement; the holder of the decision confirms nothing. -/
theorem small_destroy_iff (hol : List Date) (p : SmallProcedure) :
    smallOutcome hol p = .destroy ↔
      consents (smallDeclarantDeadline hol p) p.customsDeem p.declarant = true := by
  unfold smallOutcome
  cases consents (smallDeclarantDeadline hol p) p.customsDeem p.declarant <;>
    cases onTime (smallProceedingsDeadline hol p) p.proceedingsInformed <;> simp

/-- Art. 26(6): deemed consent in the small consignments procedure. -/
theorem small_deemed_consent (hol : List Date) (p : SmallProcedure)
    (hs : p.declarant = .silent) (hd : p.customsDeem = true) : smallOutcome hol p = .destroy := by
  rw [small_destroy_iff, hs, hd]
  rfl

/-- Art. 26(9): an opposition in time and no proceedings lead to release. -/
theorem small_opposition_release (hol : List Date) (p : SmallProcedure) (d : Nat)
    (ho : p.declarant = .opposes d) (hd : d ≤ smallDeclarantDeadline hol p)
    (hp : p.proceedingsInformed = none) : smallOutcome hol p = .release := by
  simp [smallOutcome, ho, consents_timely_opposition hd, hp, onTime]

/-! ## Obligations, liability and costs (Arts. 16, 21, 27 to 29, 33) -/

/-- Art. 21: purposes for which the holder of the decision may use the information received. -/
inductive Purpose where
  /-- Art. 21(a): proceedings on infringement. -/
  | infringementProceedings
  /-- Art. 21(b): criminal investigations in the Member State where the goods are found. -/
  | criminalInvestigation
  /-- Art. 21(c): criminal proceedings. -/
  | criminalProceedings
  /-- Art. 21(d): compensation from the infringer or other persons. -/
  | compensation
  /-- Art. 21(e): agreeing destruction under Art. 23(1). -/
  | agreeDestruction
  /-- Art. 21(f): agreeing the guarantee of Art. 24(2)(a). -/
  | agreeGuarantee
  /-- Any other purpose (for example marketing). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 21: permitted uses. -/
def Purpose.permitted : Purpose → Bool
  | .other => false
  | _ => true

/-- Art. 16(2): grounds on which the actions of customs may be suspended. -/
inductive SuspensionGround where
  /-- Art. 16(2)(a): Art. 15 notifications not made. -/
  | noNotification
  /-- Art. 16(2)(b): samples not returned (Art. 19(3)). -/
  | samplesNotReturned
  /-- Art. 16(2)(c): costs or translation not borne (Art. 29(1), (3)). -/
  | costsUnpaid
  /-- Art. 16(2)(d): no proceedings without valid reason (Arts. 23(3), 26(9)). -/
  | noProceedings
  deriving DecidableEq, Repr

/-- Art. 16(1): misuse of information (a purpose not permitted by Art. 21) allows revocation of a
    national decision or suspension of a Union decision in the territory concerned. -/
def misuseSanctionable (p : Purpose) : Bool := !p.permitted

/-- Art. 27: a decision gives no right to compensation for goods not detected (without prejudice
    to national law). -/
def compensationForNonDetection (nationalLawProvides : Bool) : Bool := nationalLawProvides

/-- Art. 28: the holder of the decision is liable to the declarant or holder of the goods where the
    procedure is discontinued by his act or omission, samples are not returned or are damaged by
    his act or omission, or the goods are found not to infringe. -/
def holderLiable (discontinuedByHolder samplesLostByHolder foundNotInfringing : Bool) : Bool :=
  discontinuedByHolder || samplesLostByHolder || foundNotInfringing

/-- Art. 29(1), (3): costs to reimburse on request (cents), plus translation costs for a Union
    application. -/
def costsDue (requested : Bool) (storage destruction translation : Nat) (t : ApplicationType) :
    Nat :=
  (if requested then storage + destruction else 0) + (if t == .union then translation else 0)

/-- Art. 33(7): personal data are kept at most six months after revocation or expiry. -/
def retentionEnd (revokedOrExpired : Date) : Date := revokedOrExpired.addMonths 6

end EuLaw.Customs.IPEnforcement
