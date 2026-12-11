import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Transport.PortSecurity
import EuLawLean.Transport.PassengerShips

/-!
# Regulation (EC) No 725/2004: enhancing ship and port facility security (ISPS Code)

Source: Regulation (EC) No 725/2004 of the European Parliament and of the Council of 31 March
2004 on enhancing ship and port facility security, OJ L 129, 29.4.2004, p. 6,
ELI <http://data.europa.eu/eli/reg/2004/725/oj>, CELEX 32004R0725.

Version used: the consolidated text 02004R0725-20090420, retrieved from CELLAR, which includes
Commission Decision 2009/83/EC (M1, OJ L 29, 31.1.2009, p. 53, replacing Appendices 1 and 2 to
Part A of the ISPS Code, the certificate models) and Regulation (EC) No 219/2009 (M2, OJ L 87,
31.3.2009, p. 109, Arts. 10(2), 10(3) and 11 on the regulatory procedure with scrutiny). CELLAR
records no amending act later than those two, so the consolidated text is complete. Pending
proposals were not checked against their text; none is modelled.

Annex I reproduces Chapter XI-2 of the Annex to the SOLAS Convention, Annex II Part A of the ISPS
Code and Annex III Part B. Only the provisions listed below are modelled from the Annexes.

Reuse: the three security levels are `Transport.PortSecurity.SecurityLevel` (Directive 2005/65
takes them from this Regulation); the five-year review ceiling and review chains are
`PortSecurity.nextReviewDue` and `PortSecurity.chainOk`; security vetting by the Member State of
nationality is `PortSecurity.vettingOk`; passenger ship classes are
`Transport.PassengerShips.ShipClass` (Assumption 2).

Case law: Case C-45/07 Commission v Greece (judgment of 12 February 2009, operative part read on
CELLAR in this run): by submitting to the IMO a proposal for monitoring compliance with SOLAS
Chapter XI-2 and the ISPS Code, Greece failed to fulfil its obligations under Arts. 10 EC, 71 EC
and 80(2) EC. It illustrates the duty of cooperation in international fora of Art. 10(4)
(`internationalInitiativeAllowed`).

## Units

Times of day in minutes from an arbitrary origin; shares as counts of persons.

## Checked figures and rules

* Art. 1: objectives (security of ships in international trade and domestic shipping and of
  port facilities; harmonised interpretation of the IMO measures of 12 December 2002).
* Art. 2: points (8) international shipping (from a port facility of a Member State to one
  outside that Member State, or conversely), (9) domestic shipping (within the same Member State),
  (10) scheduled service (published timetable or recognisable systematic regularity, linking two
  or more port facilities).
* Art. 3(1): international shipping, full application by 1 July 2004 of SOLAS Chapter XI-2 and
  Part A, to the ships referred to therein (SOLAS XI-2/2.1: passenger ships, cargo ships of
  500 GT and upwards, mobile offshore drilling units). Art. 3(2): domestic Class A passenger
  ships by 1 July 2005. Art. 3(3): other domestic categories by Member State decision after a
  mandatory risk assessment, by 1 July 2007, reviewed at intervals of no more than five years.
  Art. 3(4): Part B taken fully into account. Art. 3(5): 33 paragraphs of Part B in 20 indents
  mandatory. Art. 3(6): port facility security assessments reviewed at the latest five years
  after carried out or last reviewed. Art. 3(7): six exclusions. Art. 3(8): plans address the
  interface with ships not subject to the Regulation (Boolean input).
* Art. 4(3): list of port facilities communicated by 1 July 2004.
* Art. 5(1), (2): alternative security agreements for scheduled intra-Community shipping on
  fixed routes; Commission decision within four months if the criteria are not met
  (Art. 11(3)); Art. 5(3): review at intervals of no more than five years; Art. 5(4): equivalent
  arrangements only for domestic shipping of Art. 3(2) and (3), at least as effective,
  reviewed at the latest five years after adoption or last review.
* Art. 6(1), (2): pre-arrival security information of SOLAS XI-2/9.2.1 (six items) at least
  24 hours in advance, or at the latest on leaving the previous port if the voyage time is less
  than 24 hours, or as soon as the port of call becomes known if unknown or changed;
  Art. 6(3): report kept for each ship subject to a security incident.
* Art. 7(1): exemption of scheduled services between port facilities on the territory of the
  Member State, on two conditions (list of ships; information kept available, internal system
  24 hours a day); Art. 7(2): international scheduled services between Member States at the
  request of one of them; Art. 7(3): immediate withdrawal when a condition is no longer met;
  Art. 7(5): case-by-case request on security grounds.
* Art. 8: certificate verification by the competent authority or the port State control
  inspectors; referral on clear grounds by an officer not belonging to the control authority.
* Art. 9(2): focal point by 1 July 2004; Art. 9(4): Commission inspections start six months
  after the application date of the relevant measures of Art. 3; Art. 9(5): written
  authorisation stating subject-matter, purpose and start date; Art. 9(6): measures notified
  within three months of receipt of the report.
* Art. 10(1): instruments applied as amended, save amendments excluded; Art. 10(5): exclusion
  only on a manifest risk of lowering security or incompatibility with Community law;
  Art. 10(6): conformity checking completed at least one month before the tacit acceptance or
  entry into force date; Art. 10(7): standstill during the procedure.
* Art. 11: the four procedures, with the one-month periods of Art. 11(2) and (3).
* Art. 12: security vetting by the Member State of nationality. Art. 13(1): reports and answers
  under Arts. 4(3), 5(2), 5(4) and 9(6) are secret. Art. 14: sanctions (Boolean input).
* Art. 15: entry into force on the twentieth day following publication (29 April 2004), i.e.
  19 May 2004; application from 1 July 2004, save Arts. 3(2), 3(3) and 9(4).
* Annex I (SOLAS XI-2/4.3): a ship in or entering a port complies with the port State level if
  higher than the flag level. SOLAS XI-2/6.1: ship security alert system dates. SOLAS
  XI-2/9.2.3: records of the last 10 calls. SOLAS XI-2/9.3.3: denial of entry or expulsion only
  on an immediate threat with no other appropriate means.
* Annex II (Part A): 2.1.9 to 2.1.11 the three levels; 7.5 acknowledgement of levels 2 and 3;
  19.1.1.3 intermediate verification between the second and third anniversary; 19.3.1 validity
  at most five years; 19.3.2 renewal (three-month window); 19.3.4 to 19.3.6 extensions (five,
  three and one month); 19.3.8 the four cases where a certificate ceases to be valid; 19.4.4
  interim certificate valid six months, not extendable.
* Annex III (Part B, mandatory by Art. 3(5)): 13.6 ship drills at least once every three
  months, and within one week of a change of more than 25 per cent of personnel; 13.7 and 18.6
  exercises at least once each calendar year with no more than 18 months between; 18.5 port
  facility drills at least every three months.

## Assumptions

1. Art. 2(9): "in sea areas" is not modelled; every service between port facilities of the same
   Member State is domestic.
2. Art. 3(2): "Class A within the meaning of Article 4 of Directive 98/18/EC" is read as Class A
   of Art. 4 of Directive 2009/45/EC, its recast, reused from `PassengerShips`.
3. Art. 3(1): the ships "referred to therein" are those of SOLAS XI-2/2.1.1 (passenger ships,
   cargo ships of 500 GT and upwards, mobile offshore drilling units); a ship is classified by
   one kind only.
4. Art. 3(3): "by 1 July 2007" sets the latest date of the decision; the extent decided is an
   input.
5. Art. 6(2)(a): "at least 24 hours in advance" is counted back from the expected time of
   arrival at the port, in exact minutes (Reg 1182/71 rounding to the hour is not applied to a
   period counted backwards). Art. 6(2)(c) prevails over (a) and (b) when the port becomes known
   or is changed during the voyage.
6. Art. 5(2): the four months for the Commission decision run from the notification.
7. Art. 9(4): "six months after the date of application" is that date plus six calendar months.
8. Part A 19.1.1.3: for a five-year certificate the anniversary dates fall on the issue date
   plus whole years. Part A 19.3.2: "more than three months before the expiry date" means the
   completion date plus three months falls strictly before the expiry date.
9. SOLAS XI-2/6.1: "the first survey of the radio installation after" a date means strictly
   after it.
10. Part B 13.6: the 25 per cent counts personnel who have not taken part in any drill on that
    ship within the last three months; a drill exactly one week after the change is in time.
11. Part B 13.7 and 18.6: "at least once each calendar year" is checked for every calendar year
    of a period given as input.

Not modelled: Art. 4(1), (2) (communication content), Art. 9(1), (3) (means and national
programme), Art. 10(2), (3), (8) beyond the procedure chosen, the content of plans and
assessments (Part A 8, 9, 15, 16 and Part B 8, 9, 15, 16), and the mapping of the Decision
1999/468/EC procedures onto Regulation (EU) No 182/2011.
-/

namespace EuLaw.Transport.ShipSecurity

open EuLaw.Time
open EuLaw.Transport.PortSecurity (SecurityLevel)

/-! ## Art. 15: dates -/

/-- Art. 15: publication in OJ L 129 of 29 April 2004. -/
def published : Date := ⟨2004, 4, 29⟩

/-- Art. 15, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 15, first paragraph: the Regulation entered into force on 19 May 2004. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2004, 5, 19⟩ := by decide

/-- Art. 15, second paragraph, and Art. 3(1): general date of application, 1 July 2004. -/
def applicationDate : Date := ⟨2004, 7, 1⟩

/-- Art. 3(2): domestic Class A passenger ships, 1 July 2005. -/
def classADate : Date := ⟨2005, 7, 1⟩

/-- Art. 3(3): latest date for the decisions on other domestic ships, 1 July 2007. -/
def otherDomesticDate : Date := ⟨2007, 7, 1⟩

/-- Art. 15: entry into force precedes application, and the three dates of Art. 3 are in order. -/
theorem dates_ordered :
    entryIntoForceDate < applicationDate ∧ applicationDate < classADate ∧
      classADate < otherDomesticDate := by decide

/-! ## Art. 2: shipping types and scheduled services -/

/-- Art. 2(8) and (9): international and domestic shipping. -/
inductive Shipping where
  /-- Art. 2(8): from a port facility of a Member State to one outside it, or conversely. -/
  | international
  /-- Art. 2(9): between port facilities of the same Member State. -/
  | domestic
  deriving DecidableEq, Repr

/-- Art. 2(8) and (9) (Assumption 1): the type of a service between two port facilities, each
    in a Member State (`some ms`) or outside the Union (`none`); `none` when neither end is in
    a Member State. -/
def shippingOf : Option Nat → Option Nat → Option Shipping
  | some a, some b => if a = b then some .domestic else some .international
  | some _, none => some .international
  | none, some _ => some .international
  | none, none => none

/-- Art. 2(8): a service between two different Member States is international shipping. -/
theorem intraUnion_international {a b : Nat} (h : a ≠ b) :
    shippingOf (some a) (some b) = some .international := by
  simp [shippingOf, h]

/-- Art. 2(9): a service within one Member State is domestic shipping. -/
theorem sameState_domestic (a : Nat) : shippingOf (some a) (some a) = some .domestic := by
  simp [shippingOf]

/-- Art. 2(10): a scheduled service links two or more port facilities, on a published timetable
    or with a recognisable systematic regularity or frequency. -/
def isScheduled (portFacilities : Nat) (publishedTimetable systematicRegularity : Bool) : Bool :=
  decide (2 ≤ portFacilities) && (publishedTimetable || systematicRegularity)

/-! ## Art. 3: scope -/

/-- Art. 3(1) and (7) (Assumption 3): the kinds of ship relevant to scope. -/
inductive ShipKind where
  /-- SOLAS XI-2/2.1.1.1: passenger ships, including high-speed passenger craft. -/
  | passenger
  /-- SOLAS XI-2/2.1.1.2: cargo ships, including high-speed craft. -/
  | cargo
  /-- SOLAS XI-2/2.1.1.3: mobile offshore drilling units. -/
  | drillingUnit
  /-- Art. 3(7): fishing vessels. -/
  | fishing
  /-- Art. 3(7): ships of war and troopships. -/
  | warOrTroopship
  deriving DecidableEq, Repr

/-- Art. 3: the facts about a ship that decide scope. -/
structure Ship where
  /-- Art. 3(1) and (7): kind of ship. -/
  kind : ShipKind
  /-- Art. 3(7): gross tonnage. -/
  grossTonnage : Nat
  /-- Art. 3(7): propelled by mechanical means. -/
  mechanical : Bool
  /-- Art. 3(7): wooden ship of primitive build. -/
  primitiveWooden : Bool
  /-- Art. 3(7): engaged in commercial activities. -/
  commercial : Bool
  /-- Art. 3(2) (Assumption 2): class of a passenger ship on domestic services, if any. -/
  passengerClass : Option EuLaw.Transport.PassengerShips.ShipClass
  deriving DecidableEq, Repr

/-- Art. 3(7): the Regulation does not apply to ships of war and troopships, cargo ships of less
    than 500 gross tonnage, ships not propelled by mechanical means, wooden ships of primitive
    build, fishing vessels or vessels not engaged in commercial activities. -/
def excluded (s : Ship) : Bool :=
  s.kind == .warOrTroopship || (s.kind == .cargo && decide (s.grossTonnage < 500)) ||
    !s.mechanical || s.primitiveWooden || s.kind == .fishing || !s.commercial

/-- Art. 3(1) to (3): the date from which the measures are mandatory for a ship on a type of
    shipping; `none` when the extent is left to the Member State under Art. 3(3). -/
def startDate (s : Ship) : Shipping → Option Date
  | .international => some applicationDate
  | .domestic =>
    if s.kind = .passenger ∧ s.passengerClass = some .A then some classADate else none

/-- Art. 3(1), (2) and (7): SOLAS Chapter XI-2 and Part A of the ISPS Code (with the paragraphs
    of Part B of Art. 3(5)) are mandatory for the ship on `d`. -/
def isMandatory (s : Ship) (t : Shipping) (d : Date) : Bool :=
  !excluded s && match startDate s t with
    | some d0 => decide (d0 ≤ d)
    | none => false

/-- Art. 3: the outcome of the scope test. -/
inductive Coverage where
  /-- Art. 3(7): excluded ship. -/
  | excluded
  /-- Art. 3(1) or (2): mandatory, but the date has not yet come. -/
  | notYet
  /-- Art. 3(1) or (2): mandatory. -/
  | mandatory
  /-- Art. 3(3): extent decided by the Member State after a security risk assessment. -/
  | memberStateDecision
  deriving DecidableEq, Repr

/-- Art. 3(1), (2), (3) and (7): the scope outcome on `d`. -/
def coverage (s : Ship) (t : Shipping) (d : Date) : Coverage :=
  if excluded s then .excluded
  else match startDate s t with
    | some d0 => if d0 ≤ d then .mandatory else .notYet
    | none => .memberStateDecision

/-- Art. 3(3) (Assumption 4): the Regulation applies to the ship on `d`, given the extent the
    Member State decided for other domestic categories. -/
def applies (s : Ship) (t : Shipping) (d : Date) (memberStateExtends : Bool) : Bool :=
  isMandatory s t d || (coverage s t d == .memberStateDecision && memberStateExtends)

/-- Art. 3(7): an excluded ship is never covered, whatever the Member State decides. -/
theorem excluded_not_applies {s : Ship} (h : excluded s = true) (t : Shipping) (d : Date)
    (m : Bool) : applies s t d m = false := by
  simp [applies, isMandatory, coverage, h]

/-- Art. 3(7): a cargo ship of less than 500 gross tonnage is never covered. -/
theorem small_cargo_not_applies (s : Ship) (hk : s.kind = .cargo) (hg : s.grossTonnage < 500)
    (t : Shipping) (d : Date) (m : Bool) : applies s t d m = false :=
  excluded_not_applies (by simp [excluded, hk, hg]) t d m

/-- Art. 3(1) and (2): once mandatory, the measures remain mandatory on every later date. -/
theorem isMandatory_mono {s : Ship} {t : Shipping} {d₁ d₂ : Date} (h : d₁ ≤ d₂)
    (hm : isMandatory s t d₁ = true) : isMandatory s t d₂ = true := by
  unfold isMandatory at *
  cases hs : startDate s t with
  | none => simp [hs] at hm
  | some d0 =>
    simp only [hs, Bool.and_eq_true, decide_eq_true_eq] at hm ⊢
    refine ⟨hm.1, ?_⟩
    have h1 : d0.toDays ≤ d₁.toDays := hm.2
    have h2 : d₁.toDays ≤ d₂.toDays := h
    show d0.toDays ≤ d₂.toDays
    omega

/-- Art. 3(1): nothing is mandatory before 1 July 2004. -/
theorem not_mandatory_before (s : Ship) (t : Shipping) (d : Date) (hd : d < applicationDate) :
    isMandatory s t d = false := by
  unfold isMandatory
  cases t with
  | international =>
    simp only [startDate]
    have : ¬ applicationDate ≤ d := by
      intro h'
      have a : applicationDate.toDays ≤ d.toDays := h'
      have b : d.toDays < applicationDate.toDays := hd
      omega
    simp [this]
  | domestic =>
    by_cases hc : s.kind = .passenger ∧ s.passengerClass = some .A
    · have : ¬ classADate ≤ d := by
        intro h'
        have a : classADate.toDays ≤ d.toDays := h'
        have b : d.toDays < applicationDate.toDays := hd
        have c : applicationDate.toDays < classADate.toDays := by decide
        omega
      simp only [startDate, hc, and_self, ite_true]
      simp [this]
    · simp only [startDate, hc, ite_false]
      simp

/-- Art. 3(2): a domestic Class B passenger ship is never mandatorily covered; Art. 3(3) leaves
    it to the Member State. -/
theorem classB_domestic_memberState (s : Ship) (hk : s.kind = .passenger)
    (hc : s.passengerClass = some .B) (hx : excluded s = false) (d : Date) :
    coverage s .domestic d = .memberStateDecision := by
  simp [coverage, startDate, hk, hc, hx]

/-! ## Art. 3(5): paragraphs of Part B made mandatory -/

/-- Art. 3(5): the paragraphs of Part B of the ISPS Code to which Member States conform as if
    mandatory, as (section, paragraph). -/
def mandatoryPartB : List (Nat × Nat) :=
  [(1, 12), (1, 16), (4, 1), (4, 4), (4, 5), (4, 8), (4, 14), (4, 15), (4, 16), (4, 18),
   (4, 24), (4, 28), (4, 41), (4, 45), (6, 1), (8, 3), (8, 4), (8, 5), (8, 6), (8, 7), (8, 8),
   (8, 9), (8, 10), (9, 2), (9, 4), (13, 6), (13, 7), (15, 3), (15, 4), (16, 3), (16, 8),
   (18, 5), (18, 6)]

/-- Art. 3(5): 33 paragraphs in all. -/
theorem mandatoryPartB_length : mandatoryPartB.length = 33 := by decide

/-- Art. 3(4) and (5): the force of a paragraph of Part B. -/
inductive PartBForce where
  /-- Art. 3(5): conformed to as if mandatory. -/
  | mandatory
  /-- Art. 3(4): guidance taken fully into account. -/
  | takenIntoAccount
  deriving DecidableEq, Repr

/-- Art. 3(4) and (5): the force of paragraph `p` of Part B. -/
def partBForce (p : Nat × Nat) : PartBForce :=
  if mandatoryPartB.contains p then .mandatory else .takenIntoAccount

/-- Art. 3(5): the minimum standards for the ship security assessment, 8.3 to 8.10, are all
    mandatory. -/
theorem ssa_minimum_mandatory (n : Nat) (h1 : 3 ≤ n) (h2 : n ≤ 10) :
    partBForce (8, n) = .mandatory := by
  have : n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 ∨ n = 7 ∨ n = 8 ∨ n = 9 ∨ n = 10 := by omega
  rcases this with h | h | h | h | h | h | h | h <;> subst h <;> decide

/-! ## Arts. 3(3), 3(6), 5(3) and 5(4): five-year reviews -/

/-- Arts. 3(3), 3(6), 5(3) and 5(4): the latest date of the next review after the decision,
    assessment, agreement or arrangement of `last` (the same five-year ceiling as Art. 10(1) of
    Directive 2005/65). -/
def reviewDue (last : Date) : Date := EuLaw.Transport.PortSecurity.nextReviewDue last

/-- Arts. 3(3), 3(6), 5(3) and 5(4): a history of reviews from `first`, each within five years of
    the previous one. -/
def reviewChainOk (first : Date) (reviews : List Date) : Bool :=
  EuLaw.Transport.PortSecurity.chainOk first reviews

/-- Art. 3(6): five years is sixty months. -/
theorem reviewDue_eq (d : Date) : reviewDue d = d.addMonths 60 := rfl

/-- Art. 3(6): the review deadline never falls before the last review. -/
theorem le_reviewDue {d : Date} (hd : d.Valid) : d ≤ reviewDue d :=
  Date.toDays_le_addMonths hd 60

/-! ## Security levels (Annex I, Annex II, Part B 4.8) -/

/-- Annex I, SOLAS XI-2/4.3: the level a ship applies in or entering a port: the port State
    level if higher than the level set by its Administration. -/
def levelInPort (flag portState : SecurityLevel) : SecurityLevel :=
  if flag.rank < portState.rank then portState else flag

/-- Annex I, SOLAS XI-2/4.3: the level applied is at least the flag level. -/
theorem flag_le_levelInPort (f p : SecurityLevel) : f.rank ≤ (levelInPort f p).rank := by
  unfold levelInPort; split <;> omega

/-- Annex I, SOLAS XI-2/4.3: the level applied is at least the port State level. -/
theorem port_le_levelInPort (f p : SecurityLevel) : p.rank ≤ (levelInPort f p).rank := by
  unfold levelInPort; split <;> omega

/-- Annex II, Part A 7.5: the ship acknowledges receipt of instructions when level 2 or 3 is
    set. -/
def mustAcknowledge (l : SecurityLevel) : Bool := decide (2 ≤ l.rank)

/-- Annex II, Part A 7.5: no acknowledgement is required at level 1. -/
theorem no_ack_level1 : mustAcknowledge .level1 = false := rfl

/-! ## Art. 6: pre-arrival security information -/

/-- Art. 6(1) and Annex I, SOLAS XI-2/9.2.1: the six items of information. -/
inductive InfoItem where
  /-- SOLAS XI-2/9.2.1.1: valid certificate and its issuing authority. -/
  | certificate
  /-- SOLAS XI-2/9.2.1.2: current security level. -/
  | currentLevel
  /-- SOLAS XI-2/9.2.1.3: level in previous ports with a ship/port interface. -/
  | previousLevels
  /-- SOLAS XI-2/9.2.1.4: special or additional measures in previous ports. -/
  | additionalMeasures
  /-- SOLAS XI-2/9.2.1.5: procedures maintained in ship to ship activity. -/
  | shipToShip
  /-- SOLAS XI-2/9.2.1.6: other practical security related information. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6(1): all six items. -/
def allInfoItems : List InfoItem :=
  [.certificate, .currentLevel, .previousLevels, .additionalMeasures, .shipToShip, .other]

/-- Annex I, SOLAS XI-2/9.2.3: records are kept for the last 10 calls at port facilities. -/
def recordedCalls : Nat := 10

/-- Annex I, SOLAS XI-2/9.2.3: the calls to keep records of, most recent first. -/
def callsToRecord {α : Type} (calls : List α) : List α := calls.take recordedCalls

/-- Annex I, SOLAS XI-2/9.2.3: at most 10 calls are recorded. -/
theorem callsToRecord_length {α : Type} (calls : List α) :
    (callsToRecord calls).length ≤ 10 := by
  simp [callsToRecord, recordedCalls, Nat.min_le_left]

/-- Art. 6(2): 24 hours, in minutes. -/
def hours24 : Nat := 24 * 60

/-- Art. 6(2): the facts of a voyage to a port of a Member State, times in minutes. -/
structure Voyage where
  /-- Art. 6(2)(b): time the ship leaves the previous port. -/
  departure : Nat
  /-- Art. 6(2)(a) (Assumption 5): expected time of arrival at the port. -/
  arrival : Nat
  /-- Art. 6(2)(c): time the port of call became known, if unknown or changed during the
      voyage. -/
  portKnownAt : Option Nat
  deriving DecidableEq, Repr

/-- Art. 6(2)(b): voyage time. -/
def Voyage.time (v : Voyage) : Nat := v.arrival - v.departure

/-- Art. 6(2) (Assumption 5): the latest time to provide the information. -/
def infoDeadline (v : Voyage) : Nat :=
  match v.portKnownAt with
  | some t => t
  | none => if v.time < hours24 then v.departure else v.arrival - hours24

/-- Art. 6(2): the information sent at `sentAt` is in time. -/
def infoTimely (v : Voyage) (sentAt : Nat) : Bool := decide (sentAt ≤ infoDeadline v)

/-- Art. 6(2)(a): on a voyage of 24 hours or more, the information is due 24 hours before
    arrival. -/
theorem infoDeadline_long (v : Voyage) (hk : v.portKnownAt = none) (hl : hours24 ≤ v.time) :
    infoDeadline v + hours24 = v.arrival := by
  unfold infoDeadline Voyage.time at *
  simp only [hk]
  split <;> omega

/-- Art. 6(2)(a) and (b): when the port is known from the start, the deadline never falls before
    the departure from the previous port nor after arrival. -/
theorem infoDeadline_between (v : Voyage) (hk : v.portKnownAt = none)
    (hv : v.departure ≤ v.arrival) :
    v.departure ≤ infoDeadline v ∧ infoDeadline v ≤ v.arrival := by
  unfold infoDeadline Voyage.time at *
  simp only [hk]
  split <;> omega

/-- Art. 6(2)(b): counterexample to "always 24 hours' notice": a 10-hour crossing gives only
    10 hours. -/
theorem short_voyage_less_notice :
    infoDeadline ⟨0, 600, none⟩ + hours24 > 600 := by decide

/-! ## Art. 7: exemptions for scheduled services -/

/-- Art. 7(1) and (2): the facts of an exemption. -/
structure Exemption where
  /-- Art. 2(10): the service is a scheduled service. -/
  scheduled : Bool
  /-- Art. 7(1): between port facilities on the territory of the Member State. -/
  domestic : Bool
  /-- Art. 7(2): international scheduled service between Member States, exemption granted at
      the request of one of them by the other Member States involved. -/
  grantedByOthers : Bool
  /-- Art. 7(1)(a): the company keeps, updates and sends the list of ships. -/
  shipList : Bool
  /-- Art. 7(1)(b): the information is kept available for each voyage, with an internal system
      able to send it 24 hours a day without delay. -/
  infoAvailable : Bool
  /-- Art. 7(1): the Member State granted the exemption. -/
  granted : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1) and (2): the conditions of an exemption are met. -/
def Exemption.conditionsMet (e : Exemption) : Bool :=
  e.scheduled && (e.domestic || e.grantedByOthers) && e.shipList && e.infoAvailable

/-- Art. 7(3): the exemption is in force only while all conditions are met (withdrawn
    immediately otherwise). -/
def Exemption.inForce (e : Exemption) : Bool := e.granted && e.conditionsMet

/-- Arts. 6 and 7(5): pre-arrival information is required from a ship subject to Art. 6, unless
    exempt, and always when requested on security grounds case by case. -/
def infoRequired (subject : Bool) (e : Option Exemption) (caseByCase : Bool) : Bool :=
  subject && (caseByCase || !(e.map Exemption.inForce).getD false)

/-- Art. 7(3): an exemption whose ship list is no longer kept lapses, so the information is
    required again. -/
theorem lapsed_exemption_requires (e : Exemption) (h : e.shipList = false) (c : Bool) :
    infoRequired true (some e) c = true := by
  simp [infoRequired, Exemption.inForce, Exemption.conditionsMet, h]

/-- Art. 7(5): a case-by-case request overrides any exemption. -/
theorem caseByCase_overrides (e : Option Exemption) : infoRequired true e true = true := by
  simp [infoRequired]

/-- Art. 7(1): an exemption is never available to a service that is not scheduled. -/
theorem unscheduled_not_exempt (e : Exemption) (h : e.scheduled = false) :
    e.inForce = false := by
  simp [Exemption.inForce, Exemption.conditionsMet, h]

/-! ## Art. 8 and Annex I, SOLAS XI-2/9: security checks in ports -/

/-- Art. 8(1): who carries out the certificate verification. -/
inductive Verifier where
  /-- Art. 2(7): the competent authority for maritime security. -/
  | competentAuthority
  /-- Art. 8(1): inspectors of Art. 2(5) of Directive 95/21/EC (port State control). -/
  | portStateInspector
  /-- Any other person. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 8(1): the verifier is entitled to carry out the certificate verification. -/
def mayVerify : Verifier → Bool
  | .competentAuthority => true
  | .portStateInspector => true
  | .other => false

/-- Art. 8(2): the officer refers the matter immediately when there are clear grounds and the
    officer does not belong to the authority responsible for the control measures. -/
def mustRefer (clearGrounds belongsToControlAuthority : Bool) : Bool :=
  clearGrounds && !belongsToControlAuthority

/-- Annex I, SOLAS XI-2/9.3.3: denial of entry or expulsion only on clear grounds of an
    immediate threat and with no other appropriate means. -/
def denialOrExpulsionAllowed (immediateThreat noOtherMeans : Bool) : Bool :=
  immediateThreat && noOtherMeans

/-! ## Art. 5: alternative and equivalent arrangements -/

/-- Art. 5(1): an alternative security agreement may cover scheduled intra-Community shipping on
    fixed routes. -/
def agreementEligible (scheduled intraCommunity fixedRoutes : Bool) : Bool :=
  scheduled && intraCommunity && fixedRoutes

/-- Art. 5(2) (Assumption 6): the last day for the Commission decision on an agreement that does
    not meet the criteria. -/
def agreementDecisionDeadline (notification : Date) : Date := notification.addMonths 4

/-- Art. 5(4): equivalent security arrangements only for domestic shipping and port facilities of
    Art. 3(2) and (3), and only if at least as effective. -/
def equivalentAllowed (domestic atLeastAsEffective : Bool) : Bool := domestic && atLeastAsEffective

/-! ## Art. 9: implementation and Commission inspections -/

/-- Art. 9(2) and Art. 4(3): focal point and list of port facilities, by 1 July 2004. -/
def focalPointDeadline : Date := ⟨2004, 7, 1⟩

/-- Art. 9(4): the measures of Art. 3 whose application starts the inspections. -/
inductive Measures where
  /-- Art. 3(1). -/
  | international
  /-- Art. 3(2). -/
  | domesticClassA
  /-- Art. 3(3). -/
  | otherDomestic
  deriving DecidableEq, Repr

/-- Art. 3(1) to (3): the date of application of the measures. -/
def Measures.date : Measures → Date
  | .international => applicationDate
  | .domesticClassA => classADate
  | .otherDomestic => otherDomesticDate

/-- Art. 9(4) (Assumption 7): the Commission inspections start six months after the date of
    application of the measures. -/
def inspectionsStart (m : Measures) : Date := m.date.addMonths 6

/-- Art. 9(4): inspections for international shipping from 1 January 2005. -/
theorem inspectionsStart_international : inspectionsStart .international = ⟨2005, 1, 1⟩ := by
  decide

/-- Art. 9(5): the written authorisation of the Commission's officials. -/
structure Authorisation where
  /-- Art. 9(5): issued in writing by the Commission. -/
  written : Bool
  /-- Art. 9(5): subject-matter stated. -/
  subjectMatter : Bool
  /-- Art. 9(5): purpose stated. -/
  purpose : Bool
  /-- Art. 9(5): start date stated. -/
  startDate : Option Date
  deriving DecidableEq, Repr

/-- Art. 9(5): the officials may exercise their powers on such an authorisation. -/
def Authorisation.valid (a : Authorisation) : Bool :=
  a.written && a.subjectMatter && a.purpose && a.startDate.isSome

/-- Art. 9(6): the Member State indicates the remedial measures within three months of receipt of
    the report. -/
def remedyDeadline (receipt : Date) : Date := receipt.addMonths 3

/-! ## Art. 10: international amendments and conformity checking -/

/-- Art. 10(1) and (5): an amendment in force applies unless excluded by conformity checking. -/
def amendmentApplies (inForce excluded : Bool) : Bool := inForce && !excluded

/-- Art. 10(5): an amendment may be excluded only on a manifest risk that it lowers maritime
    security or is incompatible with Community legislation. -/
def mayExclude (lowersSecurity incompatible : Bool) : Bool := lowersSecurity || incompatible

/-- Art. 10(6): conformity checking completed at least one month before the tacit acceptance or
    entry into force date. -/
def conformityTimely (completion internationalDate : Date) : Bool :=
  decide (completion.addMonths 1 ≤ internationalDate)

/-- Art. 10(7): during the conformity procedure for a risky amendment, Member States take no
    initiative to integrate or apply it; Art. 10(4): they cooperate towards a common position in
    international fora (Case C-45/07). -/
def internationalInitiativeAllowed (procedurePending commonPositionDefined : Bool) : Bool :=
  !procedurePending && commonPositionDefined

/-! ## Art. 11: committee procedure -/

/-- Art. 11(2) to (5): the procedures of Decision 1999/468/EC referred to. -/
inductive Procedure where
  /-- Art. 11(2): Arts. 5 and 7 (regulatory procedure). -/
  | regulatory
  /-- Art. 11(3): Arts. 6 and 7 (safeguard procedure). -/
  | safeguard
  /-- Art. 11(4): Art. 5a(1) to (4) (regulatory procedure with scrutiny). -/
  | scrutiny
  /-- Art. 11(5): Art. 5a(1), (2), (4) and (6) (urgency). -/
  | scrutinyUrgency
  deriving DecidableEq, Repr

/-- Art. 11(2) and (3): the period set by the Regulation, in months, where one is set. -/
def Procedure.periodMonths : Procedure → Option Nat
  | .regulatory => some 1
  | .safeguard => some 1
  | .scrutiny => none
  | .scrutinyUrgency => none

/-- Arts. 5(2), 9(4), 10(2), 10(3) and 10(5): the powers of the Commission. -/
inductive Power where
  /-- Art. 5(2): decision on an alternative security agreement. -/
  | agreementDecision
  /-- Art. 9(4): procedures for the inspections. -/
  | inspectionProcedures
  /-- Art. 10(2): integration of amendments for domestic shipping. -/
  | integration
  /-- Art. 10(3): harmonised procedures for the mandatory ISPS provisions. -/
  | harmonisedProcedures
  /-- Art. 10(5) and (6): conformity checking. -/
  | conformityChecking
  deriving DecidableEq, Repr

/-- Arts. 5(2), 9(4), 10(2), 10(3), 10(5) and 10(6): the procedures available for each power. -/
def Power.procedures : Power → List Procedure
  | .agreementDecision => [.safeguard]
  | .inspectionProcedures => [.regulatory]
  | .integration => [.scrutiny, .scrutinyUrgency]
  | .harmonisedProcedures => [.scrutiny, .scrutinyUrgency]
  | .conformityChecking => [.regulatory]

/-- Art. 11: the urgency procedure is available only for the powers of Art. 10(2) and (3). -/
theorem urgency_only_art10 (p : Power) (h : Procedure.scrutinyUrgency ∈ p.procedures) :
    p = .integration ∨ p = .harmonisedProcedures := by
  cases p <;> simp_all [Power.procedures]

/-! ## Arts. 12 to 14: confidentiality, dissemination, sanctions -/

/-- Art. 12, third paragraph: vetting by the Member State of nationality (as in Directive
    2005/65). -/
def vettingOk (nationality vettedBy : Nat) : Bool :=
  EuLaw.Transport.PortSecurity.vettingOk nationality vettedBy

/-- Art. 13(1): kinds of document. -/
inductive Document where
  /-- Art. 4(3): list of port facilities and measures. -/
  | portFacilityList
  /-- Art. 5(2): notified agreements. -/
  | agreement
  /-- Art. 5(4): equivalent arrangements. -/
  | equivalentArrangement
  /-- Art. 9(6): inspection reports and answers. -/
  | inspectionReport
  /-- Any other document. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 13(1): the documents that are secret and not published. -/
def secret : Document → Bool
  | .other => false
  | _ => true

/-- Art. 14: the Member State has introduced effective, proportionate and dissuasive sanctions
    (Boolean input). -/
def sanctionsOk (effective proportionate dissuasive : Bool) : Bool :=
  effective && proportionate && dissuasive

/-! ## Annex I, SOLAS XI-2/6: ship security alert system -/

/-- Annex I, SOLAS XI-2/6.1: categories of ships built before 1 July 2004. -/
inductive AlertCategory where
  /-- SOLAS XI-2/6.1.2: passenger ships including high-speed passenger craft. -/
  | passenger
  /-- SOLAS XI-2/6.1.3: oil, chemical and gas tankers, bulk carriers, cargo high-speed craft. -/
  | tankerOrBulk
  /-- SOLAS XI-2/6.1.4: other cargo ships and mobile offshore drilling units. -/
  | otherCargo
  deriving DecidableEq, Repr

/-- Annex I, SOLAS XI-2/6.1: the date after which the first radio survey is the deadline. -/
def AlertCategory.surveyAfter : AlertCategory → Date
  | .passenger => ⟨2004, 7, 1⟩
  | .tankerOrBulk => ⟨2004, 7, 1⟩
  | .otherCargo => ⟨2006, 7, 1⟩

/-- Annex I, SOLAS XI-2/6.1 (Assumption 9): the date by which the alert system is required:
    construction for ships built on or after 1 July 2004, otherwise the first radio survey
    after the date of the category (`none` if no such survey is listed). -/
def alertSystemBy (c : AlertCategory) (constructed : Date) (radioSurveys : List Date) :
    Option Date :=
  if applicationDate ≤ constructed then some constructed
  else radioSurveys.find? (fun s => decide (c.surveyAfter < s))

/-! ## Annex II, Part A 19: verification and certification -/

/-- Annex II, Part A 19.3.1: maximum validity of the certificate, in months. -/
def maxValidityMonths : Nat := 60

/-- Annex II, Part A 19.3.2 (Assumption 8): expiry of the new certificate after a renewal
    verification completed on `completion`, for an existing certificate expiring on `expiry`. -/
def renewalExpiry (expiry completion : Date) : Date :=
  if completion.addMonths 3 < expiry then completion.addMonths maxValidityMonths
  else expiry.addMonths maxValidityMonths

/-- Annex II, Part A 19.3.2: a renewal never runs beyond five years from the old expiry. -/
theorem renewalExpiry_le {e c : Date} (he : e.Valid) (hc : c.Valid) :
    renewalExpiry e c ≤ e.addMonths 60 := by
  unfold renewalExpiry maxValidityMonths
  split
  · rename_i h
    have h1 : c.toDays ≤ (c.addMonths 3).toDays := Date.toDays_le_addMonths hc 3
    have h2 : (c.addMonths 3).toDays < e.toDays := h
    have hce : c ≤ e := by show c.toDays ≤ e.toDays; omega
    exact Date.addMonths_mono hc he hce 60
  · show (e.addMonths 60).toDays ≤ (e.addMonths 60).toDays
    exact Nat.le_refl _

/-- Annex II, Part A 19.1.1.3 (Assumption 8): a single intermediate verification on `v` lies
    between the second and third anniversary of a certificate issued on `issue`. -/
def intermediateOk (issue v : Date) : Bool :=
  decide (issue.addMonths 24 ≤ v) && decide (v ≤ issue.addMonths 36)

/-- Annex II, Part A 19.3.4 to 19.3.6: the kinds of extension. -/
inductive Extension where
  /-- 19.3.4: endorsement when the new certificate cannot be placed on board. -/
  | endorsement
  /-- 19.3.5: to complete the voyage to the port of verification. -/
  | voyage
  /-- 19.3.6: grace period for ships on short voyages. -/
  | shortVoyage
  deriving DecidableEq, Repr

/-- Annex II, Part A 19.3.4 to 19.3.6: the maximum extension, in months. -/
def Extension.maxMonths : Extension → Nat
  | .endorsement => 5
  | .voyage => 3
  | .shortVoyage => 1

/-- Annex II, Part A 19.3.8: the events on which a certificate ceases to be valid. -/
structure CertificateEvents where
  /-- 19.3.8.1: verifications not completed in time. -/
  verificationsMissed : Bool
  /-- 19.3.8.2: certificate not endorsed. -/
  notEndorsed : Bool
  /-- 19.3.8.3: a new Company takes over the operation of the ship. -/
  newCompany : Bool
  /-- 19.3.8.4: transfer to another flag. -/
  flagTransfer : Bool
  deriving DecidableEq, Repr

/-- Annex II, Part A 19.3.1 and 19.3.8: the certificate is valid on `d`. -/
def certificateValid (expiry d : Date) (ev : CertificateEvents) : Bool :=
  decide (d ≤ expiry) && !ev.verificationsMissed && !ev.notEndorsed && !ev.newCompany &&
    !ev.flagTransfer

/-- Annex II, Part A 19.4.4: an interim certificate is valid six months, or until the full
    certificate is issued if earlier, and may not be extended. -/
def interimExpiry (issue : Date) (fullIssued : Option Date) : Date :=
  match fullIssued with
  | some f => if f < issue.addMonths 6 then f else issue.addMonths 6
  | none => issue.addMonths 6

/-- Annex II, Part A 19.4.4: an interim certificate never lasts beyond six months. -/
theorem interimExpiry_le (issue : Date) (f : Option Date) :
    interimExpiry issue f ≤ issue.addMonths 6 := by
  unfold interimExpiry
  cases f with
  | none => exact Nat.le_refl _
  | some f =>
    simp only
    split
    · rename_i h
      have : f.toDays < (issue.addMonths 6).toDays := h
      show f.toDays ≤ (issue.addMonths 6).toDays
      omega
    · exact Nat.le_refl _

/-! ## Annex III, Part B 13.6, 13.7, 18.5, 18.6 (mandatory by Art. 3(5)): drills and
exercises -/

/-- Annex III, Part B 13.6, 13.7, 18.5 and 18.6: each date is within `maxMonths` of the previous one. -/
def gapsOk (maxMonths : Nat) : Date → List Date → Bool
  | _, [] => true
  | prev, d :: ds => decide (d ≤ prev.addMonths maxMonths) && gapsOk maxMonths d ds

/-- Annex III, Part B 13.6 and 18.5: drills at least every three months. -/
def drillsOk (first : Date) (later : List Date) : Bool := gapsOk 3 first later

/-- Annex III, Part B 13.6 (Assumption 10): a change of personnel triggers a drill when more than
    25 per cent of the ship's personnel are new to drills on that ship. -/
def crewChangeTriggersDrill (newToDrills total : Nat) : Bool := decide (total < 4 * newToDrills)

/-- Annex III, Part B 13.6 (Assumption 10): the last day for the drill after a triggering change. -/
def crewChangeDrillDue (change : Date) : Date := change.addDays 7

/-- Annex III, Part B 13.6: the trigger is monotone in the number of new personnel. -/
theorem crewChange_mono {a b total : Nat} (h : a ≤ b)
    (ha : crewChangeTriggersDrill a total = true) : crewChangeTriggersDrill b total = true := by
  simp only [crewChangeTriggersDrill, decide_eq_true_eq] at *
  omega

/-- Annex III, Part B 13.7 and 18.6 (Assumption 11): exercises at least once each calendar year from
    `fromYear` to `toYear`, with no more than 18 months between them. -/
def exercisesOk (fromYear toYear : Nat) (first : Date) (later : List Date) : Bool :=
  (List.range (toYear + 1 - fromYear)).all
      (fun k => (first :: later).any (fun d => d.year == fromYear + k)) &&
    gapsOk 18 first later

/-- Annex III, Part B 13.7: counterexample: one exercise in each calendar year is not enough when they are
    23 months apart. -/
theorem yearly_not_enough :
    exercisesOk 2025 2026 ⟨2025, 1, 10⟩ [⟨2026, 12, 15⟩] = false := by decide

/-- Annex III, Part B 13.7: non-vacuity: exercises in May 2025 and April 2026 comply. -/
theorem exercises_witness :
    exercisesOk 2025 2026 ⟨2025, 5, 12⟩ [⟨2026, 4, 20⟩] = true := by decide

end EuLaw.Transport.ShipSecurity
