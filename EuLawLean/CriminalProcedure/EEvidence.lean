import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.GDPR.Breach
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.CriminalProcedure.InvestigationOrder

/-!
# Regulation (EU) 2023/1543: European Production and Preservation Orders (e-evidence)

Source: Regulation (EU) 2023/1543 of the European Parliament and of the Council of 12 July 2023
on European Production Orders and European Preservation Orders for electronic evidence in
criminal proceedings and for the execution of custodial sentences following criminal
proceedings, OJ L 191, 28.7.2023, p. 118, ELI <http://data.europa.eu/eli/reg/2023/1543/oj>,
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/32023R1543>). Version used:
the consolidated text `02023R1543-20230728` (edition 000.002). CELLAR records no amending act.
The consolidated text records one corrigendum (C1, OJ L 90580, 13.7.2026); it corrects only the
wording of the forms in Annexes I and II (emergency addressing and emergency issuing without
prior validation), not the Articles modelled here. Pending proposals were not checked against
their text; none is modelled.

The consolidated text does not reproduce the recitals, so which Member States are bound by the
Regulation (Art. 3(1) and (2): "another Member State bound by this Regulation") is a parameter
`bound` of the model, not a list.

The companion Directive (EU) 2023/1544 (designated establishments and legal representatives) is
not modelled. Annex IV lists the same 32 categories, in the same order, as Annex D of the
European Investigation Order Directive 2014/41/EU, with wording differences (point 8 adds the
offences affecting the Union's financial interests as defined in Directive 2017/1371), so the
type `InvestigationOrder.AnnexD` is reused as a list of category labels.

## Checked figures and rules

* Art. 1(1): orders addressed to a service provider offering services in the Union and
  established or represented in another Member State, regardless of the location of the data.
* Art. 2(2): criminal proceedings, and execution of a custodial sentence or detention order of at
  least four months, not rendered in absentia, where the convicted person absconded.
  Art. 2(4): not for mutual legal assistance proceedings.
* Art. 3(3): electronic communications services, domain name and IP numbering services, and
  information society services enabling communication or with storage as a defining component;
  financial services excluded. Art. 3(4): enabling use in a Member State plus a substantial
  connection (establishment, significant number of users, or targeting).
* Art. 3(9) to (12): four data categories: subscriber data, data requested for the sole purpose
  of identifying the user, traffic data, content data. Art. 3(18): emergency case.
* Art. 4(1): production of subscriber or identification data: judge, court, investigating judge
  or public prosecutor; other investigating authority with validation by one of those.
  Art. 4(2): traffic (other than identification) or content data: judge, court or investigating
  judge only; validation by one of those. Art. 4(3): preservation of any category: as 4(1).
  Art. 4(5): in a validly established emergency, the 4(1)(b) and 4(3)(b) authorities may issue
  without prior validation (never for traffic or content production), ex post validation at the
  latest within 48 hours, withdrawal and deletion if refused.
* Art. 5(2): necessary, proportionate, and available in a similar domestic case. Art. 5(3):
  subscriber and identification data for all offences. Art. 5(4): traffic and content data only
  for (a) offences with a maximum custodial sentence of at least three years in the issuing
  State, (b) offences of Arts. 3 to 8 of Directive 2019/713, Arts. 3 to 7 of Directive 2011/93,
  Arts. 3 to 8 of Directive 2013/40, if wholly or partly committed by means of an information
  system, (c) Arts. 3 to 12 and 14 of Directive 2017/541, (d) execution of a sentence for an
  offence of (a) to (c). Art. 5(5): ten items (a) to (j). Art. 5(6): controller first, processor
  by exception. Art. 5(8), (9), (10): public authority infrastructure, privileged professionals,
  immunities and press freedom in the enforcing State.
* Art. 6: preservation: necessary and proportionate; all criminal offences if available in a
  similar domestic case, and execution of sentences; Art. 5(8) mutatis mutandis; seven items.
* Art. 7: addressed to the designated establishment or legal representative; in emergencies, to
  any other establishment or legal representative in the Union if they do not react.
* Art. 8: notification of the enforcing authority for traffic (other than identification) and
  content production orders, unless the offence is committed in the issuing State AND the person
  resides there (8(2)); suspensive effect except in emergencies (8(4)).
* Art. 9(2): the EPOC carries items (a) to (h) of Art. 5(5), the notified copy items (a) to (j);
  Art. 9(3): the EPOC-PR carries items (a) to (f) of Art. 6(4).
* Art. 10: 10 days following receipt of the EPOC (10(2), 10(3)); with a notification, transmission
  at the end of the 10-day period or earlier upon confirmation; 8 hours in emergency cases, with a
  96-hour objection by the enforcing authority (10(4)); clarification by the issuing authority
  within five days (10(6)).
* Art. 11(1): preservation ceases after 60 days unless a subsequent request for production is
  confirmed; extension by an additional 30 days during the 60 days. Art. 11(5): five days for
  clarification, after which the provider is exempt.
* Art. 12(1): grounds for refusal raised by the notified enforcing authority within 10 days, or
  96 hours in emergencies: (a) immunities, privileges, press freedom; (b) manifest breach of a
  fundamental right; (c) ne bis in idem; (d) double criminality, except Annex IV offences
  punishable by a maximum of at least three years in the issuing State. Art. 12(2), (3), (4).
* Art. 13: user information without undue delay, unless delayed under Art. 13(3) of Directive
  2016/680; information on remedies. Art. 14: reimbursement if national law provides it.
* Art. 15(1): pecuniary penalties of up to 2 % of total worldwide annual turnover of the
  preceding financial year. Art. 15(2): no liability for good-faith compliance.
* Art. 16(2): recognition decision within five working days; Art. 16(4): seven grounds against
  enforcement of a production order; Art. 16(5): six against a preservation order;
  Art. 16(7): reply within five working days.
* Art. 17: reasoned objection for conflicting third-country law, not based on the absence of
  similar provisions or on the storage location alone, filed within 10 days; court review;
  time limits under national law of the issuing authority (17(9)).
* Arts. 19 and 24: decentralised IT system, alternative means during the transition period and
  where communication through the system is not possible.
* Art. 25(3), Art. 31(1): 18 August 2025. Art. 28: monitoring programme and statistics from
  18 August 2026, data by 31 March; Commission report by 30 June each year from 18 August 2027.
  Art. 32(2): 18 August 2026. Art. 33: evaluation by 18 August 2029.
* Art. 34: entry into force on the twentieth day following publication (28 July 2023), that is
  17 August 2023; application from 18 August 2026; use of the decentralised IT system mandatory
  one year after the adoption of the Art. 25 implementing acts.

## Assumptions

* Day periods (10, 60, 90 and five days) are computed under Regulation 1182/71 (`periodEnd`),
  except those of Art. 17, which Art. 17(9) leaves to the national law of the issuing authority:
  there the calculation is a parameter.
* Instants are minutes from the epoch of `Date.toDays` (`Moment.abs`). Hour periods use
  `GDPR.Breach.hourPeriodEnd`, the first minute after the period (the hour of receipt does not
  count). An act done at minute `t` is within an hour period if `t < hourPeriodEnd`.
* "At the end of that 10-day period" (Art. 10(2)) is read as the first minute after the last day
  of the period: a notified addressee without confirmation complies by transmitting at exactly
  that minute; with an earlier confirmation it may transmit from the confirmation.
* The EPOC is received by the addressee and by the notified enforcing authority at the same
  moment (Art. 8(1): "at the same time"), when a single receipt moment is used.
* A public prosecutor issuing a traffic or content production order is treated as an authority
  of Art. 4(2)(b), needing validation by a judge, a court or an investigating judge.
* The additional 30 days of Art. 11(1) add to the 60 days, giving 90 days from receipt; the
  extension counts only if made within the 60-day period; a confirmation within the running
  period removes the end date (Art. 11(2)).
* Art. 6(3): the "similar domestic case" condition is read as attached to criminal offences, not
  to the execution of sentences, following the order of the words.
* Art. 16(4)(b) (order not issued for an offence of Art. 5(4)) is read as available only against
  traffic and content production orders, since Art. 5(3) allows subscriber and identification
  data for all offences.
* Art. 28(5): the first Commission report is the one due by 30 June 2028.
* Qualitative conditions (necessity and proportionality, manifest breach of fundamental rights,
  immunity, the court's balancing under Art. 17(6)) are Boolean inputs.
-/

namespace EuLaw.CriminalProcedure.EEvidence

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.CriminalProcedure.InvestigationOrder (AnnexD annexD)

/-! ## Dates (Arts. 25, 28, 31 to 34) -/

/-- Art. 34(1): publication in OJ L 191 of 28 July 2023. -/
def published : Date := ⟨2023, 7, 28⟩

/-- Art. 34(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 34(1): the Regulation entered into force on 17 August 2023. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2023, 8, 17⟩ := by decide

/-- Art. 34(2), first subparagraph: the Regulation applies from 18 August 2026. -/
def applicationDate : Date := ⟨2026, 8, 18⟩

/-- Art. 34(2): whether the Regulation applies on day `d`. -/
def applies (d : Date) : Bool := decide (applicationDate ≤ d)

/-- Art. 34: entry into force precedes application. -/
theorem entryIntoForce_lt_application : entryIntoForce < applicationDate := by decide

/-- Art. 25(3): implementing acts on the decentralised IT system by 18 August 2025. -/
def implementingActsDue : Date := ⟨2025, 8, 18⟩

/-- Art. 31(1): notifications of competent authorities and languages by 18 August 2025. -/
def authoritiesNotificationDue : Date := ⟨2025, 8, 18⟩

/-- Art. 28(1): monitoring programme by 18 August 2026; Art. 28(2): statistics from that date. -/
def monitoringFrom : Date := ⟨2026, 8, 18⟩

/-- Art. 32(2): notification of the instruments that continue to apply by 18 August 2026. -/
def instrumentsNotificationDue : Date := ⟨2026, 8, 18⟩

/-- Art. 28(2): the statistics of calendar year `y` are due by 31 March of year `y + 1`. -/
def statisticsDue (y : Nat) : Date := ⟨y + 1, 3, 31⟩

/-- Art. 28(5): the `k`-th annual Commission report (from 0), by 30 June each year from
    18 August 2027 (assumption: the first is due on 30 June 2028). -/
def commissionReportDue (k : Nat) : Date := ⟨2028 + k, 6, 30⟩

/-- Art. 33: evaluation by 18 August 2029. -/
def evaluationDue : Date := ⟨2029, 8, 18⟩

/-- Art. 34(2), second subparagraph: the obligation to use the decentralised IT system applies
    one year after the adoption of the Art. 25 implementing acts (`adopted`, a parameter). -/
def itSystemMandatoryFrom (adopted : Date) : Date := adopted.addMonths 12

/-- Arts. 19(1), 19(5) and 24: written communication must go through the decentralised IT system
    once its use is mandatory and communication through it is possible; otherwise (transition
    period, disruption, data size, forensic requirements) by the most appropriate alternative
    means; never before the Regulation applies (Art. 34(2)). -/
def mustUseITSystem (adopted d : Date) (possible : Bool) : Bool :=
  applies d && decide (itSystemMandatoryFrom adopted ≤ d) && possible

/-! ## Member States, service providers and scope (Arts. 1 to 3) -/

/-- Art. 3(1), (2) and (16): an order is cross-border: the issuing State and the State where the
    designated establishment or legal representative is located are different and both bound
    by the Regulation (`bound` is a parameter, see the module docstring). -/
def crossBorder {S : Type} [DecidableEq S] (bound : S → Bool) (issuing addressee : S) : Bool :=
  bound issuing && bound addressee && decide (issuing ≠ addressee)

/-- Art. 3(3): kinds of service. -/
inductive ServiceKind where
  /-- Art. 3(3)(a): electronic communications services (Directive 2018/1972). -/
  | electronicCommunications
  /-- Art. 3(3)(b): internet domain name and IP numbering services. -/
  | domainNameIP
  /-- Art. 3(3)(c)(i): information society services enabling users to communicate. -/
  | interpersonal
  /-- Art. 3(3)(c)(ii): information society services storing or processing data for users;
      `defining` says whether storage is a defining component of the service. -/
  | storage (defining : Bool)
  /-- Art. 3(3): financial services of Art. 2(2)(b) of Directive 2006/123, excluded. -/
  | financial
  /-- Any other service. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(3): whether the provider of the service is a "service provider". -/
def ServiceKind.covered : ServiceKind → Bool
  | .electronicCommunications | .domainNameIP | .interpersonal => true
  | .storage defining => defining
  | .financial | .other => false

/-- Art. 3(4): facts on the connection with the Union. -/
structure UnionNexus where
  /-- Art. 3(4)(a): natural or legal persons in a Member State can use the services. -/
  enablesUse : Bool
  /-- Art. 3(4)(b): the provider has an establishment in a Member State. -/
  establishment : Bool
  /-- Art. 3(4)(b): a significant number of users in one or more Member States. -/
  significantUsers : Bool
  /-- Art. 3(4)(b): targeting of activities towards one or more Member States. -/
  targeting : Bool
  deriving DecidableEq, Repr

/-- Art. 3(4): "offering services in the Union". -/
def UnionNexus.offers (n : UnionNexus) : Bool :=
  n.enablesUse && (n.establishment || n.significantUsers || n.targeting)

/-- Arts. 2(1), 2(3) and 3(3): the service is within the Regulation. -/
def serviceInScope (k : ServiceKind) (n : UnionNexus) : Bool := k.covered && n.offers

/-- Art. 3(9) to (12): the four data categories. -/
inductive DataCategory where
  /-- Art. 3(9): subscriber data. -/
  | subscriber
  /-- Art. 3(10): data requested for the sole purpose of identifying the user (IP addresses,
      source ports, time stamps). -/
  | identification
  /-- Art. 3(11): traffic data other than identification data. -/
  | traffic
  /-- Art. 3(12): content data. -/
  | content
  deriving DecidableEq, Repr

/-- Arts. 4(2), 5(4), 8(1): the categories subject to the stricter regime (traffic data other
    than identification data, and content data). -/
def DataCategory.sensitive : DataCategory → Bool
  | .traffic | .content => true
  | .subscriber | .identification => false

/-- Art. 4: the two kinds of order. -/
inductive OrderKind where
  /-- Art. 3(1): European Production Order. -/
  | production
  /-- Art. 3(2): European Preservation Order. -/
  | preservation
  deriving DecidableEq, Repr

/-! ## Purpose and offences (Arts. 2(2), 5(3), 5(4), 6(3)) -/

/-- Art. 5(4)(b) and (c): offences listed by reference to harmonising Directives, with the
    Article number of the offence. -/
inductive Listed where
  /-- Art. 5(4)(b)(i): Directive 2019/713 (non-cash means of payment). -/
  | nonCashPaymentFraud (art : Nat)
  /-- Art. 5(4)(b)(ii): Directive 2011/93 (sexual abuse of children). -/
  | childSexualAbuse (art : Nat)
  /-- Art. 5(4)(b)(iii): Directive 2013/40 (attacks against information systems). -/
  | informationSystems (art : Nat)
  /-- Art. 5(4)(c): Directive 2017/541 (terrorism). -/
  | terrorism (art : Nat)
  deriving DecidableEq, Repr

/-- Art. 5(4)(b) and (c): the Articles referred to: 3 to 8, 3 to 7, 3 to 8, and 3 to 12 and 14. -/
def Listed.inRange : Listed → Bool
  | .nonCashPaymentFraud a => 3 ≤ a && a ≤ 8
  | .childSexualAbuse a => 3 ≤ a && a ≤ 7
  | .informationSystems a => 3 ≤ a && a ≤ 8
  | .terrorism a => (3 ≤ a && a ≤ 12) || a == 14

/-- Art. 5(4)(b): the information-system condition applies to point (b), not to the terrorist
    offences of point (c). -/
def Listed.needsInformationSystem : Listed → Bool
  | .terrorism _ => false
  | _ => true

/-- Arts. 5(4) and 12(1)(d): the offence for which the order is issued. -/
structure Offence where
  /-- Maximum custodial sentence in the issuing State, in months. -/
  maxSentenceMonths : Nat
  /-- Art. 5(4)(b), (c): the offence as defined in a listed Directive, if any. -/
  listed : Option Listed := none
  /-- Art. 5(4)(b): wholly or partly committed by means of an information system. -/
  byInformationSystem : Bool := false
  /-- Art. 12(1)(d): the Annex IV category indicated in the EPOC, if any. -/
  annexIV : Option AnnexD := none
  /-- Art. 12(1)(d): the conduct is an offence under the law of the enforcing State. -/
  offenceInEnforcingState : Bool := true
  deriving Repr

/-- Art. 5(4)(a) to (c): the offence allows a traffic or content production order. -/
def Offence.serious (o : Offence) : Bool :=
  decide (36 ≤ o.maxSentenceMonths) ||
    match o.listed with
    | some l => l.inRange && (!l.needsInformationSystem || o.byInformationSystem)
    | none => false

/-- Art. 2(2): the purpose of the order. -/
inductive Purpose where
  /-- Art. 2(2): criminal proceedings for the offence (including those against legal persons). -/
  | proceedings (o : Offence)
  /-- Art. 2(2): execution of a custodial sentence or detention order of `months`, after a
      decision which was or was not rendered in absentia, the convicted person having or not
      having absconded. -/
  | sentenceExecution (o : Offence) (months : Nat) (inAbsentia absconded : Bool)
  deriving Repr

/-- Art. 2(2): the offence underlying the purpose. -/
def Purpose.offence : Purpose → Offence
  | .proceedings o => o
  | .sentenceExecution o _ _ _ => o

/-- Art. 2(2): orders may be issued only for criminal proceedings, or for the execution of a
    sentence of at least four months, not rendered in absentia, where the person absconded. -/
def Purpose.inScope : Purpose → Bool
  | .proceedings _ => true
  | .sentenceExecution _ m inAbsentia absconded => decide (4 ≤ m) && !inAbsentia && absconded

/-- Art. 5(3) and 5(4): the purpose allows a production order for category `c`. -/
def purposeAllows (c : DataCategory) (p : Purpose) : Bool :=
  p.inScope && (!c.sensitive || p.offence.serious)

/-! ## Issuing authorities and validation (Art. 4) -/

/-- Art. 4: the authorities. -/
inductive Authority where
  /-- Art. 4(1)(a) to (3)(a): a judge. -/
  | judge
  /-- Art. 4(1)(a) to (3)(a): a court. -/
  | court
  /-- Art. 4(1)(a) to (3)(a): an investigating judge. -/
  | investigatingJudge
  /-- Art. 4(1)(a) and (3)(a): a public prosecutor. -/
  | prosecutor
  /-- Art. 4(1)(b) to (3)(b): another competent investigating authority. -/
  | investigatingAuthority
  deriving DecidableEq, Repr

/-- Art. 4(1)(a), (2)(a), (3)(a): the authority may issue the order alone (and, by the same
    lists, validate an order under point (b)). Art. 4(2)(a) omits the prosecutor. -/
def Authority.mayIssueAlone (k : OrderKind) (c : DataCategory) : Authority → Bool
  | .judge | .court | .investigatingJudge => true
  | .prosecutor => !(k == .production && c.sensitive)
  | .investigatingAuthority => false

/-- Art. 4: the facts of the issuing of an order. -/
structure Issuance where
  /-- Art. 4: the kind of order. -/
  kind : OrderKind
  /-- Art. 5(5)(d), 6(4)(d): the data category requested. -/
  category : DataCategory
  /-- Art. 4: the issuing authority. -/
  issuer : Authority
  /-- Art. 4(1)(b), (2)(b), (3)(b): the validating authority, if any. -/
  validator : Option Authority := none
  /-- Art. 3(18), 4(5): a validly established emergency case. -/
  emergency : Bool := false
  /-- Art. 4(5): validation can be obtained in time. -/
  validationInTime : Bool := true
  /-- Art. 4(5): the authority could issue in a similar domestic case without validation. -/
  domesticWithoutValidation : Bool := false
  deriving Repr

/-- Art. 4(5): emergency issuing without prior validation: only by an authority of
    Art. 4(1)(b) or 4(3)(b), for subscriber or identification production orders or for
    preservation orders. -/
def emergencyWithoutValidation (i : Issuance) : Bool :=
  i.issuer == .investigatingAuthority && i.emergency && !i.validationInTime &&
    i.domesticWithoutValidation && (i.kind == .preservation || !i.category.sensitive)

/-- Art. 4(1) to (3) and (5): the order is issued or validated by a competent authority. -/
def Issuance.lawful (i : Issuance) : Bool :=
  i.issuer.mayIssueAlone i.kind i.category ||
    (match i.validator with
     | some v => v.mayIssueAlone i.kind i.category
     | none => false) ||
    emergencyWithoutValidation i

/-- Art. 4(5): the instant (minute) by which ex post validation must be sought: 48 hours after
    issuing, as the first minute after the period. -/
def exPostValidationDue (issuedAt : Nat) : Nat := GDPR.Breach.hourPeriodEnd 48 issuedAt

/-- Art. 4(5), third sentence: if ex post validation is refused, the order is withdrawn and the
    data obtained deleted or their use restricted. -/
def mustWithdrawAndDelete (i : Issuance) (exPostGranted : Bool) : Bool :=
  emergencyWithoutValidation i && !exPostGranted

/-- Art. 4(5): emergency issuing without validation never covers traffic or content production
    orders. -/
theorem emergency_not_sensitive_production (i : Issuance)
    (h : emergencyWithoutValidation i = true) :
    i.kind = .preservation ∨ i.category.sensitive = false := by
  unfold emergencyWithoutValidation at h
  cases hk : i.kind <;> cases hc : i.category <;> simp_all [DataCategory.sensitive]

/-- Art. 4(2): a traffic or content production order is lawful only if a judge, a court or an
    investigating judge issued or validated it. -/
theorem sensitive_production_needs_judge (i : Issuance) (hk : i.kind = .production)
    (hc : i.category.sensitive = true) (h : i.lawful = true) :
    (i.issuer = .judge ∨ i.issuer = .court ∨ i.issuer = .investigatingJudge) ∨
      (i.validator = some .judge ∨ i.validator = some .court ∨
        i.validator = some .investigatingJudge) := by
  obtain ⟨k, c, iss, val, e, v, d⟩ := i
  simp only at hk hc h ⊢
  subst hk
  cases c <;> simp [DataCategory.sensitive] at hc <;> cases iss <;> rcases val with _ | w <;>
    (try cases w) <;> simp_all [Issuance.lawful, Authority.mayIssueAlone,
      emergencyWithoutValidation, DataCategory.sensitive]

/-! ## Conditions for production orders (Art. 5) -/

/-- Art. 5(2), (8), (9) and (10): the facts relevant to a production order. -/
structure ProductionFacts where
  /-- Art. 5(1) and (2): the purpose. -/
  purpose : Purpose
  /-- Art. 5(2): necessary and proportionate, considering the rights of the suspect. -/
  necessaryProportionate : Bool := true
  /-- Art. 5(2): a similar order could be issued in a similar domestic case. -/
  domesticallyAvailable : Bool := true
  /-- Art. 5(8): data stored as part of an infrastructure provided to a public authority. -/
  publicAuthorityInfrastructure : Bool := false
  /-- Art. 5(8): that public authority is located in the issuing State. -/
  publicAuthorityInIssuingState : Bool := false
  /-- Art. 5(9): data stored as part of an infrastructure provided to privileged professionals
      and protected by professional privilege in the issuing State. -/
  privilegedInfrastructure : Bool := false
  /-- Art. 5(9)(a): the privileged professional resides in the issuing State. -/
  professionalResidesInIssuing : Bool := false
  /-- Art. 5(9)(b): addressing the privileged professional might harm the investigation. -/
  addressingProfessionalDetrimental : Bool := false
  /-- Art. 5(9)(c): the privileges were waived. -/
  privilegeWaived : Bool := false
  /-- Art. 5(10): the issuing authority finds the data protected by immunities, privileges or
      press freedom rules of the enforcing State. -/
  protectedInEnforcingState : Bool := false
  deriving Repr

/-- Art. 5(8) (and Art. 6(1) mutatis mutandis): public authority infrastructure only if the
    public authority is located in the issuing State. -/
def art5_8 (onPublicInfra publicInIssuing : Bool) : Bool := !onPublicInfra || publicInIssuing

/-- Art. 5(9): privileged professional infrastructure, for traffic and content data. -/
def art5_9 (c : DataCategory) (f : ProductionFacts) : Bool :=
  !(f.privilegedInfrastructure && c.sensitive) || f.professionalResidesInIssuing ||
    f.addressingProfessionalDetrimental || f.privilegeWaived

/-- Art. 5(10), second subparagraph: no traffic or content production order for data protected
    in the enforcing State. -/
def art5_10 (c : DataCategory) (f : ProductionFacts) : Bool :=
  !(c.sensitive && f.protectedInEnforcingState)

/-- Art. 5(1) to (4), (8) to (10): the conditions for issuing a production order are met. -/
def productionAllowed (c : DataCategory) (f : ProductionFacts) : Bool :=
  f.necessaryProportionate && f.domesticallyAvailable && purposeAllows c f.purpose &&
    art5_8 f.publicAuthorityInfrastructure f.publicAuthorityInIssuingState && art5_9 c f &&
    art5_10 c f

/-- Art. 5(4)(a): a maximum sentence of at least three years suffices. -/
theorem serious_of_three_years (o : Offence) (h : 36 ≤ o.maxSentenceMonths) :
    o.serious = true := by
  simp [Offence.serious, h]

/-- Art. 5(4)(c): a terrorist offence of Art. 3 to 12 or 14 of Directive 2017/541 suffices,
    with or without an information system. -/
theorem serious_of_terrorism (o : Offence) (a : Nat) (hl : o.listed = some (.terrorism a))
    (ha : (Listed.terrorism a).inRange = true) : o.serious = true := by
  simp only [Offence.serious, hl, Listed.needsInformationSystem]
  rw [ha]; simp

/-- Arts. 5(3) and 5(4): whatever the purpose allows for traffic or content data, it allows for
    subscriber data. -/
theorem purposeAllows_subscriber (c : DataCategory) (p : Purpose)
    (h : purposeAllows c p = true) : purposeAllows .subscriber p = true := by
  simp only [purposeAllows, Bool.and_eq_true] at h
  simp [purposeAllows, DataCategory.sensitive, h.1]

/-- Art. 5(3): for subscriber and identification data the offence is irrelevant. -/
theorem purposeAllows_nonSensitive (c : DataCategory) (hc : c.sensitive = false) (p : Purpose) :
    purposeAllows c p = p.inScope := by
  simp [purposeAllows, hc]

/-- Art. 5(6): the service provider role. -/
inductive Role where
  /-- Art. 5(6), first subparagraph: controller under Regulation 2016/679. -/
  | controller
  /-- Art. 5(6), second subparagraph: processor acting on behalf of the controller. -/
  | processor
  deriving DecidableEq, Repr

/-- Art. 5(6): the order goes to the controller; to the processor only if the controller cannot
    be identified despite reasonable efforts (a) or addressing it might be detrimental (b). -/
def mayAddress (r : Role) (controllerUnidentifiable detrimental : Bool) : Bool :=
  r == .controller || controllerUnidentifiable || detrimental

/-- Art. 5(7): a processor informs the controller unless the issuing authority asked it not to. -/
def processorInformsController (r : Role) (refrainRequested : Bool) : Bool :=
  r == .processor && !refrainRequested

/-- Art. 5(5): the information items of a production order. -/
inductive Art5Item where
  /-- (a) issuing and validating authority. -/
  | authorities
  /-- (b) addressee. -/
  | addressee
  /-- (c) user or unique identifier. -/
  | user
  /-- (d) data category. -/
  | category
  /-- (e) time range. -/
  | timeRange
  /-- (f) applicable criminal law provisions. -/
  | criminalLaw
  /-- (g) reasons for the emergency. -/
  | emergencyReasons
  /-- (h) confirmation of Art. 5(6) conditions when addressed to a processor. -/
  | processorConfirmation
  /-- (i) grounds for necessity and proportionality. -/
  | necessityGrounds
  /-- (j) summary description of the case. -/
  | caseSummary
  deriving DecidableEq, Repr

/-- Art. 5(5): the ten items, in order. -/
def art5Items : List Art5Item :=
  [.authorities, .addressee, .user, .category, .timeRange, .criminalLaw, .emergencyReasons,
   .processorConfirmation, .necessityGrounds, .caseSummary]

/-- Art. 9(2): the EPOC sent to the addressee carries items (a) to (h); the EPOC sent to a
    notified enforcing authority carries items (a) to (j). -/
def epocItems (toEnforcingAuthority : Bool) : List Art5Item :=
  if toEnforcingAuthority then art5Items else art5Items.take 8

/-- Art. 9(2): the addressee never receives the necessity grounds nor the case summary. -/
theorem addressee_epoc_omits :
    Art5Item.necessityGrounds ∉ epocItems false ∧ Art5Item.caseSummary ∉ epocItems false := by
  decide

/-- Art. 6(4) and 9(3): a preservation order has seven items (a) to (g), of which the EPOC-PR
    carries six, (a) to (f). -/
def epocPRItemCount : Nat := 6

/-! ## Conditions for preservation orders (Art. 6) -/

/-- Art. 6: the facts relevant to a preservation order. -/
structure PreservationFacts where
  /-- Art. 6(3): the purpose. -/
  purpose : Purpose
  /-- Art. 6(2): necessary and proportionate to prevent removal, deletion or alteration with a
      view to a subsequent request for production. -/
  necessaryProportionate : Bool := true
  /-- Art. 6(3): could be issued under the same conditions in a similar domestic case. -/
  domesticallyAvailable : Bool := true
  /-- Art. 6(1) with Art. 5(8): public authority infrastructure. -/
  publicAuthorityInfrastructure : Bool := false
  /-- Art. 6(1) with Art. 5(8): that public authority is in the issuing State. -/
  publicAuthorityInIssuingState : Bool := false
  deriving Repr

/-- Art. 6(1) to (3): the conditions for issuing a preservation order are met, for any data
    category and any criminal offence. -/
def preservationAllowed (f : PreservationFacts) : Bool :=
  f.necessaryProportionate && f.purpose.inScope &&
    (match f.purpose with
     | .proceedings _ => f.domesticallyAvailable
     | .sentenceExecution .. => true) &&
    art5_8 f.publicAuthorityInfrastructure f.publicAuthorityInIssuingState

/-! ## Addressees, notification and certificates (Arts. 7 to 9) -/

/-- Art. 7: the addressee may be any establishment or legal representative in the Union (not
    only the designated one) only in emergencies where the designated one did not react. -/
def anyEstablishmentAllowed (emergency designatedReacted : Bool) : Bool :=
  emergency && !designatedReacted

/-- Art. 8(1) and (2): the enforcing authority must be notified of a traffic or content
    production order, unless the offence is (likely) committed in the issuing State and the
    person whose data are requested resides there. -/
def notificationRequired (k : OrderKind) (c : DataCategory)
    (committedInIssuing residesInIssuing : Bool) : Bool :=
  k == .production && c.sensitive && !(committedInIssuing && residesInIssuing)

/-- Art. 8(4): the notification suspends the addressee's Art. 10(2) obligations, except in
    emergency cases. -/
def suspensive (notified emergency : Bool) : Bool := notified && !emergency

/-- Art. 8(1): no notification for subscriber or identification data, nor for preservation. -/
theorem no_notification_nonSensitive (k : OrderKind) (c : DataCategory)
    (h : k = .preservation ∨ c.sensitive = false) (a b : Bool) :
    notificationRequired k c a b = false := by
  rcases h with h | h <;> subst_vars <;> simp [notificationRequired, *]

/-- Art. 8(2): one link to another Member State (offence or residence) keeps the notification. -/
theorem notification_if_resident_abroad (c : DataCategory) (hc : c.sensitive = true) (a : Bool) :
    notificationRequired .production c a false = true := by
  simp [notificationRequired, hc]

/-! ## Time: instants and periods (Arts. 4(5), 10, 11, 12) -/

/-- Arts. 10 and 12: an instant of receipt: a day and the minute of that day. -/
structure Moment where
  /-- The day. -/
  date : Date
  /-- The minute of the day (below 1440). -/
  minute : Nat
  deriving DecidableEq, Repr

/-- Helper for Arts. 10 and 12: the instant as a minute count. -/
def Moment.abs (m : Moment) : Nat := m.date.toDays * 1440 + m.minute

/-- Helper for Arts. 10 to 12: the first minute after an `n`-day period running from `m`,
    computed under Regulation 1182/71. -/
def dayPeriodEnd (hol : List Date) (m : Moment) (n : Nat) : Nat :=
  (periodEnd hol m.date (.days n) + 1) * 1440

/-- Helper for Arts. 4(5), 10(4) and 12(1): the first minute after an `h`-hour period running
    from `m` (the hour of receipt does not count). -/
def hourEnd (h : Nat) (m : Moment) : Nat := GDPR.Breach.hourPeriodEnd h m.abs

/-! ## Execution of an EPOC (Art. 10) -/

/-- Art. 10(2) to (4): the first minute after the period within which the data must be
    transmitted: 8 hours in emergencies, 10 days otherwise. -/
def productionDeadline (hol : List Date) (receipt : Moment) (emergency : Bool) : Nat :=
  if emergency then hourEnd 8 receipt else dayPeriodEnd hol receipt 10

/-- Arts. 8(4) and 10(2): the first minute at which the addressee may transmit: the end of the
    10-day period for a notified non-emergency order, or the earlier confirmation by the
    enforcing authority; on receipt otherwise. -/
def earliestTransmission (hol : List Date) (receipt : Moment) (notified emergency : Bool)
    (confirmation : Option Nat) : Nat :=
  if suspensive notified emergency then
    match confirmation with
    | some t => min (max t receipt.abs) (dayPeriodEnd hol receipt 10)
    | none => dayPeriodEnd hol receipt 10
  else receipt.abs

/-- Art. 10(2) to (4): a transmission at minute `t` is on time. A notified non-emergency
    addressee transmits at the latest at the end of the 10-day period (that minute included,
    see the Assumptions); others before the end of the period. -/
def transmissionOnTime (hol : List Date) (receipt : Moment) (notified emergency : Bool)
    (confirmation : Option Nat) (t : Nat) : Bool :=
  decide (earliestTransmission hol receipt notified emergency confirmation ≤ t) &&
    if suspensive notified emergency then decide (t ≤ dayPeriodEnd hol receipt 10)
    else decide (t < productionDeadline hol receipt emergency)

/-- Art. 10(6): the last day on which the issuing authority must react to a request for
    clarification: five days after receipt of the Annex III form. -/
def clarificationDue (hol : List Date) (formReceived : Date) : Nat :=
  periodEnd hol formReceived (.days 5)

/-- Art. 10(5) to (8): what the addressee raises with the Annex III form. -/
inductive AddresseeIssue where
  /-- Art. 10(5): possible interference with immunities, privileges or press freedom. -/
  | immunityConcern
  /-- Art. 10(6): incomplete EPOC, manifest errors or insufficient information. -/
  | incomplete
  /-- Art. 10(7): de facto impossibility not attributable to the addressee. -/
  | impossibility
  /-- Art. 10(8): any other reason. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 10(6): the obligations of Art. 10(1) to (4) do not apply until clarification is given;
    Art. 10(7): the issuing authority may end the EPOC. -/
def suspendsObligations : AddresseeIssue → Bool
  | .incomplete => true
  | _ => false

/-- Art. 10(4): an emergency transmission is due 8 hours after receipt, well before the end of
    the 96 hours within which the enforcing authority may still object. -/
theorem emergency_before_objection (r : Moment) : hourEnd 8 r < hourEnd 96 r := by
  unfold hourEnd GDPR.Breach.hourPeriodEnd; omega

/-- Art. 10(2) and (4): with a valid minute of receipt, the emergency deadline (8 hours) is
    earlier than the ordinary one (10 days). -/
theorem emergency_deadline_lt (hol : List Date) (r : Moment) (hm : r.minute < 1440) :
    productionDeadline hol r true < productionDeadline hol r false := by
  have := days_le_periodEnd hol r.date 10
  simp only [productionDeadline, ite_true, hourEnd, GDPR.Breach.hourPeriodEnd, Moment.abs,
    dayPeriodEnd]
  simp only [Bool.false_eq_true, ite_false]
  omega

/-- Arts. 8(4) and 10(2): without confirmation, a notified non-emergency addressee is on time
    only if it transmits exactly at the end of the 10-day period. -/
theorem notified_transmits_at_end (hol : List Date) (r : Moment) (t : Nat) :
    transmissionOnTime hol r true false none t = true ↔ t = dayPeriodEnd hol r 10 := by
  simp only [transmissionOnTime, earliestTransmission, suspensive]
  simp only [Bool.not_false, Bool.and_self, ite_true, Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Art. 10(3): a non-notified addressee is on time if it transmits on receipt. -/
theorem immediate_transmission_on_time (hol : List Date) (r : Moment) (hm : r.minute < 1440) :
    transmissionOnTime hol r false false none r.abs = true := by
  have := days_le_periodEnd hol r.date 10
  simp only [transmissionOnTime, earliestTransmission, suspensive, productionDeadline,
    dayPeriodEnd, Moment.abs]
  simp only [Bool.false_and, Bool.false_eq_true, ite_false, decide_eq_true_eq,
    Bool.and_eq_true]
  omega

/-! ## Execution of an EPOC-PR (Art. 11) -/

/-- Art. 11(1): last day of the preservation obligation: 60 days after receipt, or 90 with the
    additional 30-day extension. -/
def preservationEnd (hol : List Date) (receipt : Date) (extended : Bool) : Nat :=
  periodEnd hol receipt (.days (if extended then 90 else 60))

/-- Art. 11(1): the extension counts only if made during the 60-day period. -/
def extensionTimely (hol : List Date) (receipt extendedOn : Date) : Bool :=
  decide (extendedOn.toDays ≤ preservationEnd hol receipt false)

/-- Art. 11(1) and (2): the last day of preservation (`none`: as long as necessary to produce
    the data, because a subsequent request for production was confirmed in time). -/
def preservationUntil (hol : List Date) (receipt : Date) (extension confirmation : Option Date) :
    Option Nat :=
  let ext := match extension with
    | some e => extensionTimely hol receipt e
    | none => false
  let last := preservationEnd hol receipt ext
  match confirmation with
  | some c => if c.toDays ≤ last then none else some last
  | none => some last

/-- Art. 11(5): the provider is exempt from preservation if the issuing authority did not react
    within five days of receipt of the clarification request. -/
def exemptForNoClarification (hol : List Date) (formReceived : Date) (reaction : Option Date) :
    Bool :=
  match reaction with
  | some r => decide (clarificationDue hol formReceived < r.toDays)
  | none => true

/-- Helper for Art. 11(1): a longer period of days (of at least two days) never ends earlier. -/
theorem periodEnd_days_le (hol : List Date) (r : Date) {a b : Nat} (ha : 2 ≤ a) (hab : a ≤ b) :
    periodEnd hol r (.days a) ≤ periodEnd hol r (.days b) := by
  have h1 := nextWorkingDay_mono hol (show r.toDays + a ≤ r.toDays + b by omega)
  have ha' : (Period.days a).twoDaysOrMore = true := by simp [Period.twoDaysOrMore]; omega
  have hb' : (Period.days b).twoDaysOrMore = true := by simp [Period.twoDaysOrMore]; omega
  simp only [periodEnd, ha', hb', ite_true, Period.lastDay]
  omega

/-- Art. 11(1): preservation lasts at least 60 days after receipt. -/
theorem preservationEnd_ge_60 (hol : List Date) (r : Date) (e : Bool) :
    r.toDays + 60 ≤ preservationEnd hol r e := by
  unfold preservationEnd
  cases e
  · exact days_le_periodEnd hol r 60
  · have := days_le_periodEnd hol r 90; simp only [ite_true]; omega

/-- Art. 11(1): with the extension, preservation lasts at least 90 days after receipt. -/
theorem preservationEnd_extended_ge_90 (hol : List Date) (r : Date) :
    r.toDays + 90 ≤ preservationEnd hol r true :=
  days_le_periodEnd hol r 90

/-- Art. 11(1): the extension never shortens preservation. -/
theorem extension_mono (hol : List Date) (r : Date) :
    preservationEnd hol r false ≤ preservationEnd hol r true := by
  unfold preservationEnd
  exact periodEnd_days_le hol r (by decide) (by decide)

/-- Art. 11(2): a confirmation made in time removes the end date. -/
theorem confirmation_open_ended (hol : List Date) (r c : Date)
    (hc : c.toDays ≤ preservationEnd hol r false) :
    preservationUntil hol r none (some c) = none := by
  simp [preservationUntil, hc]

/-! ## Grounds for refusal of the notified enforcing authority (Art. 12) -/

/-- Art. 12(1): the grounds for refusal. -/
inductive RefusalGround where
  /-- Art. 12(1)(a): immunities, privileges, press freedom rules of the enforcing State. -/
  | immunityOrPress
  /-- Art. 12(1)(b): manifest breach of a fundamental right (Art. 6 TEU, Charter). -/
  | fundamentalRights
  /-- Art. 12(1)(c): ne bis in idem. -/
  | neBisInIdem
  /-- Art. 12(1)(d): the conduct is not an offence in the enforcing State. -/
  | doubleCriminality
  deriving DecidableEq, Repr

/-- Art. 12(1): the facts assessed by the enforcing authority. -/
structure RefusalFacts where
  /-- Art. 12(1)(a): immunity, privilege or press freedom rule preventing execution. -/
  immunity : Bool := false
  /-- Art. 12(1)(b): substantial grounds for a manifest breach of a fundamental right. -/
  manifestBreach : Bool := false
  /-- Art. 12(1)(c): execution would be contrary to ne bis in idem. -/
  neBisInIdem : Bool := false
  /-- Art. 12(1)(d): the offence. -/
  offence : Offence
  deriving Repr

/-- Art. 12(1)(d): double criminality may be invoked unless the conduct is an offence in the
    enforcing State, or the offence is in an Annex IV category punishable in the issuing State
    by a maximum of at least three years. -/
def doubleCriminalityAvailable (o : Offence) : Bool :=
  !o.offenceInEnforcingState && !(o.annexIV.isSome && decide (36 ≤ o.maxSentenceMonths))

/-- Art. 12(1): a ground may be raised only by a notified enforcing authority (Art. 8). -/
def refusalGroundAvailable (notified : Bool) (f : RefusalFacts) : RefusalGround → Bool
  | .immunityOrPress => notified && f.immunity
  | .fundamentalRights => notified && f.manifestBreach
  | .neBisInIdem => notified && f.neBisInIdem
  | .doubleCriminality => notified && doubleCriminalityAvailable f.offence

/-- Art. 12(1) and 10(4): the first minute after the period for raising a ground: 10 days after
    receipt of the notification, 96 hours in emergencies. -/
def refusalDeadline (hol : List Date) (notificationReceipt : Moment) (emergency : Bool) : Nat :=
  if emergency then hourEnd 96 notificationReceipt else dayPeriodEnd hol notificationReceipt 10

/-- Art. 12(3): a ground may be raised only after consultation of the issuing authority, where no
    solution was reached. -/
def mayRaiseAfterConsultation (consulted solutionReached : Bool) : Bool :=
  consulted && !solutionReached

/-- Arts. 10(4) and 12(4): the enforcing authority's response. -/
inductive Objection where
  /-- No ground raised. -/
  | none
  /-- Objection to the transfer or use of all data. -/
  | all
  /-- Partial transfer or use under conditions specified by the enforcing authority. -/
  | conditions
  deriving DecidableEq, Repr

/-- Arts. 10(4), 12(2) and 12(4): what may be done with the data. -/
inductive DataUse where
  /-- The data are used normally. -/
  | free
  /-- Not transferred (12(2)), or deleted or restricted if already transmitted (10(4)). -/
  | blocked
  /-- Used only under the enforcing authority's conditions. -/
  | underConditions
  deriving DecidableEq, Repr

/-- Arts. 10(4), 12(2) and 12(4): the effect of the enforcing authority's response. -/
def dataUse : Objection → DataUse
  | .none => .free
  | .all => .blocked
  | .conditions => .underConditions

/-- Art. 12(1)(d): with an Annex IV offence punishable by at least three years, double
    criminality cannot be invoked. -/
theorem annexIV_no_doubleCriminality (o : Offence) (c : AnnexD) (h1 : o.annexIV = some c)
    (h2 : 36 ≤ o.maxSentenceMonths) : doubleCriminalityAvailable o = false := by
  simp [doubleCriminalityAvailable, h1, h2]

/-- Art. 12(1)(d): the exact condition of the ground. -/
theorem doubleCriminality_iff (o : Offence) :
    doubleCriminalityAvailable o = true ↔
      o.offenceInEnforcingState = false ∧ (o.annexIV = none ∨ o.maxSentenceMonths < 36) := by
  simp [doubleCriminalityAvailable]

/-- Art. 12(1): no ground at all without a notification. -/
theorem no_ground_without_notification (f : RefusalFacts) (g : RefusalGround) :
    refusalGroundAvailable false f g = false := by
  cases g <;> rfl

/-- Arts. 8(1), 10(2) and 12(1): when the addressee and the enforcing authority receive the EPOC
    at the same moment, the 10-day refusal period ends exactly when the addressee must
    transmit, so a timely refusal always precedes the transmission. -/
theorem refusal_before_transmission (hol : List Date) (r : Moment) (t : Nat)
    (h : t < refusalDeadline hol r false) :
    t < earliestTransmission hol r true false none := by
  simpa [refusalDeadline, earliestTransmission, suspensive] using h

/-- Art. 10(4): in emergencies the data may lawfully arrive before the enforcing authority's
    96 hours end (counterexample to "refusal always precedes transmission"). -/
theorem emergency_transmission_before_refusal (hol : List Date) (r : Moment) :
    earliestTransmission hol r true true none < refusalDeadline hol r true := by
  simp only [earliestTransmission, suspensive, Bool.not_true, Bool.and_false, refusalDeadline,
    ite_true, hourEnd, GDPR.Breach.hourPeriodEnd, Bool.false_eq_true, ite_false]
  omega

/-! ## Users, costs and penalties (Arts. 13 to 15) -/

/-- Art. 13(1) and (2): the person whose data are requested is informed without undue delay,
    unless the conditions of Art. 13(3) of Directive 2016/680 justify delaying, restricting or
    omitting it. -/
def informUserNow (directive2016_680Conditions : Bool) : Bool := !directive2016_680Conditions

/-- Art. 14: costs are reimbursed if the national law of the issuing State provides for it for
    domestic orders, except the costs of the decentralised IT system. -/
def reimbursable (nationalLawProvides decentralisedITCost : Bool) : Bool :=
  nationalLawProvides && !decentralisedITCost

/-- Art. 15(1): penalty ceiling, 2 % in basis points. -/
def penaltyCapBp : Nat := 200

/-- Art. 15(1): maximum pecuniary penalty for the worldwide annual turnover of the preceding
    financial year (in cents). -/
def maxPenalty (turnoverCents : Nat) : Nat := turnoverCents * penaltyCapBp / 10000

/-- Art. 15(1): the ceiling grows with turnover. -/
theorem maxPenalty_mono {a b : Nat} (h : a ≤ b) : maxPenalty a ≤ maxPenalty b := by
  unfold maxPenalty penaltyCapBp
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 15(1): the ceiling never exceeds the turnover. -/
theorem maxPenalty_le (t : Nat) : maxPenalty t ≤ t := by
  unfold maxPenalty penaltyCapBp; omega

/-- Art. 15(2): no liability towards users or third parties for prejudice exclusively resulting
    from good-faith compliance (data protection obligations aside). -/
def liableToUsers (goodFaithCompliance exclusivelyFromCompliance : Bool) : Bool :=
  !(goodFaithCompliance && exclusivelyFromCompliance)

/-! ## Enforcement (Art. 16) -/

/-- Art. 16(4) and (5): grounds against enforcement. -/
inductive EnforcementGround where
  /-- Art. 16(4)(a), 16(5)(a): not issued or validated under Art. 4. -/
  | notIssuedUnderArt4
  /-- Art. 16(4)(b): not issued for an offence of Art. 5(4). -/
  | offenceNotInArt5_4
  /-- Art. 16(4)(c), 16(5)(b): de facto impossibility or manifest errors. -/
  | impossibilityOrErrors
  /-- Art. 16(4)(d), 16(5)(c): data not stored at receipt. -/
  | dataNotStored
  /-- Art. 16(4)(e), 16(5)(d): service not covered. -/
  | serviceNotCovered
  /-- Art. 16(4)(f), 16(5)(e): immunities, privileges, press freedom. -/
  | immunityOrPress
  /-- Art. 16(4)(g), 16(5)(f): manifest breach of a fundamental right, on the sole
      information in the certificate. -/
  | fundamentalRights
  deriving DecidableEq, Repr

/-- Art. 16: the facts before the enforcing authority. -/
structure EnforcementFacts where
  /-- The issuing of the order. -/
  issuance : Issuance
  /-- Art. 16(4)(b): the offence. -/
  offence : Offence
  /-- Art. 16(4)(c), 16(5)(b): impossibility or manifest errors. -/
  impossibilityOrErrors : Bool := false
  /-- Art. 3(8), 16(4)(d), 16(5)(c): data stored at the time of receipt of the certificate. -/
  storedAtReceipt : Bool := true
  /-- Art. 16(4)(e), 16(5)(d): the service is covered. -/
  serviceCovered : Bool := true
  /-- Art. 16(4)(f), 16(5)(e): immunity, privilege or press freedom. -/
  immunity : Bool := false
  /-- Art. 16(4)(g), 16(5)(f): manifest breach. -/
  manifestBreach : Bool := false
  deriving Repr

/-- Art. 16(4) and (5): the ground is available against enforcement of the order. Art. 16(4)(b)
    applies only to production orders, read as limited to traffic and content data. -/
def enforcementGroundAvailable (f : EnforcementFacts) : EnforcementGround → Bool
  | .notIssuedUnderArt4 => !f.issuance.lawful
  | .offenceNotInArt5_4 =>
      f.issuance.kind == .production && f.issuance.category.sensitive && !f.offence.serious
  | .impossibilityOrErrors => f.impossibilityOrErrors
  | .dataNotStored => !f.storedAtReceipt
  | .serviceNotCovered => !f.serviceCovered
  | .immunityOrPress => f.immunity
  | .fundamentalRights => f.manifestBreach

/-- Art. 16(4) and (5): all grounds. -/
def allEnforcementGrounds : List EnforcementGround :=
  [.notIssuedUnderArt4, .offenceNotInArt5_4, .impossibilityOrErrors, .dataNotStored,
   .serviceNotCovered, .immunityOrPress, .fundamentalRights]

/-- Art. 16(2): recognition and enforcement unless a ground applies. -/
def recognised (f : EnforcementFacts) : Bool :=
  !(allEnforcementGrounds.any (enforcementGroundAvailable f))

/-- Art. 16(2), second subparagraph: the recognition decision is due no later than five working
    days after receipt of the order (day number). -/
def recognitionDue (hol : List Date) (received : Date) : Nat :=
  Institutions.AccessToDocuments.addWorkingDays hol received.toDays 5

/-- Art. 16(7): the issuing authority replies to a request for information within five working
    days (day number). -/
def issuingReplyDue (hol : List Date) (requested : Date) : Nat :=
  Institutions.AccessToDocuments.addWorkingDays hol requested.toDays 5

/-- Art. 16(2): five working days take at least five calendar days. -/
theorem recognitionDue_ge (hol : List Date) (r : Date) : r.toDays + 5 ≤ recognitionDue hol r :=
  Institutions.AccessToDocuments.le_addWorkingDays hol _ 5

/-- Arts. 12(1) and 16: ne bis in idem and double criminality are grounds for the notified
    enforcing authority only; they have no counterpart among the enforcement grounds. -/
def RefusalGround.enforcementCounterpart : RefusalGround → Option EnforcementGround
  | .immunityOrPress => some .immunityOrPress
  | .fundamentalRights => some .fundamentalRights
  | .neBisInIdem => none
  | .doubleCriminality => none

/-- Art. 16(4)(b): a preservation order cannot be resisted for the gravity of the offence. -/
theorem preservation_no_offence_ground (f : EnforcementFacts)
    (h : f.issuance.kind = .preservation) :
    enforcementGroundAvailable f .offenceNotInArt5_4 = false := by
  simp [enforcementGroundAvailable, h]

/-- Art. 16(10): a pecuniary penalty is imposed for non-compliance with a recognised order. -/
def penaltyDue (recognisedOrder complied : Bool) : Bool := recognisedOrder && !complied

/-! ## Conflicting third-country law (Art. 17) -/

/-- Art. 17(1) and (2): the basis of a reasoned objection. -/
inductive ObjectionBasis where
  /-- Art. 17(1): an obligation under the applicable law of a third country. -/
  | thirdCountryObligation
  /-- Art. 17(2)(a): no similar provisions on orders in the third country. -/
  | noSimilarProvisions
  /-- Art. 17(2)(b): the sole fact that the data are stored in a third country. -/
  | storageLocationOnly
  deriving DecidableEq, Repr

/-- Art. 17(2): only a conflicting obligation founds a reasoned objection. -/
def ObjectionBasis.admissible : ObjectionBasis → Bool
  | .thirdCountryObligation => true
  | .noSimilarProvisions | .storageLocationOnly => false

/-- Art. 17(2) and (9): the objection is filed no later than 10 days after receipt of the EPOC,
    counted under the national law of the issuing authority (`lastDay received 10`). -/
def objectionTimely (lastDay : Date → Nat → Nat) (received filed : Date) : Bool :=
  decide (filed.toDays ≤ lastDay received 10)

/-- Art. 17(5), (6) and (8): the court's decision. -/
inductive CourtOutcome where
  /-- The order is upheld. -/
  | uphold
  /-- The order is lifted. -/
  | lift
  deriving DecidableEq, Repr

/-- Art. 17(4) to (6): the court upholds the order if no conflict exists (the third-country law is
    not applicable, or does not prohibit disclosure); otherwise it weighs the factors of
    Art. 17(6) (`balanceForLifting`, a Boolean input). -/
def courtReview (applicable prohibits balanceForLifting : Bool) : CourtOutcome :=
  if applicable && prohibits && balanceForLifting then .lift else .uphold

/-- Art. 17(5): without a conflict of obligations the order is upheld. -/
theorem no_conflict_upheld (a p b : Bool) (h : (a && p) = false) :
    courtReview a p b = .uphold := by
  cases a <;> cases p <;> simp_all [courtReview]

/-! ## The whole production order -/

/-- Arts. 1 to 5: a European Production Order. -/
structure ProductionOrder (S : Type) where
  /-- Art. 3(14): the issuing State. -/
  issuingState : S
  /-- Art. 3(16): the State of the designated establishment or legal representative. -/
  addresseeState : S
  /-- Art. 3(3): the service. -/
  service : ServiceKind
  /-- Art. 3(4): the Union nexus. -/
  nexus : UnionNexus
  /-- Art. 2(4): proceedings initiated to provide mutual legal assistance. -/
  mutualLegalAssistance : Bool := false
  /-- Art. 4: the issuing. -/
  issuance : Issuance
  /-- Art. 5: the facts. -/
  facts : ProductionFacts

/-- Arts. 1 to 5 and 34(2): the production order may be issued on day `d`. -/
def ProductionOrder.valid {S : Type} [DecidableEq S] (bound : S → Bool) (d : Date)
    (o : ProductionOrder S) : Bool :=
  applies d && o.issuance.kind == .production &&
    crossBorder bound o.issuingState o.addresseeState && serviceInScope o.service o.nexus &&
    !o.mutualLegalAssistance && o.issuance.lawful &&
    productionAllowed o.issuance.category o.facts

/-- Non-vacuity witness (Arts. 4(2) and 5(4)(a)): a judge's order for content data on a fraud
    punishable by five years, sent to a messaging service in another bound Member State. -/
def witness : ProductionOrder Nat :=
  { issuingState := 1, addresseeState := 2, service := .interpersonal,
    nexus := ⟨true, true, false, false⟩,
    issuance := { kind := .production, category := .content, issuer := .judge },
    facts := { purpose := .proceedings { maxSentenceMonths := 60 } } }

/-- Arts. 1 to 5: the witness is a valid order from 18 August 2026, not before. -/
theorem witness_valid :
    witness.valid (fun _ => true) ⟨2026, 8, 18⟩ = true ∧
      witness.valid (fun _ => true) ⟨2026, 8, 17⟩ = false := by
  decide

/-- Art. 5(4) counterexample: the same order for a two-year offence is invalid for content data
    but valid for subscriber data (Art. 5(3)). -/
theorem minor_offence_subscriber_only :
    ({ witness with facts := { purpose := .proceedings { maxSentenceMonths := 24 } } }
      : ProductionOrder Nat).valid (fun _ => true) ⟨2026, 9, 1⟩ = false ∧
    ({ witness with
        issuance := { kind := .production, category := .subscriber, issuer := .judge },
        facts := { purpose := .proceedings { maxSentenceMonths := 24 } } }
      : ProductionOrder Nat).valid (fun _ => true) ⟨2026, 9, 1⟩ = true := by
  decide

end EuLaw.CriminalProcedure.EEvidence
