import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Migration.SchengenBorders
import EuLawLean.Migration.Interoperability

/-!
# Regulation (EU) 2024/1356: screening of third-country nationals at the external borders

Regulation (EU) 2024/1356 of the European Parliament and of the Council of 14 May 2024
introducing the screening of third-country nationals at the external borders and amending
Regulations (EC) No 767/2008, (EU) 2017/2226, (EU) 2018/1240 and (EU) 2019/817,
OJ L, 2024/1356, 22.5.2024, ELI <http://data.europa.eu/eli/reg/2024/1356/oj>, CELEX 32024R1356.

## Version used

Consolidated version 02024R1356-20240522 (CELLAR), which includes the corrigendum C1
(OJ L 90927, 25.11.2025): the third subparagraph of Art. 5(3), Art. 8(5)(d), the second sentence
of Art. 8(3) (the reduction to four days), Art. 14(3), Art. 18(2) and (4) and the Art. 20 point
on VIS are given as corrected. CELLAR records no amending act. Pending proposals were not checked
against their text; none is modelled. No CJEU judgment is linked to the act by CELLAR; none is
cited.

## Checked figures and rules

* Art. 1: the two screenings (at the external border, within the territory) and their elements.
* Art. 2(9): a minor is below 18 years.
* Art. 4(2): Directive 2008/115/EC applies only after the screening has ended, except for the
  Art. 7 screening, where it applies in parallel; Art. 8(7) is reserved.
* Art. 5(1)(a): third-country nationals not fulfilling the Art. 6 entry conditions of Regulation
  (EU) 2016/399 and apprehended in connection with an unauthorised crossing of the external
  border, except those for whom the Member State is not required to take biometric data under
  Art. 22(1) and (4) of Regulation (EU) 2024/1358 for reasons other than their age (a Boolean
  input: that Regulation was not read in this run). Art. 5(1)(b): disembarked after a search and
  rescue operation. Art. 5(2): applicants for international protection at border crossing points
  or in transit zones who do not fulfil the entry conditions. Art. 5(3): persons authorised to
  enter under Art. 6(5) of Regulation 2016/399 are not screened, except those authorised under
  Art. 6(5)(c) who apply for international protection; the screening ends when the entry
  conditions turn out to be fulfilled and may be discontinued on voluntary departure.
* Art. 6: persons under Art. 5(1) and (2) are not authorised to enter during the screening.
* Art. 7(1): screening within the territory of illegally staying third-country nationals who
  crossed the external border in an unauthorised manner and were not already screened in a
  Member State. Art. 7(2): after an immediate send-back under a bilateral arrangement, the
  receiving Member State screens. Art. 7(3): Art. 5(3), second and third subparagraphs, apply.
* Art. 8(3): Art. 5 screening completed within seven days of the apprehension in the external
  border area, the disembarkation or the presentation at the border crossing point; four days
  for Art. 5(1)(a) persons to whom Art. 22(1) and (4) of Regulation 2024/1358 applies and who
  remain physically at the external border for more than 72 hours. Art. 8(4): Art. 7 screening
  completed within three days of apprehension. No extension is provided for.
* Art. 8(5): the seven elements (a) to (g). Art. 8(6): limits to access of counselling
  organisations only where objectively necessary and not so as to render access impossible or
  severely restricted. Art. 8(7): the detention rules of Directive 2008/115/EC for persons who
  have not applied for international protection.
* Art. 9(2): duty to give name, date of birth, gender and nationality, and biometric data.
* Art. 10(2): the requirements of the independent monitoring mechanism (Boolean inputs).
* Art. 11(1) and (2): the information to be given.
* Art. 12(1) and (3): preliminary health check by qualified medical personnel, vulnerability
  check by specialised personnel.
* Art. 13(2) and (3): accompaniment of minors; Art. 13(4): independence of the person assisting
  an unaccompanied minor; Art. 13(5): no more than thirty unaccompanied minors at one time under
  normal circumstances; Art. 13(6): no representative does not prevent an application.
* Art. 14: identification or verification of identity (documents, information, biometric data;
  queries of the CIR, SIS and national databases; fallback to identity data under Art. 14(4);
  ESP or direct access under Art. 14(3)).
* Art. 15(2): the security check databases: SIS, EES, ETIAS with its watchlist, VIS, ECRIS-TCN,
  Europol data, Interpol databases; national databases optional; not where already done under
  Art. 8(3) of Regulation 2016/399. Art. 15(3) and (4): data retrieved from EES, ETIAS (except
  the watchlist) and VIS limited to decisions based on security grounds; full alert data on a
  SIS hit; ECRIS-TCN limited to terrorist and other serious offences.
* Art. 16(5): automated notification to Europol on a match; Art. 16(6): no Interpol query if it
  cannot be done without revealing information to the alert owner; Art. 16(7): ETIAS watchlist
  hits handled under Art. 35a of Regulation 2018/1240 as inserted by Art. 22.
* Art. 17: the screening form, mandatory points (1)(a) to (i), optional points (2)(a) to (d),
  confirmed or declared identity data, redaction of point (h) in the person's copy, and the
  possibility to indicate incorrect information.
* Art. 18(1) to (4): referral to the return authorities, the asylum registration authorities or
  the authorities of the relocation Member State; Art. 18(5): the screening ends at the latest
  at the Art. 8 deadline even if checks are incomplete; Art. 18(6): optional non-application in
  criminal or extradition procedures.
* Art. 19(2): examination procedure; no opinion means no adoption.
* Art. 22 (Art. 35a of Regulation 2018/1240): reasoned opinion within two days of the
  notification of an ETIAS watchlist hit; no Europol opinion means no security risk.
* Art. 24: report by 12 June 2028; evaluation by 12 June 2031 and every five years; Member State
  input by 12 December 2030 and every five years.
* Art. 25: entry into force on the twentieth day after publication (11 June 2024); application
  from 12 June 2026; the query rules of Arts. 14 to 16 apply to each EU information system, the
  CIR and the ESP only once in operation.

## Assumptions

* The seven-, four- and three-day periods are counted with Art. 3(1) of Regulation (EEC,
  Euratom) No 1182/71 (the day of the event is not counted) but without the Art. 3(4) roll-over
  to the next working day: they are maximum durations, and Art. 18(5) ends the screening at the
  deadline. The roll-over reading is given as `lastDayRollover`, and is never earlier.
* Art. 8(3), second sentence: the four days run from the day the screening starts "thereafter",
  which is an input (`event`); the text does not say when that day is.
* Exactly 72 hours at the border is not "more than 72 hours".
* Art. 18(3) (relocation) is taken to prevail over Art. 18(1) and (2); the text does not order
  them. The Art. 5(3) ending prevails over every referral. The Art. 6(5) authorisation
  ("without prejudice", Art. 18(1)) prevails only for Art. 5(1) persons who have not applied
  for international protection: Art. 18(2) has no such clause.
* Art. 18 has no rule for an Art. 5(2) person who has not (or no longer) applied for
  international protection; the model refers such a person to return procedures, as
  Art. 18(1) does for Art. 5(1) persons.
* Art. 35a(1) of Regulation 2018/1240 (inserted by Art. 22): "if no opinion is provided, it
  shall be considered that there is no security risk" is in point (b), so it is read as
  applying to Europol only; for an ETIAS National Unit the model gives no presumption.
* Start dates of operation of the EU information systems, the CIR and the ESP (Art. 25) are
  parameters; none is asserted.
* Arts. 20, 21 and 23 (amendments to the VIS, EES and interoperability Regulations) are not
  modelled.
-/

namespace EuLaw.Migration.Screening

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 24 and 25) -/

/-- Art. 25: publication in the Official Journal, OJ L, 2024/1356, 22.5.2024. -/
def published : Date := ⟨2024, 5, 22⟩

/-- Art. 25, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 25: the Regulation entered into force on 11 June 2024. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 6, 11⟩ := by decide

/-- Art. 25, second paragraph: application from 12 June 2026. -/
def applicationDate : Date := ⟨2026, 6, 12⟩

/-- Art. 25, second paragraph: whether the Regulation applies on day `d`. -/
def applies (d : Date) : Bool := decide (applicationDate ≤ d)

/-- Art. 25: application starts after entry into force. -/
theorem entryIntoForce_lt_application : entryIntoForce < applicationDate := by decide

/-- Art. 24, first paragraph: Commission report on implementation by 12 June 2028. -/
def implementationReport : Date := ⟨2028, 6, 12⟩

/-- Art. 24, second paragraph: the `k`-th evaluation (k = 0 is the first) by 12 June 2031 and
    every five years thereafter. -/
def evaluation (k : Nat) : Date := ⟨2031 + 5 * k, 6, 12⟩

/-- Art. 24, second paragraph: Member State input for the `k`-th evaluation, by 12 December 2030
    and every five years thereafter. -/
def memberStateInput (k : Nat) : Date := ⟨2030 + 5 * k, 12, 12⟩

/-- Helper for Art. 24: the dates of Art. 24 are valid calendar dates. -/
theorem evaluation_valid (k : Nat) : (evaluation k).Valid ∧ (memberStateInput k).Valid := by
  simp only [evaluation, memberStateInput, Date.Valid, daysInMonth]
  refine ⟨⟨by omega, by omega, by omega, by omega, ?_⟩, ⟨by omega, by omega, by omega, by omega, ?_⟩⟩
  · simp
  · simp

/-- Art. 24: the Member State input always precedes the evaluation it feeds. -/
theorem memberStateInput_lt_evaluation (k : Nat) : memberStateInput k < evaluation k := by
  have h := evaluation_valid k
  show (memberStateInput k).toDays < (evaluation k).toDays
  apply Date.toDays_lt_of_key_lt h.2 h.1
  simp only [Date.key, memberStateInput, evaluation]
  omega

/-- Art. 24: the first report precedes the first Member State input and the first evaluation. -/
theorem art24_order : implementationReport < memberStateInput 0 ∧
    memberStateInput 0 < evaluation 0 := by decide

/-! ## Art. 25, third paragraph: databases and their start of operation -/

/-- Arts. 14 to 16: the databases queried during the screening. EU information systems are
    those of `Interoperability.InfoSystem` (EES, VIS, ETIAS, Eurodac, SIS, ECRIS-TCN). -/
inductive Database where
  /-- An EU information system (Art. 15(2)). -/
  | system (s : Interoperability.InfoSystem)
  /-- Art. 14(2): the common identity repository. -/
  | cir
  /-- Art. 15(2): the ETIAS watchlist of Art. 34 of Regulation (EU) 2018/1240. -/
  | etiasWatchlist
  /-- Art. 15(2): Europol data processed for Art. 18(2)(a) of Regulation (EU) 2016/794. -/
  | europol
  /-- Art. 15(2): the Interpol databases. -/
  | interpol
  /-- Arts. 14(2) and 15(2): national databases. -/
  | national
  deriving DecidableEq, Repr

/-- Art. 25, third paragraph: the component whose start of operation gates queries of a
    database (`none` for databases outside the EU information systems and the CIR). -/
def Database.gate : Database → Option Database
  | .system s => some (.system s)
  | .cir => some .cir
  | .etiasWatchlist => some (.system .etias)
  | _ => none

/-- Art. 25, third paragraph: dates of entry into operation of the EU information systems and
    the CIR (`none`: not yet in operation). A parameter, not asserted. -/
abbrev Operation := Database → Option Date

/-- Art. 25, third paragraph: whether a database may be queried under Arts. 14 to 16 on day
    `d`. -/
def available (op : Operation) (db : Database) (d : Date) : Bool :=
  match db.gate with
  | none => true
  | some g => match op g with
    | some s => decide (s ≤ d)
    | none => false

/-- Art. 25, third paragraph: a system not yet in operation is never queried. -/
theorem not_available_of_none (op : Operation) (s : Interoperability.InfoSystem) (d : Date)
    (h : op (.system s) = none) : available op (.system s) d = false := by
  simp [available, Database.gate, h]

/-! ## Persons subject to the screening (Arts. 5 and 7) -/

/-- Arts. 5 and 7: the circumstances in which the third-country national is found. -/
inductive Situation where
  /-- Art. 5(1)(a): apprehended in connection with an unauthorised crossing of the external
      border by land, sea or air. -/
  | apprehendedCrossing
  /-- Art. 5(1)(b): disembarked following a search and rescue operation. -/
  | disembarked
  /-- Art. 5(2): presenting at an external border crossing point or in a transit zone. -/
  | atCrossingPoint
  /-- Art. 7(1): illegally staying within the territory. -/
  | inTerritory
  deriving DecidableEq, Repr

/-- Arts. 5 and 7: the ground of the screening. -/
inductive Ground where
  /-- Art. 5(1)(a). -/
  | crossing
  /-- Art. 5(1)(b). -/
  | searchAndRescue
  /-- Art. 5(2). -/
  | borderApplication
  /-- Art. 7(1). -/
  | territory
  deriving DecidableEq, Repr

/-- Art. 5 versus Art. 7: whether the ground is a screening at the external border. -/
def Ground.external : Ground → Bool
  | .crossing => true
  | .searchAndRescue => true
  | .borderApplication => true
  | .territory => false

/-- Arts. 5 and 7: the facts about a third-country national that decide the screening. -/
structure Person where
  /-- Arts. 5 and 7: where and how the person was found. -/
  situation : Situation
  /-- Art. 5(1) and (2): fulfils the entry conditions of Art. 6 of Regulation (EU) 2016/399. -/
  meetsEntryConditions : Bool := false
  /-- Arts. 5(2), 5(3) and 18: has made an application for international protection. -/
  appliedForProtection : Bool := false
  /-- Art. 5(1)(a): the Member State is not required to take biometric data under Art. 22(1)
      and (4) of Regulation (EU) 2024/1358 for reasons other than age. -/
  biometricsNotRequiredNotAge : Bool := false
  /-- Art. 5(3): authorisation to enter under Art. 6(5) of Regulation 2016/399, if any. -/
  authorisedEntry : Option SchengenBorders.Derogation := none
  /-- Art. 7(1): crossed an external border in an unauthorised manner. -/
  crossedUnauthorised : Bool := true
  /-- Art. 7(1): already subjected to the screening in a Member State. -/
  alreadyScreened : Bool := false
  deriving Repr

/-- Art. 5(3), first subparagraph: an authorisation to enter under Art. 6(5) of Regulation
    2016/399 excludes the screening, except an Art. 6(5)(c) authorisation followed by an
    application for international protection. -/
def excludedByAuthorisation (p : Person) : Bool :=
  match p.authorisedEntry with
  | none => false
  | some .humanitarian => !p.appliedForProtection
  | some _ => true

/-- Arts. 5 and 7: the ground on which the person is screened, if any. -/
def ground (p : Person) : Option Ground :=
  match p.situation with
  | .inTerritory => if p.crossedUnauthorised && !p.alreadyScreened then some .territory else none
  | s =>
    if p.meetsEntryConditions || excludedByAuthorisation p then none
    else match s with
      | .apprehendedCrossing => if p.biometricsNotRequiredNotAge then none else some .crossing
      | .disembarked => some .searchAndRescue
      | .atCrossingPoint => if p.appliedForProtection then some .borderApplication else none
      | .inTerritory => none

/-- Art. 5(1) and (2): the entry conditions are read from the border-check model of
    Regulation (EU) 2016/399 (Art. 6(1) there). -/
def entryConditionsMet (a : SchengenBorders.Applicant) : Bool := SchengenBorders.meetsConditions a

/-- Art. 5(3): the Art. 6(5) authorisation granted at the border check, from the border-check
    decision of Regulation (EU) 2016/399 (Art. 14 there). -/
def authorisationOf (a : SchengenBorders.Applicant) (d : Option SchengenBorders.Derogation) :
    Option SchengenBorders.Derogation :=
  match SchengenBorders.entryDecision a d with
  | .admittedByDerogation g => some g
  | _ => none

/-- Art. 5(1) and (2): a person at the external border who fulfils the entry conditions is not
    screened. -/
theorem not_screened_of_conditions (p : Person) (hs : p.situation ≠ .inTerritory)
    (h : p.meetsEntryConditions = true) : ground p = none := by
  unfold ground
  cases hp : p.situation <;> simp_all

/-- Art. 7(1): a person already screened in a Member State is not screened again within the
    territory. -/
theorem not_rescreened (p : Person) (h : p.alreadyScreened = true) (hs : p.situation = .inTerritory) :
    ground p = none := by
  simp [ground, hs, h]

/-- Art. 5(3): an Art. 6(5)(c) entrant who applies for international protection at a crossing
    point without fulfilling the entry conditions is screened under Art. 5(2). -/
theorem humanitarian_applicant_screened (p : Person) (hs : p.situation = .atCrossingPoint)
    (ha : p.authorisedEntry = some .humanitarian) (hp : p.appliedForProtection = true)
    (hc : p.meetsEntryConditions = false) : ground p = some .borderApplication := by
  simp [ground, hs, excludedByAuthorisation, ha, hp, hc]

/-- Art. 5(3): an Art. 6(5)(a) or (b) entrant is never screened under Art. 5. -/
theorem transit_entrant_not_screened (p : Person) (hs : p.situation ≠ .inTerritory)
    (ha : p.authorisedEntry = some .transit ∨ p.authorisedEntry = some .visaAtBorder) :
    ground p = none := by
  have hx : excludedByAuthorisation p = true := by
    rcases ha with ha | ha <;> simp [excludedByAuthorisation, ha]
  unfold ground
  cases hp : p.situation <;> simp_all

/-- Art. 5(1)(a): the Eurodac exception concerns only reasons other than age, so a person not
    covered by it is screened. Counterexample to "no biometric data, no screening". -/
theorem crossing_screened (p : Person) (hs : p.situation = .apprehendedCrossing)
    (hc : p.meetsEntryConditions = false) (ha : p.authorisedEntry = none)
    (hb : p.biometricsNotRequiredNotAge = false) : ground p = some .crossing := by
  simp [ground, hs, hc, excludedByAuthorisation, ha, hb]

/-- Arts. 5 and 7: the grounds are exclusive: the Art. 7 ground arises only within the
    territory, the Art. 5 grounds only at the external border. -/
theorem ground_external_iff (p : Person) (g : Ground) (h : ground p = some g) :
    g.external = true ↔ p.situation ≠ .inTerritory := by
  unfold ground at h
  cases hp : p.situation <;> rw [hp] at h <;> simp only at h <;>
    (repeat' split at h) <;> simp only [reduceCtorEq, Option.some.injEq] at h <;> subst h <;>
    simp_all [Ground.external]

/-- Art. 7(2): the Member State that carries out the Art. 7 screening. -/
inductive Screener where
  /-- Art. 7(1): the Member State of apprehension. -/
  | apprehending
  /-- Art. 7(2): the Member State to which the person was sent back. -/
  | receiving
  deriving DecidableEq, Repr

/-- Art. 7(2): after an immediate send-back to another Member State under a bilateral agreement,
    arrangement or cooperation framework, that Member State screens (if the sending Member State
    refrains). -/
def art7Screener (sentBackImmediately refrains : Bool) : Screener :=
  if sentBackImmediately && refrains then .receiving else .apprehending

/-! ## Relation with entry and return (Arts. 4(2), 6 and 8(7)) -/

/-- Art. 6: persons under Art. 5(1) and (2) are not authorised to enter during the screening
    (Art. 6 says nothing of Art. 7 persons, who are already within the territory). -/
def entryBarred (g : Ground) : Bool := g.external

/-- Art. 4(2): Directive 2008/115/EC applies in parallel with the screening only for the Art. 7
    screening; otherwise only after the screening has ended. -/
def returnDirectiveDuring (g : Ground) : Bool := g == .territory

/-- Art. 8(7): the detention rules of Directive 2008/115/EC apply during the screening to
    persons who have not applied for international protection. -/
def returnDetentionRules (appliedForProtection : Bool) : Bool := !appliedForProtection

/-- Arts. 4(2) and 6: at the external border, no entry and no parallel return procedure. -/
theorem external_no_entry_no_return (g : Ground) (h : g.external = true) :
    entryBarred g = true ∧ returnDirectiveDuring g = false := by
  cases g <;> simp_all [entryBarred, returnDirectiveDuring, Ground.external]

/-! ## Duration (Art. 8(3) and (4)) -/

/-- Art. 8(3), second sentence: the four-day period applies to Art. 5(1)(a) persons to whom
    Art. 22(1) and (4) of Regulation (EU) 2024/1358 applies and who remain physically at the
    external border for more than 72 hours. -/
def reduced (g : Ground) (eurodac22 : Bool) (hoursAtBorder : Nat) : Bool :=
  g == .crossing && eurodac22 && decide (hoursAtBorder > 72)

/-- Art. 8(3) and (4): the maximum duration of the screening in days: seven at the external
    border, four in the reduced case (Art. 5(1)(a) only), three within the territory. -/
def maxDays (g : Ground) (red : Bool) : Nat :=
  if g == .territory then 3 else if red && g == .crossing then 4 else 7

/-- Art. 8(3) and (4): the screening never exceeds seven days; there is no extension. -/
theorem maxDays_le_seven (g : Ground) (red : Bool) : maxDays g red ≤ 7 := by
  unfold maxDays; split <;> (try split) <;> omega

/-- Art. 8(4): the Art. 7 screening is shorter than any Art. 5 screening. -/
theorem territory_shortest (g : Ground) (red : Bool) : maxDays .territory red ≤ maxDays g red := by
  cases g <;> cases red <;> decide

/-- Art. 8(3): exactly 72 hours at the border does not reduce the period. -/
theorem seventy_two_not_reduced : reduced .crossing true 72 = false := by decide

/-- Art. 8(3): the reduction is reserved to Art. 5(1)(a). -/
theorem reduced_only_crossing (g : Ground) (e : Bool) (h : Nat) (hr : reduced g e h = true) :
    g = .crossing := by
  cases g <;> simp_all [reduced]

/-- Art. 8(3) and (4), with Art. 3(1) of Regulation 1182/71: the last day of the screening,
    counted from the day of `event` (apprehension, disembarkation, presentation at the crossing
    point, or, in the reduced case, the day the screening starts after the 72 hours). -/
def lastDay (g : Ground) (red : Bool) (event : Date) : Date := event.addDays (maxDays g red)

/-- Art. 8(3) and (4): `lastDay` is the Reg 1182/71 last day of a period of days. -/
theorem lastDay_toDays (g : Ground) (red : Bool) (event : Date) :
    (lastDay g red event).toDays = (Period.days (maxDays g red)).lastDay event := by
  simp [lastDay, Date.addDays, Period.lastDay, (Date.ofDays_spec _).2]

/-- Art. 8(3) and (4): a later event never gives an earlier deadline. -/
theorem lastDay_mono (g : Ground) (red : Bool) {a b : Date} (h : a ≤ b) :
    lastDay g red a ≤ lastDay g red b := Date.addDays_mono_left h _

/-- Art. 8(3): the reduced period ends no later than the full one for the same event. -/
theorem reduced_le_full (event : Date) : lastDay .crossing true event ≤ lastDay .crossing false event :=
  Date.addDays_mono event (by decide)

/-- Art. 8(3) and (4) read with Art. 3(4) of Regulation 1182/71 (the reading not retained, see
    Assumptions): the last day rolled over to a working day. -/
def lastDayRollover (hol : List Date) (g : Ground) (red : Bool) (event : Date) : Nat :=
  periodEnd hol event (.days (maxDays g red))

/-- Art. 8(3) and (4): the retained reading is never later than the roll-over reading. -/
theorem lastDay_le_rollover (hol : List Date) (g : Ground) (red : Bool) (event : Date) :
    (lastDay g red event).toDays ≤ lastDayRollover hol g red event := by
  rw [lastDay_toDays]; exact lastDay_le_periodEnd hol event _

/-! ## Elements and end of the screening (Arts. 8(5) and 18(5)) -/

/-- Art. 8(5): the elements of the screening. -/
inductive Element where
  /-- Art. 8(5)(a), Art. 12(1). -/
  | healthCheck
  /-- Art. 8(5)(b), Art. 12(3). -/
  | vulnerabilityCheck
  /-- Art. 8(5)(c), Art. 14. -/
  | identification
  /-- Art. 8(5)(d): registration of biometric data under Regulation (EU) 2024/1358. -/
  | biometrics
  /-- Art. 8(5)(e), Arts. 15 and 16. -/
  | securityCheck
  /-- Art. 8(5)(f), Art. 17. -/
  | form
  /-- Art. 8(5)(g), Art. 18. -/
  | referral
  deriving DecidableEq, Repr

/-- Art. 8(5): the seven elements, in the order of the text. -/
def elements : List Element :=
  [.healthCheck, .vulnerabilityCheck, .identification, .biometrics, .securityCheck, .form, .referral]

/-- Art. 8(5): seven elements. -/
theorem elements_length : elements.length = 7 := rfl

/-- Art. 8(5)(a) to (f): the checks that precede the referral. -/
def checks : List Element := elements.filter (· != .referral)

/-- Art. 18(1) and (5): the person must be referred once the checks are done or, at the
    latest, when the Art. 8 period has expired (the day after the last day). -/
def mustBeReferred (last today : Date) (done : List Element) : Bool :=
  checks.all (· ∈ done) || decide (last < today)

/-- Art. 18(5): the referral is due once the period has expired, whatever has been done. -/
theorem referred_after_deadline (last today : Date) (done : List Element) (h : last < today) :
    mustBeReferred last today done = true := by
  simp [mustBeReferred, h]

/-- Art. 18(5): counterexample: the screening may end with no check done. -/
theorem ends_without_checks : mustBeReferred ⟨2026, 7, 8⟩ ⟨2026, 7, 9⟩ [] = true := by decide

/-- Art. 18(5): the day the screening ends: the day the checks are completed if within the
    period, else the last day of the period. -/
def endDay (last : Date) (completed : Option Date) : Date :=
  match completed with
  | some c => if c ≤ last then c else last
  | none => last

/-- Art. 18(5): the screening never runs past the last day of the Art. 8 period. -/
theorem endDay_le (last : Date) (completed : Option Date) : endDay last completed ≤ last := by
  unfold endDay
  cases completed with
  | none => exact Nat.le_refl _
  | some c =>
    simp only
    split
    · assumption
    · exact Nat.le_refl _

/-! ## Arts. 8(6), 9, 10 and 11 -/

/-- Art. 8(6): a national limit to access of advice and counselling organisations is lawful
    only if objectively necessary for security, public order or administrative management and
    it does not severely restrict or render access impossible. -/
def accessLimitLawful (objectivelyNecessary severelyRestricts : Bool) : Bool :=
  objectivelyNecessary && !severelyRestricts

/-- Art. 9(2): the data the person must give. -/
structure Cooperation where
  /-- Art. 9(2)(a): name, date of birth, gender and nationality indicated. -/
  identityIndicated : Bool
  /-- Art. 9(2)(a): documents and information proving them, where available. -/
  documentsProvided : Bool
  /-- Art. 9(2)(a): whether such documents or information are available. -/
  documentsAvailable : Bool
  /-- Art. 9(2)(b): biometric data provided. -/
  biometricsProvided : Bool
  deriving Repr

/-- Art. 9(2), recorded under Art. 17(1)(i): compliance with the obligation to cooperate. -/
def Cooperation.complied (c : Cooperation) : Bool :=
  c.identityIndicated && (!c.documentsAvailable || c.documentsProvided) && c.biometricsProvided

/-- Art. 10(2): the independent monitoring mechanism (qualitative requirements as inputs). -/
structure Monitoring where
  /-- Art. 10(2)(a): monitors compliance with Union and international law, in particular access
      to asylum, non-refoulement, best interests of the child and detention rules. -/
  monitorsCompliance : Bool
  /-- Art. 10(2)(b): deals with substantiated allegations and triggers investigations. -/
  handlesAllegations : Bool
  /-- Art. 10(2), second subparagraph: covers all activities implementing the Regulation. -/
  coversAllActivities : Bool
  /-- Art. 10(2), third subparagraph: may issue annual recommendations. -/
  annualRecommendations : Bool
  /-- Art. 10(2), fourth subparagraph: safeguards of independence; Ombudspersons and national
      human rights institutions participate. -/
  independent : Bool
  /-- Art. 10(2), fifth subparagraph: on-the-spot, random and unannounced checks. -/
  unannouncedChecks : Bool
  /-- Art. 10(2), sixth subparagraph: access to locations, individuals and documents. -/
  access : Bool
  /-- Art. 10(4): appropriate financial means. -/
  funded : Bool
  deriving Repr

/-- Art. 10(2) and (4): the mechanism meets every requirement. -/
def Monitoring.compliant (m : Monitoring) : Bool :=
  m.monitorsCompliance && m.handlesAllegations && m.coversAllActivities &&
    m.annualRecommendations && m.independent && m.unannouncedChecks && m.access && m.funded

/-- Art. 10(2): a mechanism working only on announced visits does not comply. -/
theorem announced_only_not_compliant (m : Monitoring) (h : m.unannouncedChecks = false) :
    m.compliant = false := by
  simp [Monitoring.compliant, h]

/-- Art. 11: items of information given to the person. -/
inductive Info where
  /-- Art. 11(1)(a): purpose, duration, elements, manner and possible outcomes. -/
  | screening
  /-- Art. 11(1)(b): the right to apply for international protection. -/
  | rightToApply
  /-- Art. 11(1)(b): for applicants, obligations under Arts. 17 and 18 of Regulation (EU)
      2024/1351 and the consequences of non-compliance. -/
  | applicantObligations
  /-- Art. 11(1)(c): rights and obligations during the screening, including Art. 9 and contact
      with the organisations of Art. 8(6). -/
  | rightsAndDuties
  /-- Art. 11(1)(d): data protection rights. -/
  | dataProtection
  /-- Art. 11(2)(a): conditions of entry, where appropriate. -/
  | entryConditions
  /-- Art. 11(2)(b): obligation to return and voluntary departure, where appropriate. -/
  | returnObligation
  /-- Art. 11(2)(c): relocation conditions, where appropriate. -/
  | relocation
  deriving DecidableEq, Repr

/-- Art. 11(1): the information always due; Art. 11(2) items are added where appropriate
    (`appropriate`). -/
def informationDue (applied : Bool) (appropriate : List Info) : List Info :=
  [.screening, .rightToApply] ++ (if applied then [.applicantObligations] else []) ++
    [.rightsAndDuties, .dataProtection] ++
    appropriate.filter (fun i => i == .entryConditions || i == .returnObligation || i == .relocation)

/-- Art. 11(1)(b): every person screened is told of the right to apply for international
    protection. -/
theorem rightToApply_always (applied : Bool) (ap : List Info) :
    Info.rightToApply ∈ informationDue applied ap := by
  simp [informationDue]

/-! ## Health, vulnerability and minors (Arts. 2, 12 and 13) -/

/-- Art. 12(1) and (3): who carries out the preliminary checks. -/
inductive Personnel where
  /-- Art. 12(1): qualified medical personnel. -/
  | medical
  /-- Art. 12(3): specialised and trained personnel of the screening authorities. -/
  | specialised
  /-- Any other staff. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 12(1) and (3), Art. 8(9): the health check is by qualified medical personnel; the
    vulnerability check by specialised screening staff (assisted, where relevant, by medical
    personnel). -/
def checkStaffOk : Element → Personnel → Bool
  | .healthCheck, p => p == .medical
  | .vulnerabilityCheck, p => p == .specialised
  | _, _ => true

/-- Art. 2(9): a minor is a person below the age of 18 years. -/
def isMinor (age : Nat) : Bool := decide (age < 18)

/-- Art. 13(2) and (3): who accompanies a minor during the screening. -/
inductive Companion where
  /-- Art. 13(2): an adult family member, where present. -/
  | familyMember
  /-- Art. 13(3): the representative of an unaccompanied minor. -/
  | representative
  /-- Art. 13(3): a person trained to safeguard the best interests of the minor, where no
      representative has been appointed. -/
  | trainedPerson
  deriving DecidableEq, Repr

/-- Art. 13(2) and (3): the companion required for a person of age `age`. -/
def companion (age : Nat) (adultFamilyPresent unaccompanied representativeAppointed : Bool) :
    Option Companion :=
  if !isMinor age then none
  else if unaccompanied then some (if representativeAppointed then .representative else .trainedPerson)
  else if adultFamilyPresent then some .familyMember
  else none

/-- Art. 13(3): an unaccompanied minor is always accompanied by someone during the screening. -/
theorem unaccompanied_minor_assisted (age : Nat) (h : age < 18) (f r : Bool) :
    (companion age f true r).isSome = true := by
  simp [companion, isMinor, h]

/-- Art. 13(4): the person assisting an unaccompanied minor is not responsible for any element
    of the screening and receives no orders from the screening authorities. -/
def assistantIndependent (responsibleForElement receivesOrders : Bool) : Bool :=
  !responsibleForElement && !receivesOrders

/-- Art. 13(5): under normal circumstances, no more than thirty unaccompanied minors at one time
    per representative or person. -/
def caseloadOk (minors : Nat) (normalCircumstances : Bool) : Bool :=
  !normalCircumstances || decide (minors ≤ 30)

/-- Art. 13(5): lowering the caseload keeps it lawful. -/
theorem caseloadOk_mono {m n : Nat} (b : Bool) (hmn : m ≤ n) (h : caseloadOk n b = true) :
    caseloadOk m b = true := by
  cases b <;> simp_all [caseloadOk]; omega

/-- Art. 13(6): the absence of a representative does not prevent an unaccompanied minor from
    applying for international protection. -/
def mayApplyForProtection (_representativeAppointed : Bool) : Bool := true

/-! ## Identification (Art. 14) -/

/-- Art. 14(2) and (4): the data used to query the CIR and SIS. -/
inductive QueryKey where
  /-- Art. 14(1)(c): biometric data. -/
  | biometric
  /-- Art. 14(4): identity data with document data or information of Art. 14(1)(b). -/
  | identityData
  deriving DecidableEq, Repr

/-- Art. 14(1) and (4): the identification queries: none if identity was already established at
    the border check of Art. 8 of Regulation 2016/399; otherwise biometric data, then identity
    data if the biometric data cannot be used or the biometric query fails or gives no hit. -/
def identificationQueries (doneAtBorderCheck biometricsUsable biometricHit : Bool) :
    List QueryKey :=
  if doneAtBorderCheck then []
  else if biometricsUsable then
    (if biometricHit then [.biometric] else [.biometric, .identityData])
  else [.identityData]

/-- Art. 14(4): when identity must be established, some query is always run, and identity data
    are used whenever biometric data give nothing. -/
theorem identity_fallback (u : Bool) :
    QueryKey.identityData ∈ identificationQueries false u false := by
  cases u <;> simp [identificationQueries]

/-- Art. 14(2): the databases searched for identification (national ones where relevant). -/
def identificationDatabases (nationalRelevant : Bool) : List Database :=
  [.cir, .system .sis] ++ (if nationalRelevant then [.national] else [])

/-- Art. 14(3): the channel used to query the CIR. -/
inductive Channel where
  /-- Art. 14(3), first subparagraph: the European search portal. -/
  | esp
  /-- Art. 14(3), second subparagraph: direct access. -/
  | direct
  deriving DecidableEq, Repr

/-- Art. 14(3): the CIR is queried via the ESP unless that is technically impossible; for SIS
    the ESP is optional (`preferEsp`). -/
def channel (db : Database) (espPossible preferEsp : Bool) : Channel :=
  if db == .system .sis then (if espPossible && preferEsp then .esp else .direct)
  else if espPossible then .esp else .direct

/-! ## Security check (Arts. 15 and 16) -/

/-- Art. 15(2): the databases consulted for the security check. -/
def securityDatabases : List Database :=
  [.system .sis, .system .ees, .system .etias, .etiasWatchlist, .system .vis,
    .system .ecrisTCN, .europol, .interpol]

/-- Art. 15(2): Eurodac is not a security-check database. -/
theorem eurodac_not_security : Database.system .eurodac ∉ securityDatabases := by decide

/-- Art. 15(2), Art. 16(6) and Art. 25: the databases actually consulted on day `d`: those of
    Art. 15(2) not already consulted at the border check (Art. 8(3) of Regulation 2016/399), in
    operation, and Interpol only if it can be queried without revealing information to the
    alert owner; national databases if the Member State so chooses. -/
def consulted (op : Operation) (d : Date) (alreadyChecked : Database → Bool)
    (interpolDiscreet useNational : Bool) : List Database :=
  securityDatabases.filter (fun db => !alreadyChecked db && available op db d &&
      (db != .interpol || interpolDiscreet)) ++
    (if useNational then [.national] else [])

/-- Art. 15(2): nothing outside Art. 15(2) is consulted. -/
theorem consulted_subset (op : Operation) (d : Date) (ac : Database → Bool) (i n : Bool)
    (db : Database) (h : db ∈ consulted op d ac i n) : db ∈ securityDatabases ∨ db = .national := by
  unfold consulted at h
  rcases List.mem_append.mp h with h | h
  · exact Or.inl (List.mem_filter.mp h).1
  · cases n <;> simp_all

/-- Art. 16(6): Interpol is dropped when the query would reveal information to the alert
    owner. -/
theorem interpol_dropped (op : Operation) (d : Date) (ac : Database → Bool) (n : Bool) :
    Database.interpol ∉ consulted op d ac false n := by
  unfold consulted
  cases n <;> simp

/-- Art. 15(3) and (4): kinds of record found in a database. -/
inductive Record where
  /-- Art. 15(3): EES refusal of entry; `security`: based on security grounds. -/
  | refusalOfEntry (security : Bool)
  /-- Art. 15(3): ETIAS refusal, annulment or revocation of a travel authorisation. -/
  | travelAuthorisation (security : Bool)
  /-- Art. 15(3): VIS decision refusing, annulling or revoking a visa, long-stay visa or
      residence permit. -/
  | visaDecision (security : Bool)
  /-- Art. 15(3), second subparagraph: a SIS alert. -/
  | sisAlert
  /-- Art. 15(4): an ECRIS-TCN conviction; `serious`: terrorist or other serious offence
      flagged under Art. 5(1)(c) of Regulation (EU) 2019/816. -/
  | conviction (serious : Bool)
  /-- Any other record. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 15(3) and (4), Art. 16(7): whether the screening authority may retrieve the record.
    ETIAS watchlist data are accessed by the ETIAS National Unit or Europol, not the screening
    authority (Art. 35a of Regulation 2018/1240). Europol, Interpol and national data are not
    limited by Art. 15(3) and (4). -/
def retrievable : Database → Record → Bool
  | .system .ees, .refusalOfEntry s => s
  | .system .etias, .travelAuthorisation s => s
  | .system .vis, .visaDecision s => s
  | .system .sis, .sisAlert => true
  | .system .ecrisTCN, .conviction s => s
  | .etiasWatchlist, _ => false
  | .europol, _ => true
  | .interpol, _ => true
  | .national, _ => true
  | _, _ => false

/-- Art. 15(3): a refusal on non-security grounds is never retrieved from EES, ETIAS or VIS. -/
theorem non_security_hidden :
    retrievable (.system .ees) (.refusalOfEntry false) = false ∧
    retrievable (.system .etias) (.travelAuthorisation false) = false ∧
    retrievable (.system .vis) (.visaDecision false) = false := by decide

/-- Art. 16(5): a match against Europol data triggers an automated notification to Europol. -/
def notifyEuropol (db : Database) (isMatch : Bool) : Bool := db == .europol && isMatch

/-- Art. 22 (Art. 35a(1) of Regulation 2018/1240): who entered the ETIAS watchlist data. -/
inductive WatchlistOwner where
  /-- Art. 35a(1)(a): an ETIAS National Unit. -/
  | nationalUnit
  /-- Art. 35a(1)(b): Europol. -/
  | europol
  deriving DecidableEq, Repr

/-- Art. 22 (Art. 35a(1) of Regulation 2018/1240): the reasoned opinion is due within two days
    of receipt of the notification. -/
def watchlistOpinionDue (received : Date) : Date := received.addDays 2

/-- Art. 22 (Art. 35a(1)(b) of Regulation 2018/1240): the security risk resulting from an ETIAS
    watchlist hit; if Europol gives no opinion, there is no security risk; for a National Unit
    the text says nothing (`none`). -/
def watchlistRisk (owner : WatchlistOwner) (opinion : Option Bool) : Option Bool :=
  match opinion with
  | some r => some r
  | none => if owner == .europol then some false else none

/-! ## The screening form (Art. 17) -/

/-- Art. 17(3), second subparagraph: whether data are confirmed by the authorities or declared
    by the person. -/
inductive Source where
  /-- Art. 17(3): confirmed by the screening authorities. -/
  | confirmed
  /-- Art. 17(3): declared by the person concerned. -/
  | declared
  deriving DecidableEq, Repr

/-- Art. 17(1) and (2): the screening form. -/
structure Form where
  /-- Art. 17(1)(a): name, date and place of birth and gender. -/
  identity : Option String
  /-- Art. 17(3): source of point (a). -/
  identitySource : Source
  /-- Art. 17(1)(b): nationalities or statelessness, countries of residence, languages. -/
  nationality : Option String
  /-- Art. 17(3): source of point (b). -/
  nationalitySource : Source
  /-- Art. 17(1)(c): the reason for the screening. -/
  reason : Ground
  /-- Art. 17(1)(d): information on the preliminary health check. -/
  healthInfo : Option String
  /-- Art. 17(1)(d): medical personnel found no further health check necessary. -/
  noFurtherHealthCheck : Bool := false
  /-- Art. 17(1)(e): vulnerabilities or special needs identified. -/
  vulnerabilities : List String := []
  /-- Art. 17(1)(f): application for international protection made. -/
  appliedForProtection : Bool
  /-- Art. 17(1)(g): family members in a Member State, as stated by the person. -/
  familyInMemberStates : Option Bool
  /-- Art. 17(1)(h): whether the database consultation under Art. 15 gave a hit. -/
  databaseHit : Option Bool
  /-- Art. 17(1)(i): compliance with the Art. 9 obligation to cooperate. -/
  cooperated : Bool
  /-- Art. 17(2)(a): reason for irregular arrival or entry, where available. -/
  arrivalReason : Option String := none
  /-- Art. 17(2)(b): routes travelled, where available. -/
  route : List String := []
  /-- Art. 17(2)(c): travel or identity documents carried, where available. -/
  documents : List String := []
  /-- Art. 17(2)(d): comments, including on smuggling or trafficking. -/
  comments : List String := []
  /-- Art. 17(3), third subparagraph: the person's indications that information is incorrect. -/
  contested : List String := []
  deriving Repr

/-- Art. 17(1): the mandatory points are filled (points (c), (e), (f) and (i) always carry a
    value in this model). -/
def Form.complete (f : Form) : Bool :=
  f.identity.isSome && f.nationality.isSome && f.healthInfo.isSome &&
    f.familyInMemberStates.isSome && f.databaseHit.isSome

/-- Art. 17(3), third subparagraph: the copy made available to the person, with point (h)
    redacted. -/
def Form.personCopy (f : Form) : Form := { f with databaseHit := none }

/-- Art. 17(3), third subparagraph: the person indicates that an item is incorrect, and the
    authorities record it. -/
def Form.contest (f : Form) (item : String) : Form := { f with contested := f.contested ++ [item] }

/-- Art. 17(3): the person's copy never shows the database hit. -/
theorem personCopy_redacts (f : Form) : f.personCopy.databaseHit = none := rfl

/-- Art. 17(3): the person's copy keeps the identity data and their source. -/
theorem personCopy_keeps (f : Form) :
    f.personCopy.identity = f.identity ∧ f.personCopy.identitySource = f.identitySource := ⟨rfl, rfl⟩

/-- Art. 17(3): an indication of incorrect information is recorded. -/
theorem contest_recorded (f : Form) (item : String) : item ∈ (f.contest item).contested := by
  simp [Form.contest]

/-! ## Completion of the screening (Art. 18) and committee (Art. 19) -/

/-- Art. 18(1) to (4): the authorities to which the person is referred. -/
inductive Referral where
  /-- Art. 18(1) and (4): procedures respecting Directive 2008/115/EC. -/
  | returnProcedure
  /-- Art. 18(2): the authorities competent for registering the application. -/
  | asylumRegistration
  /-- Art. 18(3): the authorities of the Member State of relocation. -/
  | relocation
  deriving DecidableEq, Repr

/-- Arts. 5(3) and 18: how the screening closes. -/
inductive Outcome where
  /-- Art. 5(3), second subparagraph, and Art. 7(3): the entry conditions are fulfilled. -/
  | entryConditionsMet
  /-- Art. 18(1): entry authorised under Art. 6(5) of Regulation 2016/399. -/
  | entryAuthorised
  /-- Art. 5(3), third subparagraph, and Art. 7(3): discontinued on voluntary departure. -/
  | discontinued
  /-- Art. 18(6): ended for national criminal or extradition procedures; the form goes to the
      authorities shown. -/
  | criminalProcedure (formTo : Referral)
  /-- Art. 18(1) to (5): referral to the appropriate procedure, with the form. -/
  | referred (r : Referral)
  deriving DecidableEq, Repr

/-- Art. 18: the facts at the close of the screening. -/
structure Closing where
  /-- Art. 18(1), (2) and (4): an application for international protection was made. -/
  appliedForProtection : Bool
  /-- Art. 18(3): to be relocated under Art. 67 of Regulation (EU) 2024/1351 or another
      solidarity mechanism. -/
  toBeRelocated : Bool := false
  /-- Art. 5(3), second subparagraph: the entry conditions turn out to be fulfilled. -/
  meetsEntryConditions : Bool := false
  /-- Art. 18(1): entry authorised under Art. 6(5) of Regulation 2016/399. -/
  authorisedUnder6_5 : Bool := false
  /-- Art. 5(3), third subparagraph: left for a third country that accepts the return, and the
      Member State discontinues the screening. -/
  discontinuedOnDeparture : Bool := false
  /-- Art. 18(6): subject to national criminal law or extradition procedures, and the Member
      State decides not to apply the screening. -/
  criminalOptOut : Bool := false
  deriving Repr

/-- Art. 18: the outcome of the screening on ground `g` (Art. 18(1) concerns Art. 5(1)
    persons, Art. 18(4) Art. 7 persons; both go to return procedures). The Art. 6(5)
    authorisation of Art. 18(1) concerns only Art. 5(1) persons who have not applied. -/
def outcome (g : Ground) (c : Closing) : Outcome :=
  if c.meetsEntryConditions then .entryConditionsMet
  else if c.authorisedUnder6_5 && !c.appliedForProtection &&
      (g == .crossing || g == .searchAndRescue) then .entryAuthorised
  else if c.discontinuedOnDeparture then .discontinued
  else if c.criminalOptOut then
    .criminalProcedure (if c.appliedForProtection then .asylumRegistration else .returnProcedure)
  else if c.toBeRelocated then .referred .relocation
  else if c.appliedForProtection then .referred .asylumRegistration
  else .referred .returnProcedure

/-- Art. 18(1), (2), (4) and (6): the form is transmitted with every referral. -/
def formTransmitted : Outcome → Bool
  | .referred _ => true
  | .criminalProcedure _ => true
  | _ => false

/-- Art. 18(2): an applicant for international protection is never referred to return
    procedures. -/
theorem applicant_not_returned (g : Ground) (c : Closing) (h : c.appliedForProtection = true) :
    outcome g c ≠ .referred .returnProcedure ∧ outcome g c ≠ .criminalProcedure .returnProcedure := by
  unfold outcome
  constructor <;> (repeat' split) <;> simp_all

/-- Art. 18(1) and (4): a person who has not applied is never referred to asylum registration. -/
theorem nonApplicant_not_asylum (g : Ground) (c : Closing) (h : c.appliedForProtection = false) :
    outcome g c ≠ .referred .asylumRegistration := by
  unfold outcome
  (repeat' split) <;> simp_all

/-- Art. 18(1), (2) and (4): absent the special cases, the referral depends only on the
    application. -/
theorem referral_by_application (g : Ground) (a : Bool) :
    outcome g { appliedForProtection := a } =
      .referred (if a then .asylumRegistration else .returnProcedure) := by
  cases a <;> rfl

/-- Art. 19(2): an implementing act under the examination procedure: adopted on a positive
    opinion, not adopted on a negative opinion or, under this Regulation, on no opinion. -/
def implementingActAdoptable (opinion : Option Bool) : Bool :=
  match opinion with
  | some true => true
  | _ => false

/-- Art. 19(2), second sentence: without an opinion, the Commission does not adopt. -/
theorem no_opinion_no_act : implementingActAdoptable none = false := rfl

end EuLaw.Migration.Screening
