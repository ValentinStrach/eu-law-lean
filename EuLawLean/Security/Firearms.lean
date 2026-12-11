import EuLawLean.Institutions.AccessToDocuments

/-!
# Regulation (EU) No 258/2012: export authorisation, import and transit measures for firearms (UN Firearms Protocol, Art. 10)

Source: OJ L 94, 30.3.2012, p. 1, ELI <https://eur-lex.europa.eu/eli/reg/2012/258/oj>, text
retrieved from CELLAR on 11 December 2026. The Regulation has never been amended: the only
consolidated version known to CELLAR is 02012R0258-20120419 (the original text). Annex I was never
amended under Art. 5.

## Status (11 December 2026)

* The recast proposal COM(2022) 480 final (procedure 2022/0279(COD)) was adopted as
  Regulation (EU) 2025/41 of 19 December 2024 on import, export and transit measures for firearms,
  essential components and ammunition (recast), OJ L, 2025/41, 22.1.2025,
  ELI <https://eur-lex.europa.eu/eli/reg/2025/41/oj>. Its Art. 45 repeals Regulation 258/2012, but
  under its Art. 46 the recast applies only from **12 February 2029** (only Arts. 2(2), 8(2), 9(1),
  11(6), 14 to 18, 30(8), 34, 35, 38 to 44 and 46 apply from 11 February 2025: delegated acts, the
  electronic licensing system, notification of national import restrictions by 12 August 2028).
  Regulation 258/2012 therefore still governs export authorisations until 11 February 2029, and is
  not spent (no overrides entry is needed). Regulation 2025/41 itself is a separate act (CELEX
  32025R0041), not modelled here.
* Transitional rule of Regulation 2025/41, Art. 44(3): authorisations requested before
  12 February 2029 and pending on that date are granted under this Regulation and are valid for at
  most 12 months from that date. Modelled (`governingRegime`, `transitionalValidityEnd`).

## Modelled

* Art. 2(11) temporary export (at most 24 months), Art. 2(14) kinds of export authorisation,
  Art. 2(15) illicit trafficking.
* Art. 3(1): exclusions from scope (State transfers, military and fully automatic firearms, public
  authorities, recognised collectors with tracing, deactivated firearms, antiques up to 1899).
* Art. 4(1) and (3): authorisation requirement for Annex I items; binding objection of a consulted
  Member State within 10 working days.
* Art. 7(1) to (5): import authorisation and transit checks, the two exceptions, tacit
  non-objection after 20 working days, processing time (60, exceptionally 90 working days), validity.
* Art. 9: simplified procedures (hunters 800 rounds, sport shooters 1 200 rounds, re-export after
  temporary admission, European Firearms Pass), suspension of 10 days extendable to 30.
* Art. 10(2) second subparagraph and Art. 11(1)(a): mandatory refusals (sanctions and arms
  embargoes; criminal record); Art. 11(1)(b) annulment; Art. 11(3) prior refusals.
* Art. 12 (records for at least 20 years, not for Art. 9 exports), Art. 17(3)-(4) suspension at
  the customs office, Art. 22 dates.

## Assumptions

* Whether an item is listed in Annex I (CN codes), the national-law notions (antique replicas,
  recognised collectors) and the qualitative considerations of Art. 10(1) are inputs. The model
  separates what the Regulation makes mandatory (refusal, absence of authorisation) from the
  discretion left by Art. 10(1): an application that passes every mandatory test is `grantable`,
  not necessarily granted.
* Art. 11(1)(a): "punishable by a maximum deprivation of liberty of at least four years" is
  compared in months (at least 48). An offence on the European arrest warrant list
  (Framework Decision 2002/584/JHA Art. 2(2)) counts whatever its penalty.
* Working days (Arts. 4(3), 7(2), 7(4)) are counted with Regulation 1182/71 through
  `AccessToDocuments.addWorkingDays`, the holidays of the Member State concerned being a parameter;
  "within 10 working days" is read as up to the end of the 10th working day after the day of
  consultation. Calendar days (Arts. 9(1)(c), 17(3)) are counted from the day of suspension.
* Art. 7(5): validity is counted in whole months. When the import authorisation states no
  validity, the export authorisation must be valid for at least nine months unless exceptional
  circumstances are invoked; no maximum then applies under this Regulation.
-/

namespace EuLaw.Security.Firearms

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays)

/-! ## Definitions (Art. 2) -/

/-- Art. 2(11): a temporary export is intended for re-importation within at most 24 months. -/
def temporaryExportMaxMonths : Nat := 24

/-- Art. 2(11): whether a planned re-importation period qualifies as a temporary export. -/
def isTemporaryExport (reimportWithinMonths : Nat) : Bool :=
  reimportWithinMonths ≤ temporaryExportMaxMonths

/-- Art. 2(14): the three kinds of export authorisation. -/
inductive AuthKind where
  /-- (a) one exporter, one shipment, one identified final recipient or consignee. -/
  | single
  /-- (b) one exporter, multiple shipments, one identified final recipient or consignee. -/
  | multiple
  /-- (c) one exporter, multiple shipments, several identified recipients in one or more third
      countries. -/
  | global
  deriving DecidableEq, Repr

/-- Art. 2(14): whether an authorisation of a given kind covers a number of shipments and of
    identified recipients (each at least one). -/
def AuthKind.covers : AuthKind → (shipments recipients : Nat) → Bool
  | .single, s, r => s == 1 && r == 1
  | .multiple, s, r => s ≥ 1 && r == 1
  | .global, s, r => s ≥ 1 && r ≥ 1

/-- Art. 2(14): a global authorisation covers whatever a single or multiple one covers. -/
theorem global_covers_of_covers (k : AuthKind) (s r : Nat) (h : k.covers s r = true) :
    AuthKind.global.covers s r = true := by
  cases k <;> simp [AuthKind.covers] at h ⊢ <;> omega

/-- Art. 2(14)(a)-(b): only a global authorisation covers several recipients. -/
theorem several_recipients_need_global (k : AuthKind) (s r : Nat) (hr : 2 ≤ r)
    (h : k.covers s r = true) : k = .global := by
  cases k <;> simp [AuthKind.covers] at h ⊢ <;> omega

/-- Art. 2(15): facts relevant to illicit trafficking of a movement to or from a third country. -/
structure Movement where
  /-- (a) the Member State authorised it in accordance with this Regulation. -/
  authorised : Bool
  /-- (b) the firearms are marked under Art. 4(1)-(2) of Directive 91/477/EEC (now the
      Firearms Directive (EU) 2021/555, Art. 4). -/
  markedUnderDirective : Bool
  /-- (c) the movement is an import. -/
  isImport : Bool
  /-- (c) imported firearms bear an import marking (first country of import) or a unique marking. -/
  importMarked : Bool
  deriving DecidableEq, Repr

/-- Art. 2(15): illicit trafficking if any of points (a) to (c) applies. -/
def Movement.illicit (m : Movement) : Bool :=
  !m.authorised || !m.markedUnderDirective || (m.isImport && !m.importMarked)

/-- Art. 2(15)(a): any unauthorised movement is illicit trafficking, however well marked. -/
theorem unauthorised_illicit (m : Movement) (h : m.authorised = false) : m.illicit = true := by
  simp [Movement.illicit, h]

/-! ## Scope (Art. 3) -/

/-- Facts deciding whether a transaction falls within the Regulation. -/
structure Transaction where
  /-- (a) State to State transaction or State transfer. -/
  stateTransfer : Bool := false
  /-- (b) specially designed for military use, or a fully automatic firearm. -/
  militaryOrFullyAutomatic : Bool := false
  /-- (c) destined for the armed forces, police or public authorities of the Member States. -/
  forMemberStateAuthorities : Bool := false
  /-- (d) collector or cultural body recognised by its Member State for this Regulation. -/
  recognisedCollector : Bool := false
  /-- (d) tracing measures are ensured for that collector. -/
  tracingEnsured : Bool := false
  /-- (e) deactivated firearm (Art. 2(5)). -/
  deactivated : Bool := false
  /-- (f) antique or replica as defined by national law. -/
  antiqueUnderNationalLaw : Bool := false
  /-- (f) year of manufacture, if known (for an original, not a replica). -/
  manufactureYear : Option Nat := none
  /-- (f) the item is a replica. -/
  replica : Bool := false
  /-- Art. 4(1): the item is listed in Annex I. -/
  listedInAnnexI : Bool := true
  deriving DecidableEq, Repr

/-- Art. 3(1)(f): antiques do not include firearms manufactured after 1899. -/
def Transaction.antiqueExcluded (t : Transaction) : Bool :=
  t.antiqueUnderNationalLaw &&
    (t.replica || match t.manufactureYear with
      | some y => y ≤ 1899
      | none => false)

/-- Art. 3(1): whether the transaction is excluded from the Regulation. -/
def Transaction.excluded (t : Transaction) : Bool :=
  t.stateTransfer || t.militaryOrFullyAutomatic || t.forMemberStateAuthorities ||
    (t.recognisedCollector && t.tracingEnsured) || t.deactivated || t.antiqueExcluded

/-- Arts. 3(1) and 4(1): an export authorisation regime applies (before Art. 9). -/
def Transaction.inScope (t : Transaction) : Bool := !t.excluded && t.listedInAnnexI

/-- Art. 3(1)(f): a firearm made in 1900 is no antique for the Regulation, whatever national law
    says. -/
theorem made_1900_not_antique (t : Transaction) (h : t.manufactureYear = some 1900)
    (hr : t.replica = false) : t.antiqueExcluded = false := by
  simp [Transaction.antiqueExcluded, h, hr]

/-- Art. 3(1)(d): a recognised collector without tracing measures stays within scope. -/
theorem collector_needs_tracing :
    ({ recognisedCollector := true, tracingEnsured := false } : Transaction).inScope = true := by
  decide

/-! ## Consultation of other Member States (Art. 4(3)) -/

/-- Art. 4(3): consulted Member States make their objections known within 10 working days. -/
def consultationWorkingDays : Nat := 10

/-- Art. 4(3): last day (day number) for an objection, `consulted` being the day of consultation. -/
def objectionDeadline (hol : List Date) (consulted : Date) : Nat :=
  addWorkingDays hol consulted.toDays consultationWorkingDays

/-- Art. 4(3): an objection binds the Member State of the application if made in time. -/
def objectionBinds (hol : List Date) (consulted : Date) (objection : Option Date) : Bool :=
  match objection with
  | some d => d.toDays ≤ objectionDeadline hol consulted
  | none => false

/-- Art. 4(3): the objection period lasts at least 10 calendar days. -/
theorem objectionDeadline_ge (hol : List Date) (c : Date) :
    c.toDays + 10 ≤ objectionDeadline hol c :=
  EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol c.toDays 10

/-! ## Import and transit checks (Art. 7(1)-(3)) -/

/-- How the goods travel through a third country of transit. -/
structure TransitLeg where
  /-- By sea or air through ports or airports of the transit country. -/
  seaOrAir : Bool
  /-- Transhipment or change of means of transport there. -/
  transhipment : Bool
  /-- Written notice of no objection received before shipment. -/
  noObjectionNotice : Bool
  /-- Day of the exporter's written request for no objection. -/
  requested : Date
  /-- An objection was received. -/
  objected : Bool
  deriving DecidableEq, Repr

/-- Art. 7(2): a Member State may treat silence as no objection after 20 working days. -/
def tacitTransitWorkingDays : Nat := 20

/-- Art. 7(1)(b) and (2): the transit leg is cleared on day `today`. -/
def TransitLeg.cleared (hol : List Date) (tacitOption : Bool) (temporaryLawful : Bool)
    (today : Date) (l : TransitLeg) : Bool :=
  -- first indent: sea or air without transhipment; second indent: lawful temporary export
  (l.seaOrAir && !l.transhipment) || temporaryLawful ||
    (!l.objected &&
      (l.noObjectionNotice ||
        (tacitOption &&
          addWorkingDays hol l.requested.toDays tacitTransitWorkingDays < today.toDays)))

/-- Art. 7(1)(b): an express objection of the transit country blocks the export, unless one of the
    two exceptions applies. -/
theorem objection_blocks (hol : List Date) (tac : Bool) (today : Date) (l : TransitLeg)
    (hobj : l.objected = true) (hs : (l.seaOrAir && !l.transhipment) = false) :
    l.cleared hol tac false today = false := by
  simp [TransitLeg.cleared, hobj, hs]

/-! ## Processing time and validity (Art. 7(4)-(5)) -/

/-- Art. 7(4): normal maximum processing time, in working days from complete information. -/
def processingWorkingDays : Nat := 60

/-- Art. 7(4): maximum in exceptional circumstances and for duly justified reasons. -/
def processingWorkingDaysExceptional : Nat := 90

/-- Art. 7(4): last day for the decision. -/
def decisionDeadline (hol : List Date) (complete : Date) (exceptional : Bool) : Nat :=
  addWorkingDays hol complete.toDays
    (if exceptional then processingWorkingDaysExceptional else processingWorkingDays)

/-- Art. 7(4): the extension can only lengthen the period. -/
theorem decisionDeadline_mono (hol : List Date) (c : Date) :
    decisionDeadline hol c false ≤ decisionDeadline hol c true :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays_mono hol _ (by decide)

/-- Art. 7(5): minimum validity (months) when the import authorisation states none. -/
def defaultMinValidityMonths : Nat := 9

/-- Art. 7(5): whether a validity of `months` is allowed, given the validity of the import
    authorisation (`none` if it specifies none). -/
def validityAllowed (importValidity : Option Nat) (exceptional : Bool) (months : Nat) : Bool :=
  match importValidity with
  | some v => months ≤ v
  | none => exceptional || defaultMinValidityMonths ≤ months

/-- Art. 7(5) first sentence: never longer than the import authorisation. -/
theorem validity_le_import (v m : Nat) (e : Bool) (h : validityAllowed (some v) e m = true) :
    m ≤ v := by
  simpa [validityAllowed] using h

/-! ## Simplified procedures (Art. 9) -/

/-- Art. 9(1)(a)(i): who travels. -/
inductive Traveller where
  | hunter
  | sportShooter
  deriving DecidableEq, Repr

/-- Art. 9(1)(a)(i), third indent: maximum rounds of related ammunition. -/
def roundsLimit : Traveller → Nat
  | .hunter => 800
  | .sportShooter => 1200

/-- A journey of a hunter or sport shooter with accompanied personal effects. -/
structure Journey where
  traveller : Traveller
  /-- Reasons substantiated (invitation or other proof of the activity in the destination). -/
  substantiated : Bool
  /-- Rounds of ammunition carried. -/
  rounds : Nat
  /-- Essential components carried are marked (or none are carried). -/
  componentsMarked : Bool := true
  /-- Leaving the Union through the Member State of residence. -/
  exitViaResidenceState : Bool
  /-- A European Firearms Pass is produced. -/
  europeanFirearmsPass : Bool
  /-- Another document accepted by the Member State of residence is produced. -/
  otherAcceptedDocument : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(1)(b): the document required at exit is produced. -/
def Journey.documentOk (j : Journey) : Bool :=
  j.europeanFirearmsPass || (j.exitViaResidenceState && j.otherAcceptedDocument)

/-- Art. 9(1)(a)(i) and (b): temporary export without an export authorisation. -/
def Journey.exempt (j : Journey) : Bool :=
  j.substantiated && j.rounds ≤ roundsLimit j.traveller && j.componentsMarked && j.documentOk

/-- Art. 9(1)(a)(i): exceeding the ammunition limit loses the exemption. -/
theorem over_limit_not_exempt (j : Journey) (h : roundsLimit j.traveller < j.rounds) :
    j.exempt = false := by
  simp [Journey.exempt]; intros; omega

/-- Art. 9(1)(a)(i): carrying fewer rounds never loses the exemption. -/
theorem exempt_fewer_rounds (j : Journey) (n : Nat) (hn : n ≤ j.rounds) (h : j.exempt = true) :
    ({ j with rounds := n } : Journey).exempt = true := by
  unfold Journey.exempt Journey.documentOk at *
  have hl : (decide (j.rounds ≤ roundsLimit j.traveller)) = true := by
    cases hd : decide (j.rounds ≤ roundsLimit j.traveller) <;> simp_all
  have hl' : j.rounds ≤ roundsLimit j.traveller := of_decide_eq_true hl
  have hn' : decide (n ≤ roundsLimit j.traveller) = true := decide_eq_true (by omega)
  simp only [hn']
  cases h1 : j.substantiated <;> cases h2 : j.componentsMarked <;> simp_all

/-- Art. 9(1)(b): leaving through another Member State requires the European Firearms Pass. -/
theorem other_state_needs_pass (j : Journey) (h1 : j.exitViaResidenceState = false)
    (h2 : j.europeanFirearmsPass = false) : j.exempt = false := by
  simp [Journey.exempt, Journey.documentOk, h1, h2]

/-- Art. 9(1)(a)(ii) and 9(2)(a): re-export after temporary admission is simplified only if the
    firearms remain the property of a person established outside the Union and go back to them. -/
def reExportSimplified (ownerOutsideUnion returnedToOwner : Bool) : Bool :=
  ownerOutsideUnion && returnedToOwner

/-! ## Suspension (Arts. 9(1)(c) and 17(3)-(4)) -/

/-- Arts. 9(1)(c) and 17(3): normal maximum suspension, in days. -/
def suspensionDays : Nat := 10

/-- Arts. 9(1)(c) and 17(3): maximum in exceptional circumstances. -/
def suspensionDaysExceptional : Nat := 30

/-- Arts. 9(1)(c) and 17(3): whether a suspension of `days` days is lawful. -/
def suspensionLawful (exceptional : Bool) (days : Nat) : Bool :=
  days ≤ if exceptional then suspensionDaysExceptional else suspensionDays

/-- No suspension can exceed 30 days. -/
theorem suspension_le_30 (e : Bool) (d : Nat) (h : suspensionLawful e d = true) : d ≤ 30 := by
  cases e <;> simp [suspensionLawful, suspensionDays, suspensionDaysExceptional] at h <;> omega

/-- Art. 17(4): what must happen by the end of the suspension. -/
inductive SuspensionOutcome where
  | release
  /-- Art. 11(1)(b): annul, suspend, modify or revoke the authorisation. -/
  | annulOrRevoke
  deriving DecidableEq, Repr

/-- Art. 17(3): grounds for suspicion at the customs office. -/
def customsSuspensionGround (infoNotTakenIntoAccount materialChange : Bool) : Bool :=
  infoNotTakenIntoAccount || materialChange

/-! ## Refusal grounds and the decision (Arts. 4, 7, 10, 11) -/

/-- Art. 11(1)(a): maximum penalty threshold, in months (four years). -/
def penaltyThresholdMonths : Nat := 48

/-- A criminal conviction of the applicant. -/
structure Conviction where
  /-- The conduct is an offence listed in Art. 2(2) of Framework Decision 2002/584/JHA. -/
  eawListed : Bool
  /-- Maximum deprivation of liberty for the offence, in months. -/
  maxPenaltyMonths : Nat
  deriving DecidableEq, Repr

/-- Art. 11(1)(a): the conviction compels refusal. -/
def Conviction.disqualifies (c : Conviction) : Bool :=
  c.eawListed || penaltyThresholdMonths ≤ c.maxPenaltyMonths

/-- An application for an export authorisation (Art. 4(1)). -/
structure Application where
  transaction : Transaction := {}
  /-- Art. 9: the export falls under a simplified procedure. -/
  simplified : Bool := false
  /-- Art. 11(1)(a): convictions of the applicant. -/
  convictions : List Conviction := []
  /-- Art. 10(2), second subparagraph: an arms embargo or sanction (Council, OSCE, UN Security
      Council) forbids the export. -/
  embargo : Bool := false
  /-- Art. 4(3): a consulted Member State objected in time. -/
  bindingObjection : Bool := false
  /-- Art. 7(1)(a) and (3): proof that the importing third country authorised the import. -/
  importAuthorised : Bool := true
  /-- Art. 7(1)(b): every transit leg is cleared. -/
  transitCleared : Bool := true
  /-- Art. 11(3): another Member State refused an essentially identical transaction. -/
  identicalRefusalElsewhere : Bool := false
  deriving Repr

/-- Outcome of the mandatory tests. -/
inductive Outcome where
  /-- Outside the Regulation (Art. 3) or not listed in Annex I. -/
  | notCovered
  /-- No authorisation required (Art. 9). -/
  | noAuthorisationNeeded
  /-- Refusal compelled by the Regulation. -/
  | mustRefuse
  /-- Grantable; Art. 10(1) discretion remains. If another Member State refused an essentially
      identical transaction, a grant must be notified with reasons (Art. 11(3)). -/
  | grantable (notifyOthersIfGranted : Bool)
  deriving DecidableEq, Repr

/-- Arts. 3, 4, 7, 9, 10 and 11: outcome of the mandatory tests. -/
def assess (a : Application) : Outcome :=
  if !a.transaction.inScope then .notCovered
  else if a.simplified then .noAuthorisationNeeded
  else if a.convictions.any Conviction.disqualifies || a.embargo || a.bindingObjection ||
      !a.importAuthorised || !a.transitCleared then .mustRefuse
  else .grantable a.identicalRefusalElsewhere

/-- Art. 11(1)(a): a disqualifying conviction always compels refusal of a covered,
    non-simplified export. -/
theorem conviction_refuses (a : Application) (c : Conviction) (hc : c ∈ a.convictions)
    (hd : c.disqualifies = true) (hs : a.transaction.inScope = true) (hsimp : a.simplified = false) :
    assess a = .mustRefuse := by
  have : a.convictions.any Conviction.disqualifies = true := List.any_eq_true.mpr ⟨c, hc, hd⟩
  simp [assess, hs, hsimp, this]

/-- Art. 10(2): an arms embargo compels refusal. -/
theorem embargo_refuses (a : Application) (he : a.embargo = true)
    (hs : a.transaction.inScope = true) (hsimp : a.simplified = false) :
    assess a = .mustRefuse := by
  simp [assess, hs, hsimp, he]

/-- Art. 11(1)(a): a three-year maximum penalty for an offence outside the EAW list does not
    disqualify; four years does. -/
theorem penalty_threshold :
    ({ eawListed := false, maxPenaltyMonths := 36 } : Conviction).disqualifies = false ∧
    ({ eawListed := false, maxPenaltyMonths := 48 } : Conviction).disqualifies = true := by
  decide

/-- Art. 11(3): a refusal elsewhere does not bind; it only adds a notification duty. -/
theorem refusal_elsewhere_not_binding (a : Application)
    (h : assess a = .grantable false) :
    assess { a with identicalRefusalElsewhere := true } = .grantable true := by
  unfold assess at h ⊢
  by_cases h1 : a.transaction.inScope = true <;> by_cases h2 : a.simplified = true <;>
    simp_all
  split at h <;> simp_all

/-! ## Records (Art. 12) -/

/-- Art. 12: information is kept for not less than 20 years. -/
def recordYears : Nat := 20

/-- Art. 12: whether keeping records for `years` complies; Art. 9 exports are outside Art. 12. -/
def recordsComply (simplifiedExport : Bool) (years : Nat) : Bool :=
  simplifiedExport || recordYears ≤ years

/-! ## Dates (Art. 22) and the recast (Regulation (EU) 2025/41) -/

/-- Art. 22: date of application. -/
def applicationDate : Date := ⟨2013, 9, 30⟩

/-- Regulation (EU) 2025/41, Art. 46: the recast applies from this date. -/
def recastApplies : Date := ⟨2029, 2, 12⟩

/-- Which regime governs an application. -/
inductive Regime where
  | reg258_2012
  | reg2025_41
  deriving DecidableEq, Repr

/-- Regulation (EU) 2025/41, Arts. 44(3) and 46: an application made before 12 February 2029 is
    decided under Regulation 258/2012, even if pending on that date. -/
def governingRegime (applied : Date) : Regime :=
  if applied < recastApplies then .reg258_2012 else .reg2025_41

/-- Regulation (EU) 2025/41, Art. 44(3): such an authorisation is valid at most 12 months from
    12 February 2029 (last day, inclusive: 12 February 2030 read as the end of the period). -/
def transitionalValidityEnd : Date := recastApplies.addMonths 12

/-- Art. 44(3) of the recast: an authorisation granted under the old rules after 12 February 2029
    can never be valid beyond 12 February 2030. -/
theorem transitionalValidityEnd_eq : transitionalValidityEnd = ⟨2030, 2, 12⟩ := by decide

end EuLaw.Security.Firearms
