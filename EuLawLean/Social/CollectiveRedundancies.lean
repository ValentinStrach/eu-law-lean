import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Collective redundancies: Directive 98/59/EC

## Legal status at 11 December 2026

Council Directive 98/59/EC of 20 July 1998 on the approximation of the laws of the Member States
relating to collective redundancies, OJ L 225, 12.8.1998, p. 16,
ELI <http://data.europa.eu/eli/dir/1998/59/oj>.

Modelled from the latest consolidated version on CELLAR, `01998L0059-20151009` (retrieved on
11 December 2026), which includes:

* M1: Directive (EU) 2015/1794 of 6 October 2015 (OJ L 263, 8.10.2015, p. 1) "as regards
  seafarers", Art. 4 of which deleted Art. 1(2)(c) (an exclusion concerning seafarers, recital
  2 of 2015/1794) and inserted the third subparagraph of Art. 3(1) (notification to the
  authority of the flag State).
* C1: corrigendum, OJ L 59, 27.2.2007, p. 84, to Art. 2(3)(b)(ii).

No later amending act appears in the CELLAR consolidated versions. The Directive codified
Directive 75/129/EEC as amended by Directive 92/56/EEC, which it repeals (Art. 8, Annex I).

## As modelled

* Art. 1(1)(a): the two national options, (i) over 30 days at least 10 dismissals in
  establishments of 21 to 99 workers, at least 10 % in those of 100 to 299, at least 30 in
  those of 300 or more; (ii) over 90 days at least 20 whatever the size. Art. 1(1), second
  subparagraph: other terminations on the employer's initiative for reasons not related to the
  individual are assimilated if there are at least five redundancies.
* Case law (operative parts read on CELLAR): C-449/93 Rockfon point 2 (on Directive 75/129,
  references to which are read as references to this Directive, Art. 8(2)) and C-80/14 USDAW
  (the "establishment" is the unit to which the redundant workers are assigned, with the same
  meaning in (i) and (ii); counting per establishment under (ii) is not precluded);
  C-392/13 Rabal Cañas points 1 and 2 (the undertaking may not be the sole reference unit where
  that misses a collective redundancy at establishment level; expiry of fixed-term contracts is
  not counted); C-422/14 Pujante Rivera points 1 to 3 (fixed-term workers are "normally
  employed"; the five-redundancy condition counts redundancies proper only; a significant
  unilateral change to essential terms is a redundancy); C-188/03 Junk (the redundancy is the
  declaration of the intention to terminate; it may be made only after consultation and
  notification).
* Art. 1(2)(a) and (b): exclusions.
* Art. 2: consultation and written particulars, as Boolean inputs; Art. 2(4) (no defence based
  on the controlling undertaking).
* Art. 3: notification in writing, its contents, the judicial-termination option, the flag-State
  rule, copy to the representatives.
* Art. 4: the 30-day waiting period, its reduction, its extension to 60 days or under wider
  national powers, the information of the employer before expiry, the Art. 4(4) option.
* Art. 5: more favourable national thresholds and periods.
* Arts. 8 and 9: repeal and entry into force.

Not modelled: Art. 4(2) (use of the period to seek solutions), Art. 6 (judicial procedures),
Art. 7 (communication of texts), Art. 10 (addressees).

## Assumptions

* Evaluative facts are inputs: whether a reason is "not related to the individual workers",
  whether a change of contract terms is significant, "in good time", "all relevant
  information", and to which establishment a worker is assigned.
* Each termination carries the date of the employer's declaration of intention to terminate
  (C-188/03 point 1); the reference periods of Art. 1(1)(a) are windows of 30 or 90 consecutive
  calendar days. It suffices to test windows starting on the day of a termination, since any
  window that qualifies can be moved forward to its first counted termination.
* Art. 4(1): the period is computed with Reg. 1182/71 (Art. 3(1) and (2)(a)): it starts on the
  day after notification and ends with its last day; the redundancy may take effect from the
  following day. The other reading (effect allowed on the last day itself) moves the earliest
  date one day earlier; the theorems state the bound `notification + 30 ≤ effect` that holds
  under both. As in the Transfers of Undertakings module, the Art. 3(4) roll to a working day is
  not applied: the period is one during which something may not happen.
* Art. 4(3): without wider powers, an extension is possible only while the initial period is
  shorter than 60 days and brings it to at most 60 days; wider powers allow any length. An
  extension counts only if the employer was informed of it on or before the last day of the
  initial period. A decision either reduces or extends, never both.
* Art. 4(1) sets a minimum: a national initial period of 30 days or more is valid (Art. 5).
* C-188/03 point 2: notice may be given on the day consultation ends and the day of
  notification, or later.
-/

namespace EuLaw.Social.CollectiveRedundancies

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1(1)(a): thresholds -/

/-- Art. 1(1)(a): the Member State chooses option (i), a 30-day reference period with
    size-dependent thresholds, or option (ii), a 90-day period with a flat threshold. -/
inductive ReferencePeriod where
  /-- Art. 1(1)(a)(i). -/
  | thirtyDays
  /-- Art. 1(1)(a)(ii). -/
  | ninetyDays
  deriving DecidableEq, Repr

/-- Art. 1(1)(a)(i) and (ii): length of the reference period in days. -/
def ReferencePeriod.days : ReferencePeriod → Nat
  | .thirtyDays => 30
  | .ninetyDays => 90

/-- Art. 1(1)(a)(i): at least 10 in establishments normally employing more than 20 and less than
    100 workers, at least 10 % in those of at least 100 but less than 300, at least 30 in those
    of 300 or more. Establishments of 20 or fewer are outside option (i). -/
def thresholdI (normallyEmployed counted : Nat) : Bool :=
  if normallyEmployed ≤ 20 then false
  else if normallyEmployed < 100 then decide (10 ≤ counted)
  else if normallyEmployed < 300 then decide (normallyEmployed ≤ 10 * counted)
  else decide (30 ≤ counted)

/-- Art. 1(1)(a)(ii): at least 20, whatever the number of workers normally employed. -/
def thresholdII (_normallyEmployed counted : Nat) : Bool := decide (20 ≤ counted)

/-- Art. 1(1)(a): the threshold under the option chosen by the Member State. -/
def meetsThreshold : ReferencePeriod → Nat → Nat → Bool
  | .thirtyDays, n, c => thresholdI n c
  | .ninetyDays, n, c => thresholdII n c

/-- Art. 1(1)(a)(i): more dismissals never undo a collective redundancy. -/
theorem thresholdI_mono {n c c' : Nat} (h : thresholdI n c = true) (hc : c ≤ c') :
    thresholdI n c' = true := by
  unfold thresholdI at *
  by_cases h1 : n ≤ 20
  · simp [h1] at h
  · by_cases h2 : n < 100
    · simp [h1, h2] at h ⊢; omega
    · by_cases h3 : n < 300
      · simp [h1, h2, h3] at h ⊢; omega
      · simp [h1, h2, h3] at h ⊢; omega

/-- Art. 1(1)(a)(ii): the threshold does not depend on the size of the establishment. -/
theorem thresholdII_size_independent (n n' c : Nat) : thresholdII n c = thresholdII n' c := rfl

/-- Art. 1(1)(a)(ii): more dismissals never undo a collective redundancy. -/
theorem thresholdII_mono {n c c' : Nat} (h : thresholdII n c = true) (hc : c ≤ c') :
    thresholdII n c' = true := by
  simp only [thresholdII, decide_eq_true_eq] at *; omega

/-- Art. 1(1)(a): under either option the threshold is monotone in the dismissals counted. -/
theorem meetsThreshold_mono {p : ReferencePeriod} {n c c' : Nat}
    (h : meetsThreshold p n c = true) (hc : c ≤ c') : meetsThreshold p n c' = true := by
  cases p
  · exact thresholdI_mono h hc
  · exact thresholdII_mono (n := n) h hc

/-- Art. 1(1)(a)(i): an establishment of 20 or fewer workers never reaches option (i). -/
theorem thresholdI_small (n c : Nat) (h : n ≤ 20) : thresholdI n c = false := by
  simp [thresholdI, h]

/-! ## Art. 1(1), second subparagraph: what is counted -/

/-- Art. 1(1): kinds of termination of an employment contract. -/
inductive TerminationKind where
  /-- Art. 1(1)(a): dismissal by the employer for reasons not related to the individual. -/
  | redundancy
  /-- C-422/14 point 3: a significant unilateral change to essential elements of the contract,
      to the worker's detriment and for reasons not related to him, is a redundancy. -/
  | unilateralChange
  /-- Art. 1(1), second subparagraph: other termination on the employer's initiative for reasons
      not related to the individual (assimilated to a redundancy). -/
  | assimilated
  /-- Art. 1(2)(a) and C-392/13 point 2: end of a fixed-term or specific-task contract on its
      expiry or on completion of the task; not counted. Early termination is a `redundancy`. -/
  | fixedTermExpiry
  /-- Art. 1(1)(a): termination for reasons related to the individual worker; not counted. -/
  | individual
  deriving DecidableEq, Repr

/-- Art. 1(1)(a) and C-422/14 points 2 and 3: a redundancy proper (sensu stricto). -/
def TerminationKind.isProper : TerminationKind → Bool
  | .redundancy | .unilateralChange => true
  | _ => false

/-- Art. 1(1)(a) and C-188/03 point 1: one termination, dated by the employer's declaration of
    his intention to terminate, and the establishment to which the worker is assigned
    (C-449/93 point 2, C-80/14). -/
structure Termination where
  /-- Establishment to which the worker is assigned (C-80/14). -/
  establishment : Nat
  /-- Date of the declaration of intention to terminate (C-188/03 point 1). -/
  day : Date
  /-- Kind of termination (Art. 1(1)). -/
  kind : TerminationKind
  deriving Repr

/-- Art. 1(1), second subparagraph, read with C-422/14 point 2: assimilated terminations are
    added only if there are at least five redundancies proper. -/
def countedNat (proper assimilated : Nat) : Nat :=
  if 5 ≤ proper then proper + assimilated else proper

/-- Art. 1(1), second subparagraph: the count is monotone in redundancies proper. -/
theorem countedNat_mono_proper {r r' a : Nat} (h : r ≤ r') : countedNat r a ≤ countedNat r' a := by
  unfold countedNat; split <;> split <;> omega

/-- Art. 1(1), second subparagraph: the count is monotone in assimilated terminations. -/
theorem countedNat_mono_assim {r a a' : Nat} (h : a ≤ a') : countedNat r a ≤ countedNat r a' := by
  unfold countedNat; split <;> omega

/-- Art. 1(1), second subparagraph: below five redundancies proper, assimilated terminations
    count for nothing (C-422/14 point 2). -/
theorem countedNat_below_five {r : Nat} (a : Nat) (h : r < 5) : countedNat r a = r := by
  unfold countedNat; split <;> omega

/-- Art. 1(1)(a) with its second subparagraph: one more redundancy proper never undoes a
    collective redundancy, whatever the option and the size. -/
theorem collective_mono_proper {p : ReferencePeriod} {n r r' a : Nat}
    (h : meetsThreshold p n (countedNat r a) = true) (hr : r ≤ r') :
    meetsThreshold p n (countedNat r' a) = true :=
  meetsThreshold_mono h (countedNat_mono_proper hr)

/-- Helper for Art. 1(1)(a): the termination falls in the window of `len` days from day `start`
    (day numbers). -/
def Termination.inWindow (start len : Nat) (t : Termination) : Bool :=
  decide (start ≤ t.day.toDays) && decide (t.day.toDays < start + len)

/-- Art. 1(1): number of terminations counted in a list, with the five-redundancy proviso. -/
def countList (ts : List Termination) : Nat :=
  countedNat (ts.filter (·.kind.isProper)).length
    (ts.filter (·.kind == .assimilated)).length

/-- Art. 1(1)(a) and C-80/14: terminations of the establishment `e` in the window from `start`. -/
def windowOf (ts : List Termination) (e start len : Nat) : List Termination :=
  ts.filter (fun t => t.establishment == e && t.inWindow start len)

/-- Art. 1(1)(a) and C-80/14: an establishment, a unit to which workers are assigned
    (C-449/93 point 2). -/
structure Establishment where
  /-- Identifier. -/
  id : Nat
  /-- Workers normally employed on contracts of indefinite duration. -/
  permanent : Nat
  /-- Workers normally employed on fixed-term or specific-task contracts, who form part of the
      workers "normally employed" (C-422/14 point 1). -/
  fixedTerm : Nat := 0
  deriving Repr

/-- Art. 1(1)(a) and C-422/14 point 1: workers normally employed, fixed-term ones included. -/
def Establishment.normallyEmployed (e : Establishment) : Nat := e.permanent + e.fixedTerm

/-- Art. 1(1)(a): collective redundancy at establishment `e` in the reference period starting on
    day `start`. -/
def collectiveFrom (p : ReferencePeriod) (ts : List Termination) (e : Establishment)
    (start : Nat) : Bool :=
  meetsThreshold p e.normallyEmployed (countList (windowOf ts e.id start p.days))

/-- Art. 1(1)(a): collective redundancy at establishment `e` in some reference period (windows
    starting on a termination day; see Assumptions). -/
def collectiveAt (p : ReferencePeriod) (ts : List Termination) (e : Establishment) : Bool :=
  ts.any (fun t => collectiveFrom p ts e t.day.toDays)

/-- Art. 1(1)(a) and C-80/14: a collective redundancy at some establishment of the employer. -/
def collective (p : ReferencePeriod) (es : List Establishment) (ts : List Termination) : Bool :=
  es.any (fun e => collectiveAt p ts e)

/-- Art. 1(1)(a) as applied by national legislation rejected in C-392/13 point 1: the undertaking
    as the sole reference unit (all establishments merged into one). -/
def collectiveUndertakingOnly (p : ReferencePeriod) (es : List Establishment)
    (ts : List Termination) : Bool :=
  let n := (es.map Establishment.normallyEmployed).foldr (· + ·) 0
  ts.any (fun t => meetsThreshold p n
    (countList (ts.filter (·.inWindow t.day.toDays p.days))))

/-! ## Art. 1(2): exclusions -/

/-- Art. 1(2)(b): the employer, and whether it is a public administrative body or an
    establishment governed by public law (or an equivalent body). -/
structure Employer where
  /-- Art. 1(2)(b). -/
  publicAdministration : Bool := false
  /-- Establishments (Art. 1(1)(a)). -/
  establishments : List Establishment
  deriving Repr

/-- Art. 1(2)(b): the Directive does not apply to workers of public administrative bodies. -/
def Employer.inScope (em : Employer) : Bool := !em.publicAdministration

/-- Arts. 1(1)(a) and 1(2): the Directive's procedure (Arts. 2 to 4) is triggered. -/
def triggered (p : ReferencePeriod) (em : Employer) (ts : List Termination) : Bool :=
  em.inScope && collective p em.establishments ts

/-! ## Art. 2: information and consultation -/

/-- Art. 2(3)(b)(i) to (vi): the particulars notified in writing. -/
structure Particulars where
  /-- Art. 2(3)(b)(i). -/
  reasons : Bool := true
  /-- Art. 2(3)(b)(ii). -/
  numberAndCategoriesRedundant : Bool := true
  /-- Art. 2(3)(b)(iii). -/
  numberAndCategoriesEmployed : Bool := true
  /-- Art. 2(3)(b)(iv). -/
  period : Bool := true
  /-- Art. 2(3)(b)(v). -/
  selectionCriteria : Bool := true
  /-- Art. 2(3)(b)(vi). -/
  paymentMethod : Bool := true
  deriving Repr

/-- Art. 2(3)(b): all six particulars given to the representatives. -/
def Particulars.complete (q : Particulars) : Bool :=
  q.reasons && q.numberAndCategoriesRedundant && q.numberAndCategoriesEmployed && q.period &&
    q.selectionCriteria && q.paymentMethod

/-- Art. 2(3), second subparagraph: the copy to the authority contains at least points (i) to
    (v). -/
def Particulars.authorityCopy (q : Particulars) : Bool :=
  q.reasons && q.numberAndCategoriesRedundant && q.numberAndCategoriesEmployed && q.period &&
    q.selectionCriteria

/-- Art. 2: the consultation as conducted by the employer. -/
structure Consultation where
  /-- Art. 2(1): begun in good time. -/
  inGoodTime : Bool := true
  /-- Art. 2(1): with a view to reaching an agreement. -/
  withViewToAgreement : Bool := true
  /-- Art. 2(2): covers avoiding or reducing redundancies and mitigating their consequences. -/
  coversAvoidanceAndMitigation : Bool := true
  /-- Art. 2(3)(a): all relevant information supplied. -/
  relevantInformation : Bool := true
  /-- Art. 2(3)(b): written particulars given to the representatives. -/
  writtenParticulars : Particulars := {}
  /-- Art. 2(3), second subparagraph: copy forwarded to the authority. -/
  copyToAuthority : Particulars := {}
  /-- Art. 2(4): the decision was taken by a controlling undertaking. -/
  decidedByController : Bool := false
  /-- Art. 2(4): the controlling undertaking did not pass on the information. -/
  controllerWithheldInformation : Bool := false
  deriving Repr

/-- Art. 2(1) to (3): the employer complied. Art. 2(4): who took the decision, and whether a
    controlling undertaking withheld information, are irrelevant. -/
def Consultation.compliant (c : Consultation) : Bool :=
  c.inGoodTime && c.withViewToAgreement && c.coversAvoidanceAndMitigation &&
    c.relevantInformation && c.writtenParticulars.complete && c.copyToAuthority.authorityCopy

/-- Art. 2(4): the controlling undertaking's failure to inform is no defence. -/
theorem compliant_controller_irrelevant (c : Consultation) (b1 b2 : Bool) :
    ({ c with decidedByController := b1, controllerWithheldInformation := b2 }).compliant =
      c.compliant := rfl

/-! ## Art. 3: notification to the authority -/

/-- Art. 3: the notification of the projected collective redundancies. -/
structure Notification where
  /-- Art. 3(1): date of the written notification. -/
  date : Date
  /-- Art. 3(1), first subparagraph: in writing. -/
  inWriting : Bool := true
  /-- Art. 3(1), fourth subparagraph: all relevant information, in particular reasons, number
      to be made redundant, number normally employed, period, and the consultations. -/
  relevantInformation : Bool := true
  /-- Art. 3(1), third subparagraph: crew of a seagoing vessel. -/
  seagoingCrew : Bool := false
  /-- Art. 3(1), third subparagraph: sent to the authority of the flag State. -/
  toFlagStateAuthority : Bool := false
  /-- Art. 3(2): copy forwarded to the workers' representatives. -/
  copyToRepresentatives : Bool := true
  deriving Repr

/-- Art. 3(1): the notification is compliant; a crew of a seagoing vessel is notified to the
    authority of the flag State. -/
def Notification.compliant (nt : Notification) : Bool :=
  nt.inWriting && nt.relevantInformation && nt.copyToRepresentatives &&
    (!nt.seagoingCrew || nt.toFlagStateAuthority)

/-- Arts. 3 to 5: the national transposition, including its options. -/
structure NationalLaw where
  /-- Art. 1(1)(a): option (i) or (ii). -/
  option : ReferencePeriod
  /-- Art. 4(1): initial waiting period in days (30, or longer under Art. 5). -/
  initialDays : Nat := 30
  /-- Art. 4(1), second subparagraph: the authority may reduce the period. -/
  authorityMayReduce : Bool := false
  /-- Art. 4(3), first subparagraph: the authority may extend the period to 60 days. -/
  authorityMayExtend : Bool := false
  /-- Art. 4(3), second subparagraph: wider powers of extension. -/
  widerExtension : Bool := false
  /-- Art. 4(4): Art. 4 not applied to judicial termination of the activities. -/
  exemptJudicialTermination : Bool := false
  /-- Art. 3(1), second subparagraph: judicial termination notified only on request. -/
  judicialNotifyOnRequest : Bool := false
  deriving Repr

/-- Arts. 4(1) and 5: the initial period is at least 30 days. -/
def NationalLaw.valid (l : NationalLaw) : Bool := decide (30 ≤ l.initialDays)

/-- Art. 3(1), second subparagraph: whether a written notification is required. -/
def notificationRequired (l : NationalLaw) (judicialTermination authorityRequested : Bool) :
    Bool :=
  !(l.judicialNotifyOnRequest && judicialTermination) || authorityRequested

/-! ## Art. 4: waiting period -/

/-- Art. 4(1) and (3): what the authority decided about the period. -/
inductive AuthorityDecision where
  /-- No decision: the initial period runs. -/
  | none
  /-- Art. 4(1), second subparagraph: reduction to the given number of days. -/
  | reduce (days : Nat)
  /-- Art. 4(3): extension to the given number of days, the employer being informed on the
      given date. -/
  | extend (days : Nat) (informedOn : Date)
  deriving Repr

/-- Art. 4(3), third subparagraph: the employer was informed before the initial period expired
    (on or before its last day, Reg. 1182/71 Art. 3(2)(a)). -/
def informedInTime (l : NationalLaw) (notified informed : Date) : Bool :=
  decide (informed.toDays ≤ (Period.days l.initialDays).lastDay notified)

/-- Art. 4(1), (3) and (4): the waiting period in days. -/
def periodDays (l : NationalLaw) (judicialTermination : Bool) (notified : Date) :
    AuthorityDecision → Nat
  | .none => if l.exemptJudicialTermination && judicialTermination then 0 else l.initialDays
  | .reduce r =>
    if l.exemptJudicialTermination && judicialTermination then 0
    else if l.authorityMayReduce then min r l.initialDays else l.initialDays
  | .extend e inf =>
    if l.exemptJudicialTermination && judicialTermination then 0
    else if l.widerExtension && informedInTime l notified inf then max e l.initialDays
    else if l.authorityMayExtend && decide (l.initialDays < 60) && informedInTime l notified inf
    then max (min e 60) l.initialDays
    else l.initialDays

/-- Art. 4(1): the projected redundancies may take effect on `effect` (after the period has run,
    Reg. 1182/71 Art. 3(1) and (2)(a)). -/
def mayTakeEffect (l : NationalLaw) (judicialTermination : Bool) (notified : Date)
    (d : AuthorityDecision) (effect : Date) : Bool :=
  decide ((Period.days (periodDays l judicialTermination notified d)).lastDay notified <
    effect.toDays)

/-- Helper for Art. 4(1): without reduction or the Art. 4(4) exemption, the period is at least
    the initial one. -/
theorem initial_le_periodDays (l : NationalLaw) (j : Bool) (n : Date) (d : AuthorityDecision)
    (hj : (l.exemptJudicialTermination && j) = false) (hd : ∀ r, d ≠ .reduce r) :
    l.initialDays ≤ periodDays l j n d := by
  cases d with
  | none => simp [periodDays, hj]
  | reduce r => exact absurd rfl (hd r)
  | extend e inf =>
    simp only [periodDays, hj, Bool.false_eq_true, ↓reduceIte]
    split
    · omega
    · split <;> omega

/-- Art. 4(1): unless the authority reduced it or Art. 4(4) applies, redundancies never take
    effect before 30 days after notification (bound common to both readings, see Assumptions). -/
theorem effect_not_before_30 (l : NationalLaw) (j : Bool) (n e : Date) (d : AuthorityDecision)
    (hv : l.valid = true) (hj : (l.exemptJudicialTermination && j) = false)
    (hd : ∀ r, d ≠ .reduce r) (h : mayTakeEffect l j n d e = true) :
    n.toDays + 30 ≤ e.toDays := by
  have h1 := initial_le_periodDays l j n d hj hd
  simp only [NationalLaw.valid, decide_eq_true_eq] at hv
  have h2 : (Period.days (periodDays l j n d)).lastDay n < e.toDays := of_decide_eq_true h
  simp only [Period.lastDay] at h2
  omega

/-- Art. 4(1), second subparagraph: a reduction never lengthens the period. -/
theorem reduce_le_initial (l : NationalLaw) (j : Bool) (n : Date) (r : Nat) :
    periodDays l j n (.reduce r) ≤ l.initialDays := by
  simp only [periodDays]; split
  · omega
  · split <;> omega

/-- Art. 4(3), first subparagraph: without wider powers, an extension never goes beyond 60 days
    (or the initial period, if that is longer). -/
theorem extension_le_60 (l : NationalLaw) (j : Bool) (n : Date) (d : AuthorityDecision)
    (hw : l.widerExtension = false) : periodDays l j n d ≤ max l.initialDays 60 := by
  cases d with
  | none => simp only [periodDays]; split <;> omega
  | reduce r => have := reduce_le_initial l j n r; omega
  | extend e inf =>
    simp only [periodDays, hw, Bool.false_and, Bool.false_eq_true, ↓reduceIte]
    split
    · omega
    · split <;> omega

/-- Art. 4(3), third subparagraph: an extension of which the employer was not informed before
    the initial period expired has no effect. -/
theorem late_extension_void (l : NationalLaw) (j : Bool) (n inf : Date) (e : Nat)
    (h : informedInTime l n inf = false) : periodDays l j n (.extend e inf) ≤ l.initialDays := by
  simp only [periodDays, h, Bool.and_false]
  split <;> simp

/-- C-188/03 point 2 (Arts. 2 to 4): notice of dismissal may be given only once consultation has
    ended and the authority has been notified. -/
def noticeMayBeGiven (consultationEnded notified notice : Date) : Bool :=
  decide (consultationEnded.toDays ≤ notice.toDays) && decide (notified.toDays ≤ notice.toDays)

/-! ## Art. 5: more favourable provisions -/

/-- Art. 5: national thresholds are more favourable if they catch every case the Directive
    catches. -/
def MoreFavourableThresholds (f : ReferencePeriod → Nat → Nat → Bool) : Prop :=
  ∀ p n c, meetsThreshold p n c = true → f p n c = true

/-- Art. 5: the Directive's own thresholds are (trivially) admissible. -/
theorem directive_moreFavourable : MoreFavourableThresholds meetsThreshold :=
  fun _ _ _ h => h

/-- Art. 5: a national law counting at least 5 dismissals under option (ii) is more favourable. -/
theorem lower_threshold_moreFavourable :
    MoreFavourableThresholds (fun p n c => match p with
      | .thirtyDays => thresholdI n c
      | .ninetyDays => decide (5 ≤ c)) := by
  intro p n c h
  cases p
  · exact h
  · simp only [meetsThreshold, thresholdII, decide_eq_true_eq] at h
    show decide (5 ≤ c) = true
    simp only [decide_eq_true_eq]; omega

/-! ## Case law: establishment versus undertaking -/

/-- C-80/14 (Woolworths), illustrative facts: three stores of 15 workers, each an establishment
    to which its workers are assigned. -/
def stores : List Establishment := [⟨1, 15, 0⟩, ⟨2, 15, 0⟩, ⟨3, 15, 0⟩]

/-- C-80/14: ten redundancies in each store on the same day. -/
def storeDismissals : List Termination :=
  (List.replicate 10 ⟨1, ⟨2026, 3, 2⟩, .redundancy⟩) ++
    (List.replicate 10 ⟨2, ⟨2026, 3, 2⟩, .redundancy⟩) ++
    (List.replicate 10 ⟨3, ⟨2026, 3, 2⟩, .redundancy⟩)

/-- C-80/14 operative part, point 2: under option (ii), counting per establishment (permitted)
    misses 30 redundancies across the business that the undertaking as a whole would catch.
    This shows the arithmetic gap only; it is not a breach of Art. 1(1)(a)(ii). -/
theorem woolworths_gap :
    collective .ninetyDays stores storeDismissals = false ∧
      collectiveUndertakingOnly .ninetyDays stores storeDismissals = true := by decide

/-- C-392/13 (Rabal Cañas), illustrative facts: an undertaking of 500 workers with one
    establishment of 50 and one of 450. -/
def rabalSites : List Establishment := [⟨1, 50, 0⟩, ⟨2, 450, 0⟩]

/-- C-392/13: ten redundancies at the establishment of 50. -/
def rabalDismissals : List Termination := List.replicate 10 ⟨1, ⟨2026, 3, 2⟩, .redundancy⟩

/-- C-392/13 operative part, point 1: with the undertaking as the sole reference unit, ten
    redundancies at an establishment of 50 are missed under option (i), although they are a
    collective redundancy at that establishment; such legislation is precluded. -/
theorem rabalCanas_undertaking_misses :
    collective .thirtyDays rabalSites rabalDismissals = true ∧
      collectiveUndertakingOnly .thirtyDays rabalSites rabalDismissals = false := by decide

/-! ## Arts. 8 and 9: repeal and entry into force -/

/-- Art. 8(1) and Annex I: the repealed Directives and their transposition deadlines. -/
def repealed : List (String × Date) :=
  [("75/129/EEC", ⟨1977, 2, 19⟩), ("92/56/EEC", ⟨1994, 6, 24⟩)]

/-- OJ L 225, 12.8.1998: date of publication (Art. 9). -/
def published : Date := ⟨1998, 8, 12⟩

/-- Art. 9: entry into force on the 20th day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 9: the Directive entered into force on 1 September 1998. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨1998, 9, 1⟩ := by decide

/-! ## Non-vacuity -/

/-- Art. 1(1)(a)(i) and Art. 4: a witness that the conditions of `effect_not_before_30` can all
    hold, with a valid national law, a collective redundancy and a permitted effect date. -/
theorem nonvacuous :
    ∃ (l : NationalLaw) (n e : Date),
      l.valid = true ∧ triggered l.option ⟨false, rabalSites⟩ rabalDismissals = true ∧
      mayTakeEffect l false n .none e = true :=
  ⟨{ option := .thirtyDays }, ⟨2026, 2, 2⟩, ⟨2026, 3, 5⟩, by decide⟩

/-! ## Wave completion: Arts. 2 to 7 and 10 -/

/-- Art. 2(2): the minimum topics of the consultations. -/
inductive ConsultationTopic where
  | avoidRedundancies | reduceNumber | mitigateBySocialMeasures
  deriving DecidableEq, Repr

def minimumTopics : List ConsultationTopic := [.avoidRedundancies, .reduceNumber, .mitigateBySocialMeasures]

/-- Art. 2(2): consultations cover at least the three minimum topics. -/
def topicsCovered (covered : List ConsultationTopic) : Bool := minimumTopics.all (covered.contains ·)

theorem mitigation_alone_insufficient : topicsCovered [.mitigateBySocialMeasures] = false := by decide

/-- Art. 2(2), second subparagraph: experts are available only if national law so provides. -/
def mayCallExperts (nationalLawProvides : Bool) : Bool := nationalLawProvides

/-- Art. 2(4), second subparagraph: the defence "the controlling undertaking did not give the
    information" is never taken into account. -/
def controllerDefenceAdmissible : Bool := false

/-- Art. 3(1): the authority to which notification is addressed. -/
inductive NotifiedAuthority where
  | competentPublicAuthority
  /-- Third subparagraph (added by Directive 2015/1794): crew of a seagoing vessel. -/
  | flagStateAuthority
  deriving DecidableEq, Repr

def notifiedAuthority (seagoingCrew : Bool) : NotifiedAuthority :=
  if seagoingCrew then .flagStateAuthority else .competentPublicAuthority

/-- Art. 3(1): judicial termination of the establishment may limit notification to the case
    where the authority requests it, if national law so provides. -/
def notificationDue (judicialTermination optionUsed authorityRequests : Bool) : Bool :=
  if judicialTermination && optionUsed then authorityRequests else true

theorem judicial_no_request : notificationDue true true false = false := rfl

/-- Art. 3(1), last subparagraph: the particular items the notification must contain. -/
inductive NotificationItem where
  | reasons | numberRedundant | numberNormallyEmployed | period | consultationInfo
  deriving DecidableEq, Repr

def notificationItems : List NotificationItem :=
  [.reasons, .numberRedundant, .numberNormallyEmployed, .period, .consultationInfo]

def notificationContentOk (items : List NotificationItem) : Bool :=
  notificationItems.all (items.contains ·)

/-- Art. 3(2): the representatives receive a copy and may comment to the authority. -/
def representativesMayComment (copyReceived : Bool) : Bool := copyReceived

/-- Art. 4(2): what the standstill period is used for. -/
def standstillPurpose : String := "the competent public authority seeks solutions to the problems raised"

/-- Art. 4(4): a Member State need not apply Art. 4 to judicial terminations. -/
def art4Applies (judicialTermination optedOut : Bool) : Bool := !(judicialTermination && optedOut)

/-- Art. 5: a national rule may only add protection, never reduce it. -/
def art5Permits (moreFavourableToWorkers : Bool) : Bool := moreFavourableToWorkers

/-- Art. 6: who must have access to judicial or administrative enforcement procedures. -/
inductive Enforcer where
  | representatives | workers
  deriving DecidableEq, Repr

/-- Art. 6: "workers' representatives and/or workers": at least one of them. -/
def art6Ok (available : List Enforcer) : Bool := !available.isEmpty

/-- Art. 7: Member States forward fundamental national provisions, adopted or being adopted. -/
def art7MustForward (fundamental adoptedOrInPreparation : Bool) : Bool :=
  fundamental && adoptedOrInPreparation

/-- Art. 10: addressees. -/
def addressees : String := "the Member States"

end EuLaw.Social.CollectiveRedundancies
