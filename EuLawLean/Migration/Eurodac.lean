import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.GDPR.Breach

/-!
# Regulation (EU) 2024/1358: Eurodac (recast)

Regulation (EU) 2024/1358 of the European Parliament and of the Council of 14 May 2024 on the
establishment of 'Eurodac' for the comparison of biometric data in order to effectively apply
Regulations (EU) 2024/1351 and (EU) 2024/1350 and Council Directive 2001/55/EC and to identify
illegally staying third-country nationals and stateless persons and on requests for the
comparison with Eurodac data by Member States' law enforcement authorities and Europol for law
enforcement purposes, amending Regulations (EU) 2018/1240 and (EU) 2019/818 and repealing
Regulation (EU) No 603/2013, OJ L, 2024/1358, 22.5.2024, ELI
<http://data.europa.eu/eli/reg/2024/1358/oj>, CELEX 32024R1358.

## Version used

Consolidated version 02024R1358-20240522 (CELLAR). It has never been amended. Its header lists
one corrigendum, C1 (OJ L, 2025/90925, 25.11.2025), whose markers in the consolidated text
concern Art. 12(1)(r) (statistics on marked and unmarked datasets), Art. 17(3), Art. 18(1)
first subparagraph and Art. 19(2); the corrected wording is the one used here. CELLAR records
no amending act. No judgment of the Court of Justice is linked to the act by CELLAR, and none
is cited. The Asylum and Migration Management Regulation (EU) 2024/1351 and the Resettlement
Regulation (EU) 2024/1350, to which the act refers, are not imported: their concepts
(registration, take charge, relocation, admission) are inputs here.
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1(1): the purposes (a) to (j) (context only).
* Art. 2: 'serious criminal offence' is an offence corresponding to Art. 2(2) of Framework
  Decision 2002/584/JHA punishable by a custodial sentence or detention order for a maximum of
  at least three years; 'minor' is a person below 18.
* Art. 13(1): duty to take the biometric data of the persons of Arts. 15(1), 18(1) and (2),
  20(1), 22(1), 23(1), 24(1) and 26(1). Art. 13(5): no administrative measures against a
  vulnerable person whose fingertips or face make it impossible, unless intentionally caused.
* Art. 14(1): minimum age six; a child of uncertain age with no supporting proof is considered
  under six; coercion of a minor only where Union or national law permits it, as a last resort
  and proportionate. Art. 14(3): data of a child under 14 used for law enforcement against that
  child only on grounds additional to Art. 33(1)(d).
* Art. 15(1): applicants for international protection aged six or more; transmission no later
  than 72 hours from registration (point (a)) or from the taking of the data at the border
  (point (b)); retake: 48 hours after the successful retake. Art. 15(2): health grounds, 48
  hours after they cease; serious technical problems: a further 48 hours at most.
* Art. 18(1): persons registered for an admission procedure under Regulation 2024/1350: before
  the conclusion on admission, not if a negative conclusion is reached without comparison.
  Art. 18(2): 72 hours after the decision to grant protection or humanitarian status
  (point (a)), refuse admission (point (b)) or discontinue the procedure (point (c)).
  Art. 18(3): retake and health grounds "as soon as possible" (no hour limit).
* Art. 20(1): persons admitted under a national resettlement scheme: 72 hours after the grant;
  Art. 20(2) retake as soon as possible; Art. 20(3) health grounds, 48 hours.
* Art. 22(1) and (2): irregular crossing of the external border: 72 hours after apprehension;
  only for persons not turned back. Art. 22(4): custody exceeding 72 hours: before release.
  Art. 22(5) retake 48 hours; Art. 22(6) health 48 hours and technical problems 48 hours more.
* Art. 23(1) and (2): illegally staying persons: 72 hours after being found illegally staying;
  Art. 23(4) retake 48 hours; Art. 23(5) health 48 hours, technical problems 48 hours more.
* Art. 24(1) and (2): persons disembarked after a search and rescue operation: 72 hours after
  disembarkation; Art. 24(4) retake 48 hours; Art. 24(5) health 48 hours, technical problems
  48 hours more; Art. 24(6) sudden influx: 48 hours more, for at most one month from the
  notification.
* Art. 26(1) and (2): beneficiaries of temporary protection: 10 days after registration;
  Art. 26(3) retake 48 hours; Art. 26(4) health 48 hours, technical problems 48 hours more.
* Arts. 16(4), 30(2), 31(1) and (4): Eurodac informs the other Member States of origin within
  72 hours.
* Art. 27(1) and (2), Art. 28(1) to (3): which datasets are compared with which; Art. 27(4):
  data transmitted only on a hit; Art. 27(5): a hit useful for Art. 1(1)(a) takes precedence.
* Art. 29: storage of 10 years (applicants, para. 1), not recorded (Art. 18(1), para. 2),
  5 years (Art. 18(2)(a), para. 3), 3 years (Art. 18(2)(b) and (c), para. 4), 5 years
  (Arts. 20, 22, 23 and 24, paras. 5 to 8), one year from the entry into force of the Council
  implementing decision, extended every year for the duration of temporary protection (Art. 26,
  para. 9); automatic erasure on expiry (para. 10).
* Art. 30(1): advance erasure on acquiring the citizenship of a Member State, for the periods of
  Art. 29(1), (3), (5), (6), (7), (8) and (9) only (not para. 4).
* Art. 31: marking on the grant of international protection (para. 1) and on a residence
  document for persons of Arts. 22, 23 and 24 (para. 4); marked data available for law
  enforcement until erasure (paras. 2 and 5); unmarking on withdrawal of status (para. 3).
* Art. 32: verification of requests, urgent procedure with ex post verification, erasure where
  access was not justified. Art. 33(1)(a) to (d): conditions for designated authorities;
  Art. 33(2): a CIR reply dispenses with the prior checks. Art. 34(1)(a) to (d) and (4):
  conditions for Europol, authorisation of the Member State of origin.
* Art. 38(2): comparison within 24 hours, or one hour for particularly urgent requests;
  Art. 38(6): an incorrect result is erased and reported within three working days.
* Art. 50(1) and (3): transfers to third countries for return.
* Art. 62: Regulation (EU) No 603/2013 is repealed with effect from 12 June 2026.
* Art. 63: entry into force on the 20th day after publication (11 June 2024); application from
  12 June 2026, Art. 26 from 12 June 2029 (para. 2); not applicable to persons enjoying
  temporary protection under Implementing Decision (EU) 2022/382 (para. 3); Interface Control
  Document by 12 December 2024 (para. 4); facial recognition comparisons from its introduction
  (para. 5); notification of technical arrangements by 12 June 2026 (para. 6).

Not modelled: system architecture and operational management (Arts. 3 and 4), designation of
authorities (Arts. 5 to 7, 61), ETIAS and VIS (Arts. 8 to 11), statistics (Art. 12), the data
lists of Arts. 17, 19 and 21 and the status updates of Arts. 16 and 25 beyond their time
limits, data protection, security, logging and supervision (Arts. 36, 37, 39 to 49, 51 and 52),
amendments to other acts (Arts. 53 and 54), costs, committee, reports and penalties (Arts. 55 to
59), territorial scope (Art. 60).

## Assumptions

* Hours: none of the hour limits says how to count, so Regulation (EEC, Euratom) No 1182/71
  is applied: the hour of the event does not count (Art. 3(1)) and the period ends with the
  expiry of its last hour (`EuLaw.GDPR.Breach.hourPeriodEnd`). Times are minutes counted with
  `EuLaw.GDPR.Breach.minuteOf`. The 10-day limit of Art. 26(2) is a period in days under
  Art. 3 of 1182/71, with the working-day rules (`periodEnd`), plus any 48-hour extension.
* Extensions: the technical-problems extension and the sudden-influx extension of Art. 24 both
  extend "the 72-hour time limit" by "a maximum of a further 48 hours"; they are read as not
  cumulative (at most 120 hours). The extensions are not available where the text gives none
  (Arts. 18 and 20).
* Art. 22(1): biometric data are taken unless the person is turned back and kept in custody,
  confinement or detention for the whole period between apprehension and removal; Art. 22(2)
  then requires transmission only for persons who are not turned back.
* Art. 22(4): "custody for a period exceeding 72 hours" is a release more than 72 hours after
  apprehension; the time limit is then the release itself.
* Storage periods run as periods in years under Art. 3(2)(c) of 1182/71 (the data are stored
  until the end of the same calendar date, or of the last day of the month if it does not
  exist); they are not extended to a working day, as automatic erasure is not an act to be
  done by a person.
* Art. 29(9): the yearly retention runs from the entry into force of the Council implementing
  decision and is extended year by year while temporary protection lasts; the data are erased at
  the end of the yearly period in which temporary protection ends.
* Art. 30(1): advance erasure is due on the day the citizenship of the Member State of origin is
  acquired ("without delay"), or on the day the Member State of origin learns of the
  citizenship of another Member State; the data are no longer stored from that day.
* Art. 14(3): "a child under the age of 14" is the child's age when the data are used.
* Arts. 22(2) and 24(2) count the 72 hours from "the date of" apprehension or disembarkation;
  the model counts from the moment (minute) of the event, like Arts. 15, 18, 20 and 23.
* Art. 63(3) (persons enjoying temporary protection under Implementing Decision 2022/382) is
  applied to every category, not only to Art. 26, since it says "This Regulation shall not
  apply".
* Art. 31: marking records a status (`markable`, `stillMarked`); under Art. 32(2) law
  enforcement comparisons cover all stored data, so availability does not depend on marking.
* Art. 34(2): the CIR reply lets Europol consult Eurodac only "under the conditions provided
  for in this Article", so, unlike Art. 33(2) for designated authorities, it dispenses with
  none of the conditions of Art. 34(1).
* Qualitative conditions (necessity, specific case, reasonable grounds, vulnerability,
  proportionality) are Boolean inputs.
-/

namespace EuLaw.Migration.Eurodac

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 62 and 63) -/

/-- Art. 63(1): publication in the Official Journal, OJ L, 22.5.2024. -/
def published : Date := ⟨2024, 5, 22⟩

/-- Art. 63(1): entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 63(1): the Regulation entered into force on 11 June 2024. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2024, 6, 11⟩ := by decide

/-- Art. 63(2), first subparagraph: application from 12 June 2026. -/
def applicationDate : Date := ⟨2026, 6, 12⟩

/-- Art. 63(2), second subparagraph: Art. 26 (temporary protection) applies from 12 June 2029. -/
def art26Date : Date := ⟨2029, 6, 12⟩

/-- Art. 62: Regulation (EU) No 603/2013 is repealed with effect from 12 June 2026. -/
def repealDate : Date := ⟨2026, 6, 12⟩

/-- Art. 63(4): the Interface Control Document is agreed no later than 12 December 2024. -/
def icdDeadline : Date := ⟨2024, 12, 12⟩

/-- Art. 63(6): Member States notify their technical arrangements no later than 12 June 2026. -/
def technicalNotificationDeadline : Date := ⟨2026, 6, 12⟩

/-- Art. 62: Regulation (EU) No 603/2013 still applies on day `d`. -/
def reg603Applies (d : Date) : Bool := decide (d < repealDate)

/-- Art. 63(5): comparisons of facial images with facial recognition software apply from the
    date (an input, `none` if not yet) on which the technology is introduced into Eurodac. -/
def facialRecognitionApplies (frtStart : Option Date) (d : Date) : Bool :=
  match frtStart with
  | none => false
  | some s => decide (s ≤ d)

/-- Arts. 62 and 63(2): the old and the new regime never overlap. -/
theorem no_overlap (d : Date) : reg603Applies d = true → decide (applicationDate ≤ d) = false := by
  intro h
  simp only [reg603Applies, decide_eq_true_eq] at h
  have h1 : d.toDays < repealDate.toDays := h
  have h2 : ¬ applicationDate ≤ d := by
    intro h3
    have h4 : applicationDate.toDays ≤ d.toDays := h3
    have : repealDate = applicationDate := rfl
    rw [this] at h1; omega
  simp [h2]

/-! ## Categories of persons (Arts. 13, 15, 18, 20, 22, 23, 24 and 26) -/

/-- Art. 13(1): the categories of persons whose biometric data are taken. -/
inductive Category where
  /-- Art. 15(1): applicant for international protection. -/
  | applicant
  /-- Art. 18(1): person registered for an admission procedure (Regulation 2024/1350). -/
  | admissionRegistered
  /-- Art. 18(2)(a): admitted person granted international protection or humanitarian status. -/
  | admissionGranted
  /-- Art. 18(2)(b): person refused admission on a ground of Art. 6(1)(f) of 2024/1350. -/
  | admissionRefused
  /-- Art. 18(2)(c): admission procedure discontinued for lack or withdrawal of consent. -/
  | admissionDiscontinued
  /-- Art. 20(1): person admitted under a national resettlement scheme. -/
  | nationalResettlement
  /-- Art. 22(1): person apprehended in connection with an irregular border crossing. -/
  | irregularCrossing
  /-- Art. 23(1): person illegally staying in a Member State. -/
  | illegalStay
  /-- Art. 24(1): person disembarked following a search and rescue operation. -/
  | disembarked
  /-- Art. 26(1): beneficiary of temporary protection (Directive 2001/55/EC). -/
  | temporaryProtection
  deriving DecidableEq, Repr

/-- Art. 13(1): the article under which data of each category are taken. -/
def Category.article : Category → Nat
  | .applicant => 15
  | .admissionRegistered | .admissionGranted | .admissionRefused | .admissionDiscontinued => 18
  | .nationalResettlement => 20
  | .irregularCrossing => 22
  | .illegalStay => 23
  | .disembarked => 24
  | .temporaryProtection => 26

/-- Art. 13(1): all ten categories. -/
def allCategories : List Category :=
  [.applicant, .admissionRegistered, .admissionGranted, .admissionRefused,
   .admissionDiscontinued, .nationalResettlement, .irregularCrossing, .illegalStay,
   .disembarked, .temporaryProtection]

/-- Art. 63(2): the provision for category `c` applies on day `d` (Art. 26 from 2029). -/
def provisionApplies (c : Category) (d : Date) : Bool :=
  match c with
  | .temporaryProtection => decide (art26Date ≤ d)
  | _ => decide (applicationDate ≤ d)

/-- Arts. 13 to 26: a person met by the authorities. -/
structure Person where
  /-- Art. 13(1): the category. -/
  category : Category
  /-- Art. 14(1): the age (assessed). -/
  age : Nat
  /-- Art. 14(1): uncertainty whether the child is under six, with no supporting proof. -/
  ageUncertain : Bool := false
  /-- Art. 63(3): enjoys temporary protection under Implementing Decision (EU) 2022/382. -/
  ukraineTP : Bool := false
  /-- Art. 22(1) and (2): turned back. -/
  turnedBack : Bool := false
  /-- Art. 22(1): kept in custody, confinement or detention for the whole period between
      apprehension and removal on the basis of the decision to turn back. -/
  detainedUntilRemoval : Bool := false
  /-- Art. 18(1): a negative conclusion on admission reached without comparing biometric data. -/
  negativeWithoutComparison : Bool := false
  deriving Repr

/-- Art. 14(1): minimum age for taking biometric data. -/
def minAge : Nat := 6

/-- Art. 14(1): the person counts as at least six years old (a child of uncertain age without
    proof is considered under six). -/
def atLeastSix (p : Person) : Bool := !p.ageUncertain && decide (minAge ≤ p.age)

/-- Art. 13(1) with Arts. 15(1), 18(1) and (2), 20(1), 22(1), 23(1), 24(1), 26(1) and 63(2) and
    (3): biometric data of `p` must be taken on day `d`. -/
def mustTakeBiometrics (p : Person) (d : Date) : Bool :=
  atLeastSix p && provisionApplies p.category d && !p.ukraineTP &&
    (match p.category with
     | .irregularCrossing => !(p.turnedBack && p.detainedUntilRemoval)
     | .admissionRegistered => !p.negativeWithoutComparison
     | _ => true)

/-- Art. 22(2): the data are also transmitted (only persons not turned back, for Art. 22). -/
def mustTransmit (p : Person) (d : Date) : Bool :=
  mustTakeBiometrics p d &&
    (match p.category with
     | .irregularCrossing => !p.turnedBack
     | _ => true)

/-- Art. 14(1): no biometric data below the minimum age (or of uncertain age). -/
theorem not_atLeastSix (p : Person) (d : Date) (h : atLeastSix p = false) :
    mustTakeBiometrics p d = false := by
  simp [mustTakeBiometrics, h]

/-- Art. 14(1): a child under six is never fingerprinted. -/
theorem under_six (p : Person) (d : Date) (h : p.age < 6) : mustTakeBiometrics p d = false := by
  apply not_atLeastSix
  have : ¬ minAge ≤ p.age := by simp only [minAge]; omega
  simp [atLeastSix, this]

/-- Art. 14(1): a child of uncertain age without proof is considered under six. -/
theorem uncertain_age (p : Person) (d : Date) (h : p.ageUncertain = true) :
    mustTakeBiometrics p d = false := by
  apply not_atLeastSix
  simp [atLeastSix, h]

/-- Art. 63(3): persons enjoying temporary protection under Implementing Decision 2022/382 are
    outside the Regulation. -/
theorem ukraine_excluded (p : Person) (d : Date) (h : p.ukraineTP = true) :
    mustTakeBiometrics p d = false := by
  simp [mustTakeBiometrics, h]

/-- Art. 63(2): nothing is taken under the Regulation before 12 June 2026. -/
theorem before_application (p : Person) (d : Date) (hd : d < applicationDate) :
    mustTakeBiometrics p d = false := by
  have h1 : d.toDays < applicationDate.toDays := hd
  have ha : ¬ applicationDate ≤ d := by
    intro h; have h2 : applicationDate.toDays ≤ d.toDays := h; omega
  have hb : ¬ art26Date ≤ d := by
    intro h; have h2 : art26Date.toDays ≤ d.toDays := h
    have : applicationDate.toDays ≤ art26Date.toDays := by decide
    omega
  cases hc : p.category <;> simp [mustTakeBiometrics, provisionApplies, hc, ha, hb]

/-- Art. 63(2): no data of beneficiaries of temporary protection before 12 June 2029. -/
theorem art26_not_before_2029 (p : Person) (d : Date) (hc : p.category = .temporaryProtection)
    (hd : d < art26Date) : mustTakeBiometrics p d = false := by
  have h1 : d.toDays < art26Date.toDays := hd
  have hb : ¬ art26Date ≤ d := by
    intro h; have h2 : art26Date.toDays ≤ d.toDays := h; omega
  simp [mustTakeBiometrics, provisionApplies, hc, hb]

/-- Art. 22(2): transmission implies the duty to take the data. -/
theorem mustTransmit_imp (p : Person) (d : Date) (h : mustTransmit p d = true) :
    mustTakeBiometrics p d = true := by
  revert h; unfold mustTransmit; cases mustTakeBiometrics p d <;> simp

/-- Art. 22(1) and (2): a person turned back but not detained throughout is fingerprinted but
    the data are not transmitted (counterexample to "taken implies transmitted"). -/
theorem turned_back_not_transmitted :
    mustTakeBiometrics ⟨.irregularCrossing, 30, false, false, true, false, false⟩ ⟨2026, 12, 11⟩
      = true ∧
    mustTransmit ⟨.irregularCrossing, 30, false, false, true, false, false⟩ ⟨2026, 12, 11⟩
      = false := by decide

/-! ## Coercion (Arts. 13(5) and 14(1)) -/

/-- Art. 13(5): administrative measures to ensure compliance are excluded for a vulnerable person
    whose fingertips or face make it impossible, unless the person brought it about
    intentionally. -/
def adminMeasuresAllowed (impossible vulnerable intentional : Bool) : Bool :=
  !(impossible && vulnerable && !intentional)

/-- Art. 14(1), fourth subparagraph: coercion of a minor only where Union or national law permits
    it, as a last resort and to a proportionate degree; never force. -/
def minorCoercionAllowed (lawPermits lastResort proportionate : Bool) : Bool :=
  lawPermits && lastResort && proportionate

/-! ## Time limits for transmission -/

/-- Arts. 15(2), 22(6), 23(5), 24(5), 24(6) and 26(4): circumstances allowing an extension. -/
structure Circumstances where
  /-- Serious technical problems (national continuity plans). -/
  technicalProblems : Bool := false
  /-- Art. 24(6): a sudden influx, notified, within the notified duration (at most one month). -/
  suddenInflux : Bool := false
  deriving Repr

/-- Arts. 15(2), 22(6), 23(5), 24(5) and 26(4): the technical-problems extension exists. -/
def technicalExtensionAllowed : Category → Bool
  | .applicant | .irregularCrossing | .illegalStay | .disembarked | .temporaryProtection => true
  | _ => false

/-- Art. 24(6): the sudden-influx extension exists only for disembarked persons. -/
def influxExtensionAllowed : Category → Bool
  | .disembarked => true
  | _ => false

/-- Art. 24(6): the notified duration of a sudden-influx derogation is at most one month. -/
def influxNotificationValid (notified endsOn : Date) : Bool :=
  decide (notified ≤ endsOn) && decide (endsOn ≤ notified.addMonths 1)

/-- Arts. 15(2), 22(6), 23(5), 24(5) and (6), 26(4): extension in hours (at most 48, not
    cumulative: see Assumptions). -/
def extensionHours (c : Category) (circ : Circumstances) : Nat :=
  if (technicalExtensionAllowed c && circ.technicalProblems) ||
     (influxExtensionAllowed c && circ.suddenInflux) then 48 else 0

/-- Arts. 15(1), 18(2), 20(1), 22(2), 23(2) and 24(2): the hour limit for transmission; Art. 18(1)
    has none (before the conclusion on admission) and Art. 26(2) is in days. -/
def baseHours : Category → Option Nat
  | .admissionRegistered => none
  | .temporaryProtection => none
  | _ => some 72

/-- Art. 26(2): the 10-day limit for beneficiaries of temporary protection. -/
def tpDays : Nat := 10

/-- Helper for Arts. 15 to 26: first minute after a period of `hours` hours from minute `t`
    (Reg 1182/71 Art. 3(1) and (2)(a)). -/
def hourDeadline (hours t : Nat) : Nat := EuLaw.GDPR.Breach.hourPeriodEnd hours t

/-- Arts. 15(1) and (2), 18(2), 20(1), 22(2) and (6), 23(2) and (5), 24(2), (5) and (6), 26(2)
    and (4): the first minute after the time limit for transmitting the data, from the event at
    minute `event` (registration, decision, grant, apprehension, finding, disembarkation).
    `none` for Art. 18(1). Holidays `hol` matter only for the 10 days of Art. 26(2). -/
def transmissionDeadline (hol : List Date) (c : Category) (circ : Circumstances)
    (event : Nat) : Option Nat :=
  match c with
  | .admissionRegistered => none
  | .temporaryProtection =>
      some ((periodEnd hol (Date.ofDays (event / 1440)) (.days tpDays) + 1) * 1440 +
        extensionHours c circ * 60)
  | _ => some (hourDeadline (72 + extensionHours c circ) event)

/-- Art. 22(4): for a person kept in custody for more than 72 hours after apprehension, the data
    are transmitted before release; otherwise Art. 22(2) and (6) apply. -/
def irregularCrossingDeadline (circ : Circumstances) (apprehension : Nat)
    (release : Option Nat) : Nat :=
  match release with
  | some r => if apprehension + 72 * 60 < r then r
              else hourDeadline (72 + extensionHours .irregularCrossing circ) apprehension
  | none => hourDeadline (72 + extensionHours .irregularCrossing circ) apprehension

/-- Arts. 15(1), 22(5), 23(4), 24(4) and 26(3): retransmission no later than 48 hours after a
    successful retake; Arts. 18(3) and 20(2): "as soon as possible", no hour limit (`none`). -/
def retakeDeadline (c : Category) (retaken : Nat) : Option Nat :=
  match c with
  | .applicant | .irregularCrossing | .illegalStay | .disembarked | .temporaryProtection =>
      some (hourDeadline 48 retaken)
  | _ => none

/-- Arts. 15(2), 20(3), 22(6), 23(5), 24(5) and 26(4): no later than 48 hours after the health
    grounds cease; Art. 18(3): "as soon as possible", no hour limit (`none`). -/
def healthDeadline (c : Category) (healthEnds : Nat) : Option Nat :=
  match c with
  | .admissionRegistered | .admissionGranted | .admissionRefused | .admissionDiscontinued => none
  | _ => some (hourDeadline 48 healthEnds)

/-- Art. 16(4), Art. 17(4), Art. 30(2) and Art. 31(1) and (4): Eurodac informs the other Member States of
    origin no later than 72 hours after the update, erasure or marking. -/
def eurodacInformDeadline (t : Nat) : Nat := hourDeadline 72 t

/-- Art. 38(2): each comparison request is handled within 24 hours, or one hour for a
    particularly urgent request required by national law. -/
def comparisonDeadline (urgent : Bool) (arrival : Nat) : Nat :=
  hourDeadline (if urgent then 1 else 24) arrival

/-- Art. 38(6): an incorrect result is erased and reported to eu-LISA no later than three working
    days after receipt (day number of the last day). -/
def wrongResultReportDay (hol : List Date) (receipt : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol receipt.toDays 3

/-- Helper for Arts. 15 to 26: an hour limit runs at least its full length. -/
theorem hourDeadline_gt (h t : Nat) : t + h * 60 < hourDeadline h t := by
  unfold hourDeadline EuLaw.GDPR.Breach.hourPeriodEnd; omega

/-- Helper for Arts. 15 to 26: an hour limit runs at most one hour more than its length. -/
theorem hourDeadline_le (h t : Nat) : hourDeadline h t ≤ t + (h + 1) * 60 := by
  unfold hourDeadline EuLaw.GDPR.Breach.hourPeriodEnd; omega

/-- Helper for Arts. 15 to 26: a longer hour limit ends later. -/
theorem hourDeadline_mono {a b : Nat} (hab : a ≤ b) (t : Nat) :
    hourDeadline a t ≤ hourDeadline b t := by
  unfold hourDeadline EuLaw.GDPR.Breach.hourPeriodEnd; omega

/-- Helper for Arts. 15 to 26: a later event gives a later deadline. -/
theorem hourDeadline_mono_event (h : Nat) {s t : Nat} (hst : s ≤ t) :
    hourDeadline h s ≤ hourDeadline h t := by
  unfold hourDeadline EuLaw.GDPR.Breach.hourPeriodEnd
  have : s / 60 ≤ t / 60 := Nat.div_le_div_right hst
  omega

/-- Arts. 15(2), 22(6), 23(5), 24(5) and (6), 26(4): never more than 48 extra hours. -/
theorem extensionHours_le (c : Category) (circ : Circumstances) : extensionHours c circ ≤ 48 := by
  unfold extensionHours; split <;> omega

/-- Arts. 18(2) and 20(1): no extension exists for admission and resettlement cases. -/
theorem no_extension_resettlement (circ : Circumstances) :
    extensionHours .nationalResettlement circ = 0 ∧ extensionHours .admissionGranted circ = 0 := by
  simp [extensionHours, technicalExtensionAllowed, influxExtensionAllowed]

/-- Art. 24(6): a sudden influx extends only the Art. 24 limit (not, e.g., Art. 15). -/
theorem influx_only_disembarked :
    extensionHours .disembarked { suddenInflux := true } = 48 ∧
    extensionHours .applicant { suddenInflux := true } = 0 := by decide

/-- Arts. 15(1), 18(2), 20(1), 22(2), 23(2) and 24(2): the time limit is never shorter than
    72 hours and never longer than 121 hours (72, plus 48 at most, plus the hour of the event). -/
theorem transmissionDeadline_bounds (hol : List Date) (c : Category) (circ : Circumstances)
    (t n : Nat) (hc : c ≠ .temporaryProtection) (h : transmissionDeadline hol c circ t = some n) :
    t + 72 * 60 < n ∧ n ≤ t + 121 * 60 := by
  have he := extensionHours_le c circ
  cases c <;> simp [transmissionDeadline] at h hc <;> subst h <;>
    exact ⟨Nat.lt_of_le_of_lt (by omega) (hourDeadline_gt _ t),
      Nat.le_trans (hourDeadline_le _ t) (by omega)⟩

/-- Arts. 15(2), 22(6), 23(5), 24(5) and (6), 26(4): an extension never shortens the time limit. -/
theorem extension_mono (hol : List Date) (c : Category) (circ : Circumstances) (t n m : Nat)
    (h1 : transmissionDeadline hol c {} t = some n)
    (h2 : transmissionDeadline hol c circ t = some m) : n ≤ m := by
  have h0 : extensionHours c {} = 0 := by cases c <;> rfl
  cases c <;> simp only [transmissionDeadline, Option.some.injEq, reduceCtorEq] at h1 h2 <;>
    subst h1 <;> subst h2 <;> rw [h0]
  all_goals first
    | exact hourDeadline_mono (by omega) t
    | omega

/-- Art. 22(4): the custody rule never ends before 72 hours after apprehension. -/
theorem irregularCrossingDeadline_gt (circ : Circumstances) (a : Nat) (r : Option Nat) :
    a + 72 * 60 < irregularCrossingDeadline circ a r := by
  have hg := hourDeadline_gt (72 + extensionHours .irregularCrossing circ) a
  unfold irregularCrossingDeadline
  split
  · split
    · assumption
    · omega
  · omega

/-! ## Comparisons and hits (Arts. 27, 28 and 38) -/

/-- Art. 27(1): data transmitted under Arts. 18 and 20 (and the Art. 16(2)(a) and (c) updates,
    `statusUpdate`) are not compared on transmission; Art. 18(1) data follow Art. 27(2). -/
def comparedOnTransmission (c : Category) (statusUpdate : Bool) : Bool :=
  match c with
  | .admissionGranted | .admissionRefused | .admissionDiscontinued | .nationalResettlement => false
  | .applicant => !statusUpdate
  | _ => true

/-- Arts. 27(1) and (2), 28(2) and (3): data of category `incoming` are compared with stored data
    of category `stored` (`storedMarked`: marked under Art. 31). -/
def compares (incoming stored : Category) (storedMarked statusUpdate : Bool) : Bool :=
  match incoming with
  | .admissionRegistered =>
      match stored with
      | .applicant => storedMarked
      | .admissionGranted | .admissionRefused | .admissionDiscontinued
      | .nationalResettlement => true
      | _ => false
  | _ => comparedOnTransmission incoming statusUpdate && stored != .admissionRegistered

/-- Art. 28(1) and Art. 63(5): a facial image comparison is carried out when the fingerprints
    cannot be used or are unavailable, once facial recognition has been introduced. -/
def facialComparison (fingerprintsUsable : Bool) (frtStart : Option Date) (d : Date) : Bool :=
  !fingerprintsUsable && facialRecognitionApplies frtStart d

/-- Art. 27(5): a hit received from Eurodac. -/
structure Hit where
  /-- The category of the stored dataset. -/
  stored : Category
  /-- Art. 27(5): the hit can assist with Art. 1(1)(a) (responsibility for an application). -/
  assistsAsylum : Bool
  deriving Repr, DecidableEq

/-- Art. 27(5): hits useful for Art. 1(1)(a) take precedence over any other hit. -/
def prioritise (hits : List Hit) : List Hit :=
  hits.filter (·.assistsAsylum) ++ hits.filter (fun h => !h.assistsAsylum)

/-- Art. 27(4): datasets are transmitted to the Member State of origin only on a hit. -/
def datasetsTransmitted (hit : Bool) : Bool := hit

/-- Art. 27(1): admission and resettlement data are never compared on transmission. -/
theorem resettlement_not_compared (s : Category) (m u : Bool) :
    compares .nationalResettlement s m u = false ∧ compares .admissionGranted s m u = false := by
  simp [compares, comparedOnTransmission]

/-- Art. 27(2): Art. 18(1) data meet an applicant's data only if they are marked. -/
theorem registered_unmarked_applicant (u : Bool) :
    compares .admissionRegistered .applicant false u = false := rfl

/-- Art. 27(5): prioritising keeps every hit. -/
theorem prioritise_length (hits : List Hit) : (prioritise hits).length = hits.length := by
  unfold prioritise
  induction hits with
  | nil => rfl
  | cons h t ih =>
    cases hh : h.assistsAsylum <;> simp [List.filter, hh] at ih ⊢ <;> omega

/-! ## Storage and erasure (Arts. 29 and 30) -/

/-- Art. 29(1) to (9): storage period in years (`none`: Art. 18(1) data are not recorded,
    Art. 29(2)); Art. 29(9): one year for temporary protection, extended yearly. -/
def retentionYears : Category → Option Nat
  | .applicant => some 10
  | .admissionRegistered => none
  | .admissionGranted => some 5
  | .admissionRefused => some 3
  | .admissionDiscontinued => some 3
  | .nationalResettlement => some 5
  | .irregularCrossing => some 5
  | .illegalStay => some 5
  | .disembarked => some 5
  | .temporaryProtection => some 1

/-- Art. 29(2): Art. 18(1) data are not recorded in Eurodac. -/
def isRecorded (c : Category) : Bool := c != .admissionRegistered

/-- Art. 30(1): advance erasure on citizenship applies to the periods of Art. 29(1), (3), (5),
    (6), (7), (8) and (9), not to Art. 29(4) (refused or discontinued admission). -/
def advanceErasureApplies : Category → Bool
  | .admissionRegistered | .admissionRefused | .admissionDiscontinued => false
  | _ => true

/-- Art. 29(9): number of yearly periods counted from `start` (entry into force of the Council
    implementing decision) until the one in which temporary protection ends (`tpEnd`), searched
    over at most `fuel` years. -/
def tpYearsAux (start tpEnd : Date) : Nat → Nat → Nat
  | 0, k => k
  | fuel + 1, k =>
    if tpEnd.toDays ≤ Period.lastDay start (.years k) then k
    else tpYearsAux start tpEnd fuel (k + 1)

/-- Art. 29(9): the yearly retention periods needed to cover the temporary protection. -/
def tpStorageYears (start tpEnd : Date) : Nat := tpYearsAux start tpEnd 100 1

/-- Helper for Art. 29(9): the search never goes below its starting point. -/
theorem le_tpYearsAux (s e : Date) : ∀ f k, k ≤ tpYearsAux s e f k
  | 0, k => Nat.le_refl k
  | f + 1, k => by
    unfold tpYearsAux
    split
    · exact Nat.le_refl k
    · exact Nat.le_trans (Nat.le_succ k) (le_tpYearsAux s e f (k + 1))

/-- Art. 29(9): at least one year. -/
theorem one_le_tpStorageYears (s e : Date) : 1 ≤ tpStorageYears s e := le_tpYearsAux s e 100 1

/-- Art. 30(1): acquisition of the citizenship of a Member State. -/
structure Naturalisation where
  /-- Date the citizenship was acquired. -/
  acquired : Date
  /-- Citizenship of the Member State of origin (first subparagraph) or of another one. -/
  ofOriginState : Bool
  /-- Date the Member State of origin became aware of it (second subparagraph). -/
  knownOn : Date
  deriving Repr

/-- Art. 30(1): day number on which the advance erasure is due. -/
def Naturalisation.erasureDay (n : Naturalisation) : Nat :=
  if n.ofOriginState then n.acquired.toDays else max n.acquired.toDays n.knownOn.toDays

/-- Arts. 29 and 30: a dataset recorded in Eurodac. -/
structure Record where
  /-- The category of the person. -/
  category : Category
  /-- Art. 29: the date on which the biometric data were transmitted. -/
  transmitted : Date
  /-- Art. 29(9): entry into force of the relevant Council implementing decision. -/
  tpDecisionInForce : Date := transmitted
  /-- Art. 29(9): end of temporary protection. -/
  tpEnd : Date := transmitted
  /-- Art. 30(1): naturalisation, if any. -/
  naturalisation : Option Naturalisation := none
  deriving Repr

/-- Art. 29(1) to (10): day number of the last day of storage (`none`: not recorded). -/
def Record.lastDay (r : Record) : Option Nat :=
  match r.category with
  | .admissionRegistered => none
  | .temporaryProtection =>
      some (Period.lastDay r.tpDecisionInForce
        (.years (tpStorageYears r.tpDecisionInForce r.tpEnd)))
  | c => (retentionYears c).map (fun n => Period.lastDay r.transmitted (.years n))

/-- Art. 30(1): the data have been erased in advance by day `d`. -/
def Record.erasedEarlyBy (r : Record) (d : Date) : Bool :=
  match r.naturalisation with
  | none => false
  | some n => advanceErasureApplies r.category && decide (n.erasureDay ≤ d.toDays)

/-- Arts. 29(10) and 30(1): the dataset is stored in Eurodac on day `d`. -/
def Record.storedOn (r : Record) (d : Date) : Bool :=
  match r.lastDay with
  | none => false
  | some n => decide (r.transmitted ≤ d) && decide (d.toDays ≤ n) && !r.erasedEarlyBy d

/-- Art. 29: no storage period exceeds ten years; applicants have the longest. -/
theorem retention_le_ten (c : Category) (n : Nat) (h : retentionYears c = some n) : n ≤ 10 := by
  cases c <;> simp [retentionYears] at h <;> omega

/-- Art. 29(3) and (4): refused or discontinued admission is kept shorter than a grant. -/
theorem refused_shorter :
    retentionYears .admissionRefused = some 3 ∧ retentionYears .admissionGranted = some 5 :=
  ⟨rfl, rfl⟩

/-- Art. 29(2): data of persons only registered for admission are never stored. -/
theorem registered_never_stored (r : Record) (h : r.category = .admissionRegistered) (d : Date) :
    r.storedOn d = false := by
  simp [Record.storedOn, Record.lastDay, h]

/-- Art. 29(10): data are not stored after the last day of the period. -/
theorem not_stored_after (r : Record) (n : Nat) (h : r.lastDay = some n) (d : Date)
    (hd : n < d.toDays) : r.storedOn d = false := by
  unfold Record.storedOn
  rw [h]
  have : decide (d.toDays ≤ n) = false := by simp; omega
  simp [this]

/-- Art. 30(1) does not reach Art. 29(4): naturalisation never erases refused-admission data
    early (counterexample to "citizenship always ends storage"). -/
theorem refused_no_advance_erasure (r : Record) (h : r.category = .admissionRefused) (d : Date) :
    r.erasedEarlyBy d = false := by
  unfold Record.erasedEarlyBy
  split <;> simp [h, advanceErasureApplies]

/-- Art. 30(1): once due, advance erasure for an applicant removes the data. -/
theorem naturalised_not_stored (r : Record) (n : Naturalisation) (h : r.category = .applicant)
    (hn : r.naturalisation = some n) (d : Date) (hd : n.erasureDay ≤ d.toDays) :
    r.storedOn d = false := by
  have he : r.erasedEarlyBy d = true := by
    simp [Record.erasedEarlyBy, hn, h, advanceErasureApplies, hd]
  unfold Record.storedOn
  split <;> simp [he]

/-! ## Marking (Art. 31) -/

/-- Art. 31(1) and (4): the grounds for marking data. -/
inductive MarkGround where
  /-- Art. 31(1): international protection granted to an applicant. -/
  | protectionGranted
  /-- Art. 31(4): residence document issued to a person of Art. 22, 23 or 24. -/
  | residenceDocument
  deriving DecidableEq, Repr

/-- Art. 31(1) and (4): data of category `c` are marked on ground `g`. -/
def markable : MarkGround → Category → Bool
  | .protectionGranted, .applicant => true
  | .residenceDocument, .irregularCrossing => true
  | .residenceDocument, .illegalStay => true
  | .residenceDocument, .disembarked => true
  | _, _ => false

/-- Art. 31(3): data marked for protection are unmarked when the status is withdrawn under
    Art. 14 or 19 of Regulation (EU) 2024/1347; the Regulation provides no unmarking for a
    residence document mark. -/
def stillMarked (g : MarkGround) (statusWithdrawn : Bool) : Bool :=
  match g with
  | .protectionGranted => !statusWithdrawn
  | .residenceDocument => true

/-- Art. 32(2): law enforcement comparisons cover the data transmitted under Arts. 15, 18(2), 20,
    22, 23, 24 and 26 for as long as they are stored; Art. 31(2) and (5): marked data remain
    available until their automatic erasure. Marking therefore does not restrict availability. -/
def availableForLawEnforcement (r : Record) (d : Date) : Bool := r.storedOn d

/-- Art. 31(2) and (5) with Art. 32(2): marked or not, stored data are available for law
    enforcement comparison until erased. -/
theorem marked_available (r : Record) (d : Date) (h : r.storedOn d = true) :
    availableForLawEnforcement r d = true := h

/-- Art. 29(10) with Art. 32(2): erased data are no longer available. -/
theorem not_available_after (r : Record) (n : Nat) (h : r.lastDay = some n) (d : Date)
    (hd : n < d.toDays) : availableForLawEnforcement r d = false :=
  not_stored_after r n h d hd

/-! ## Law enforcement access (Arts. 2, 14(3), 32, 33 and 34) -/

/-- Art. 2: 'serious criminal offence': an offence of Art. 2(2) of Framework Decision
    2002/584/JHA punishable by a maximum of at least three years (`maxMonths` of custody). -/
def seriousCriminalOffence (eawListed : Bool) (maxMonths : Nat) : Bool :=
  eawListed && decide (36 ≤ maxMonths)

/-- Art. 33(1): a reasoned electronic request by a Member State's designated authority. -/
structure DesignatedRequest where
  /-- Art. 33(1)(a)(i): prior check in national databases. -/
  nationalCheck : Bool
  /-- Art. 33(1)(a)(ii): prior check in the AFIS of all other Member States (Prüm), where
      comparisons are technically available (true also when they are not available). -/
  prumCheck : Bool
  /-- Art. 33(1)(a)(ii): reasonable grounds, stated in the request, that the Prüm comparison
      would not establish identity. -/
  prumGroundsStated : Bool := false
  /-- Art. 33(2): the CIR indicated that the person's data are in Eurodac. -/
  cirHit : Bool := false
  /-- Art. 33(1)(b): necessary for a terrorist or other serious criminal offence. -/
  necessary : Bool
  /-- Art. 33(1)(c): necessary in a specific case including specific persons. -/
  specificCase : Bool
  /-- Art. 33(1)(d): reasonable grounds that the comparison will substantially contribute. -/
  substantialContribution : Bool
  deriving Repr

/-- Art. 33(1)(a) and (2): the prior checks are done, or dispensed with by a CIR indication. -/
def DesignatedRequest.priorChecks (r : DesignatedRequest) : Bool :=
  r.cirHit || (r.nationalCheck && (r.prumCheck || r.prumGroundsStated))

/-- Art. 33(1): all conditions for a designated authority's request are met. -/
def DesignatedRequest.allowed (r : DesignatedRequest) : Bool :=
  r.priorChecks && r.necessary && r.specificCase && r.substantialContribution

/-- Art. 34(1): a reasoned electronic request by the Europol designated authority. -/
structure EuropolRequest where
  /-- Art. 34(1): within Europol's mandate and necessary for its tasks. -/
  withinMandate : Bool
  /-- Art. 34(1)(a): Europol's own systems did not establish identity. -/
  ownSystemsFailed : Bool
  /-- Art. 34(1)(b): necessary to support Member States' action against serious crime. -/
  necessary : Bool
  /-- Art. 34(1)(c): specific case including specific persons. -/
  specificCase : Bool
  /-- Art. 34(1)(d): substantial contribution. -/
  substantialContribution : Bool
  /-- Art. 34(2): the CIR indicated that the data are in Eurodac. -/
  cirHit : Bool := false
  deriving Repr

/-- Art. 34(1) and (2): all conditions for Europol's request are met (the CIR indication does not
    replace any of them). -/
def EuropolRequest.allowed (r : EuropolRequest) : Bool :=
  r.withinMandate && r.ownSystemsFailed && r.necessary && r.specificCase &&
    r.substantialContribution

/-- Art. 34(4): Europol may process information obtained only with the authorisation of the
    Member State of origin, via its Europol national unit. -/
def europolMayProcess (originAuthorised : Bool) : Bool := originAuthorised

/-- Art. 14(3): data of a child under 14 used against that child need grounds additional to
    Art. 33(1)(d) (the child is suspected of the offence). -/
def childDataUsable (ageAtUse : Nat) (againstChild additionalGrounds : Bool) : Bool :=
  !(decide (ageAtUse < 14) && againstChild) || additionalGrounds

/-- Art. 32: the outcome of the verifying authority's check. -/
inductive Verification where
  /-- Art. 32(2): conditions met, request forwarded to the National or Europol Access Point. -/
  | forwarded
  /-- Art. 32(1): conditions not met, request not forwarded. -/
  | refused
  /-- Art. 32(4): urgent case, forwarded at once; ex post verification found it justified. -/
  | urgentConfirmed
  /-- Art. 32(4) and (5): urgent case, ex post verification found access unjustified: all
      authorities that accessed the data erase them. -/
  | urgentErase
  deriving DecidableEq, Repr

/-- Art. 32(1), (2), (4) and (5): outcome of a request (`urgent`: exceptional urgency to prevent
    an imminent danger; `conditionsMet`: Art. 33 or 34 conditions, including the urgency). -/
def verify (urgent conditionsMet : Bool) : Verification :=
  if urgent then (if conditionsMet then .urgentConfirmed else .urgentErase)
  else if conditionsMet then .forwarded else .refused

/-- Art. 33(2): a CIR indication dispenses a designated authority from the prior checks. -/
theorem cir_dispenses_prior_checks (r : DesignatedRequest) (h : r.cirHit = true) :
    r.priorChecks = true := by
  simp [DesignatedRequest.priorChecks, h]

/-- Art. 34(2): a CIR indication changes nothing for Europol. -/
theorem europol_cir_irrelevant (r : EuropolRequest) (b : Bool) :
    ({ r with cirHit := b } : EuropolRequest).allowed = r.allowed := rfl

/-- Art. 33(1)(c): no access without a specific case. -/
theorem designated_specific_case (r : DesignatedRequest) (h : r.allowed = true) :
    r.specificCase = true := by
  revert h; unfold DesignatedRequest.allowed; cases r.specificCase <;> simp

/-- Art. 33(1)(b): no access without necessity, whatever the prior checks. -/
theorem designated_necessary (r : DesignatedRequest) (h : r.allowed = true) :
    r.necessary = true := by
  revert h; unfold DesignatedRequest.allowed; cases r.necessary <;> simp

/-- Art. 32(1): a non-urgent request is forwarded exactly when the conditions are met. -/
theorem verify_forwarded (c : Bool) : (verify false c = .forwarded) ↔ c = true := by
  cases c <;> decide

/-- Art. 2: an offence punishable by a maximum of two years is not 'serious'. -/
theorem two_years_not_serious : seriousCriminalOffence true 24 = false := rfl

/-- Art. 14(3): without additional grounds, data of a 12-year-old are not used against them. -/
theorem child_needs_more : childDataUsable 12 true false = false := rfl

/-! ## Transfers for return (Arts. 49 and 50) -/

/-- Art. 50(1): categories whose data may be transferred for return (Arts. 15(1), 18(2)(a),
    20(1), 22(2), 23(1), 24(1) and 26(1); not Art. 18(2)(b) and (c)). -/
def returnTransferCategory : Category → Bool
  | .admissionRegistered | .admissionRefused | .admissionDiscontinued => false
  | _ => true

/-- Art. 50(1) and (3): a transfer of data to a third country for return. -/
structure ReturnTransfer where
  /-- The category of the person. -/
  category : Category
  /-- Art. 50(1): data obtained following a hit. -/
  followingHit : Bool
  /-- Art. 50(1): agreement of the Member State of origin. -/
  originAgrees : Bool
  /-- Art. 50(3)(a): solely to identify, and issue a document to, an illegally staying
      third-country national for return. -/
  solelyForReturn : Bool
  /-- Art. 50(3)(b): the person was informed that the data may be shared. -/
  informed : Bool
  deriving Repr

/-- Art. 50(1) and (3): the transfer is allowed (otherwise Art. 49 prohibits it). -/
def ReturnTransfer.allowed (t : ReturnTransfer) : Bool :=
  returnTransferCategory t.category && t.followingHit && t.originAgrees && t.solelyForReturn &&
    t.informed

/-- Art. 50(1): data of persons refused admission are never transferred for return. -/
theorem refused_not_transferred (t : ReturnTransfer) (h : t.category = .admissionRefused) :
    t.allowed = false := by
  simp [ReturnTransfer.allowed, returnTransferCategory, h]

/-! ## Non-vacuity -/

/-- Arts. 15(1), 29(1) and 33(1), witness: an adult applicant in 2026 is fingerprinted, the data are stored on the day of
    transmission, and a complete designated-authority request is allowed. -/
theorem witness :
    mustTransmit ⟨.applicant, 25, false, false, false, false, false⟩ ⟨2026, 12, 11⟩ = true ∧
    ({ category := .applicant, transmitted := ⟨2026, 12, 11⟩ } : Record).storedOn
      ⟨2026, 12, 11⟩ = true ∧
    ({ nationalCheck := true, prumCheck := true, necessary := true, specificCase := true,
       substantialContribution := true } : DesignatedRequest).allowed = true := by decide

end EuLaw.Migration.Eurodac
