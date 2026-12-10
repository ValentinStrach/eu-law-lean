import EuLawLean.Time.Reg1182_71

/-!
# Directive 2014/60/EU: return of cultural objects unlawfully removed from a Member State

Source: Directive 2014/60/EU of the European Parliament and of the Council of 15 May 2014 on the
return of cultural objects unlawfully removed from the territory of a Member State and amending
Regulation (EU) No 1024/2012 (Recast), OJ L 159, 28.5.2014, p. 1, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32014L0060>).

## Legal status on 10 December 2026

In force (CELLAR `resource_legal_in-force` = 1, end of validity 9999-12-31). It has never been
amended: the only consolidated version is 02014L0060-20140528 (the original text). Two corrigenda:
32014L0060R(01) (OJ L 147, 12.6.2015, p. 24) adds "Text with EEA relevance" to the title and
corrects Art. 17(1): the first Member State report is due by 18 December **2020**, not 2015 as
printed in 2014; 32014L0060R(02) (November 2015) has no English-language datastream (it concerns
other language versions). No proposal to revise the Directive was pending on 10 December 2026;
the Commission's first application report is COM(2021) 705 (period 2015 to 2020).

The Directive recasts Council Directive 93/7/EEC (repealed from 19 December 2015, Art. 20).

## What is modelled

* Arts. 1, 2(1) and 15(1): scope. A "cultural object" is one classified or defined by a Member
  State as among the national treasures of Art. 36 TFEU, before **or after** its removal. The
  requested State may extend the procedure to other objects.
* Art. 2(2): unlawful removal, (a) in breach of the national rules on national treasures or of
  Regulation (EC) No 116/2009, or (b) failure to return after a lawful temporary removal, or
  breach of another condition of that temporary removal.
* Art. 5, first paragraph, points (3) to (6): the six-month window for the requesting State to
  check the object after notification; if the check is not made in time, points (4)
  (preservation) and (5) (interim measures) cease to apply. Arbitration (point (6)) needs the
  formal approval of both the requesting State and the possessor or holder.
* Art. 5, second paragraph, and Art. 7: the central authorities cooperate through the IMI
  module for cultural objects (other means only in addition).
* Art. 6: who is sued (the possessor, failing him the holder) and the two documents that must
  accompany the initiating document.
* Art. 8(1): time limits. Three years from the day the central authority of the requesting
  State became aware of **both** the location of the object and the identity of its possessor
  or holder; in any event 30 years after the unlawful removal; 75 years for objects in public
  collections (Art. 2(8)) and in inventories of ecclesiastical or other religious institutions
  under special protection, unless the requested State sets no limit for them or a bilateral
  agreement sets a longer one.
* Art. 8(2): no proceedings if the removal is no longer unlawful when they are brought.
* Arts. 9 and 14: the court orders return of a cultural object unlawfully removed on or after
  1 January 1993 (Art. 15(2): the requested State may also accept earlier removals).
* Art. 10: fair compensation to a possessor who **proves** due care and attention on
  acquisition (burden of proof on the possessor); a donee or heir is not in a more favourable
  position than the person from whom he acquired; paid by the requesting State on return.
* Arts. 11 and 12: the requesting State bears the costs of implementing the return order and of
  the preservation measures, and may recover them and the compensation from those responsible.
* Arts. 17, 19 and 21: report cycle (Member States every five years from 18 December 2020),
  transposition (18 December 2015) and application (19 December 2015) dates.

## Counting the periods (assumption)

The Art. 8(1) limits are limitation periods of national law, transposed by each Member State.
They are modelled with the calendar rule of Regulation 1182/71 Art. 3(2)(c) (same date `n`
years later, or the last day of the month), which most national laws share, but **without** the
extension of Art. 3(4) to the next working day, which depends on national procedural law.
Proceedings brought on the last day are in time ("not ... more than three years after").
The six-month check of Art. 5(3) is an administrative period between authorities; it is computed
with `Reg1182_71.periodEnd` (including Arts. 3(4) and 3(5)), with the holidays of the requested
State as a parameter.

## Readings

* Art. 8(1) third subparagraph replaces only the 30-year absolute limit; the three-year limit
  from awareness also applies to public collections and ecclesiastical inventories (it is the
  "however" of the second subparagraph, which sets the outer limit "in any event").
* Awareness of the location and awareness of the identity may arise on different days: the
  three years run from the later of the two. Until both are known, the period has not started.
* Art. 10 third paragraph (donation or succession): the possessor "steps into the shoes" of the
  person from whom he acquired: he is compensated only if that person's due care is proved.
* The amount of fair compensation is "according to the circumstances of the case": it is a
  parameter fixed by the court, not computed. Likewise whether due care was proved is the
  court's appraisal of the Art. 10 second paragraph circumstances (`DueCareEvidence` records
  them).

Not modelled: ownership after return (Art. 13: law of the requesting State); civil and criminal
proceedings (Art. 16); the content of national lists of national treasures; Regulation (EC)
No 116/2009 (export licences) itself.
-/

namespace EuLaw.Culture.ReturnOfObjects

open EuLaw.Time

/-! ## Key dates -/

/-- Publication in the Official Journal (OJ L 159, 28.5.2014). -/
def publication : Date := ⟨2014, 5, 28⟩

/-- Art. 21 first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 19(1): transposition deadline for the new provisions. -/
def transpositionDeadline : Date := ⟨2015, 12, 18⟩

/-- Art. 21 second paragraph: the provisions carried over from Directive 93/7/EEC apply from
    19 December 2015; Art. 20: Directive 93/7/EEC is repealed with effect from that date. -/
def applicationDate : Date := ⟨2015, 12, 19⟩

/-- Art. 14: only removals on or after 1 January 1993 are covered. -/
def cutoff : Date := ⟨1993, 1, 1⟩

/-! ## Scope (Arts. 1, 2, 14 and 15) -/

/-- Art. 2(2): how the object left the territory of the requesting State. -/
inductive Removal where
  /-- Art. 2(2)(a): in breach of national rules protecting national treasures. -/
  | breachNationalRules
  /-- Art. 2(2)(a): in breach of Regulation (EC) No 116/2009 (export licence). -/
  | breachReg116_2009
  /-- Art. 2(2)(b): not returned at the end of a lawful temporary removal. -/
  | notReturnedAfterTemporary
  /-- Art. 2(2)(b): breach of another condition of a lawful temporary removal. -/
  | breachTemporaryCondition
  /-- A lawful (definitive or temporary and complied with) removal. -/
  | lawful
  deriving DecidableEq, Repr

/-- Art. 2(2): the removal is unlawful. -/
def Removal.unlawful : Removal → Bool
  | .lawful => false
  | _ => true

/-- The requested State's options under Art. 15 and Art. 8(1) third subparagraph. -/
structure RequestedStateLaw where
  /-- Art. 15(1): applies the arrangements to objects that are not national treasures. -/
  extendsToOtherObjects : Bool := false
  /-- Art. 15(2): applies the arrangements to removals before 1 January 1993. -/
  extendsToPre1993 : Bool := false
  /-- Art. 8(1) third subparagraph: no time limit for public collections and ecclesiastical
      inventories. -/
  noLimitForSpecialObjects : Bool := false
  deriving DecidableEq, Repr

/-- The object and its removal. -/
structure ObjectFacts where
  /-- Art. 2(1): date on which the requesting State classified or defined the object as a
      national treasure, if it did. -/
  classifiedOn : Option Date
  removal : Removal
  removalDate : Date
  /-- Art. 8(1) third subparagraph: part of a public collection (Art. 2(8)) or of an inventory
      of an ecclesiastical or other religious institution under special protection. -/
  specialProtection : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1): a cultural object, classified before or after its removal (the classification
    date is not compared with the removal date). -/
def ObjectFacts.isCulturalObject (o : ObjectFacts) : Bool := o.classifiedOn.isSome

/-- Arts. 1, 14 and 15: the object falls within the return arrangements applied by the
    requested State. -/
def inScope (law : RequestedStateLaw) (o : ObjectFacts) : Bool :=
  (o.isCulturalObject || law.extendsToOtherObjects) && o.removal.unlawful &&
    (decide (cutoff.toDays ≤ o.removalDate.toDays) || law.extendsToPre1993)

/-! ## Search, notification and check (Art. 5) -/

/-- Art. 5(3): the last day (day number) for the requesting State to check that the object is a
    cultural object: six months from the notification under Art. 5(2). -/
def checkDeadline (hol : List Date) (notification : Date) : Nat :=
  Reg1182_71.periodEnd hol notification (.months 6)

/-- Art. 5(3): the duties of points (4) (physical preservation) and (5) (interim measures
    against evasion of the return procedure) still apply on day `today`: either the check was
    made in time, or none has been made yet and the six months have not run out. -/
def measuresApply (hol : List Date) (notification : Date) (check : Option Date)
    (today : Date) : Bool :=
  match check with
  | some c => decide (c.toDays ≤ checkDeadline hol notification)
  | none => decide (today.toDays ≤ checkDeadline hol notification)

/-- Art. 5(6): arbitration under the law of the requested State needs the formal approval of
    the requesting State and of the possessor or holder. -/
def arbitrationAvailable (requestingApproves possessorApproves : Bool) : Bool :=
  requestingApproves && possessorApproves

/-- Communication channels between central authorities. -/
inductive Channel where
  | imi
  | other
  deriving DecidableEq, Repr

/-- Art. 5 second paragraph and Art. 7 third paragraph: the exchange uses the IMI module for
    cultural objects; other means may be used only in addition. -/
def channelsCompliant (cs : List Channel) : Bool := cs.contains .imi

/-! ## Return proceedings (Arts. 6 and 8) -/

/-- Art. 6 first paragraph: proceedings are brought against the possessor or, failing him, the
    holder. -/
def defendant {α : Type} (possessor holder : Option α) : Option α :=
  match possessor with
  | some p => some p
  | none => holder

/-- Art. 6 second paragraph: the documents accompanying the initiating document. -/
structure Filing where
  /-- (a) a document describing the object and stating that it is a cultural object. -/
  descriptionDocument : Bool
  /-- (b) a declaration of the requesting State's authorities that it was unlawfully removed. -/
  unlawfulRemovalDeclaration : Bool
  /-- The day the proceedings are brought. -/
  date : Date
  deriving DecidableEq, Repr

/-- Art. 6 second paragraph: the proceedings may be brought (formal admissibility). -/
def Filing.documented (f : Filing) : Bool :=
  f.descriptionDocument && f.unlawfulRemovalDeclaration

/-- Art. 8(1) first subparagraph: awareness of the central authority of the requesting State.
    `none` while it is not yet aware. -/
structure Awareness where
  location : Option Date
  identity : Option Date
  deriving DecidableEq, Repr

/-- The day from which the three years run: the later of the two awareness days, once both are
    known. -/
def Awareness.start (a : Awareness) : Option Date :=
  match a.location, a.identity with
  | some l, some i => some (if l.toDays ≤ i.toDays then i else l)
  | _, _ => none

/-- Art. 8(1) first subparagraph: last day (day number) to bring proceedings, three years from
    awareness; `none` while the period has not started. -/
def relativeDeadline (a : Awareness) : Option Nat :=
  a.start.map fun s => (s.addMonths 36).toDays

/-- Art. 8(1) second and third subparagraphs: the absolute limit in years, `none` for no limit.
    30 years in general; for specially protected objects 75 years, or no limit where the
    requested State has none, or a longer bilateral period. -/
def absoluteLimitYears (law : RequestedStateLaw) (o : ObjectFacts) (bilateral : Option Nat) :
    Option Nat :=
  if o.specialProtection then
    if law.noLimitForSpecialObjects then none
    else match bilateral with
      | some n => some (max n 75)
      | none => some 75
  else some 30

/-- Last day (day number) of the absolute limit, `none` if there is no limit. -/
def absoluteDeadline (law : RequestedStateLaw) (o : ObjectFacts) (bilateral : Option Nat) :
    Option Nat :=
  (absoluteLimitYears law o bilateral).map fun n => (o.removalDate.addMonths (12 * n)).toDays

/-- A filing on day number `d` respects a deadline (`none`: no deadline). -/
def within (d : Nat) : Option Nat → Bool
  | some e => decide (d ≤ e)
  | none => true

/-- Art. 8(1): the proceedings are brought in time. -/
def timely (law : RequestedStateLaw) (o : ObjectFacts) (bilateral : Option Nat) (a : Awareness)
    (filing : Date) : Bool :=
  within filing.toDays (relativeDeadline a) &&
    within filing.toDays (absoluteDeadline law o bilateral)

/-- A complete return case before the court of the requested State. -/
structure Case where
  law : RequestedStateLaw := {}
  object : ObjectFacts
  /-- A bilateral agreement period for specially protected objects, in years. -/
  bilateral : Option Nat := none
  awareness : Awareness
  filing : Filing
  /-- Art. 8(2): the removal is still unlawful when the proceedings are brought (the requesting
      State has not since authorised it or declassified the object). -/
  stillUnlawfulAtFiling : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 6 and 8: the proceedings may be brought. -/
def Case.admissible (c : Case) : Bool :=
  c.filing.documented && c.stillUnlawfulAtFiling &&
    timely c.law c.object c.bilateral c.awareness c.filing.date

/-- Art. 9: the court orders return of an object within scope (Arts. 2(1), 2(2), 14, 15) in
    admissible proceedings (Art. 8). -/
def Case.returnOrdered (c : Case) : Bool := c.admissible && inScope c.law c.object

/-! ## Compensation and costs (Arts. 10 to 12) -/

/-- Art. 10 second paragraph: circumstances the court considers when deciding whether due care
    was exercised. Recorded only: the assessment is global and is the court's. -/
structure DueCareEvidence where
  provenanceDocumented : Bool
  exportAuthorisationsChecked : Bool
  characterOfParties : String
  pricePaid : Nat
  stolenRegisterConsulted : Bool
  otherReasonableSteps : Bool
  deriving DecidableEq, Repr

/-- Art. 10 third paragraph: how the possessor acquired the object. -/
inductive Acquisition where
  /-- Purchase or any other acquisition for value. -/
  | forValue
  /-- Donation or succession; whether the due care of the person from whom the object was
      acquired is proved. -/
  | donationOrSuccession (predecessorDueCareProved : Bool)
  deriving DecidableEq, Repr

/-- The possessor's position on compensation. -/
structure Possessor where
  acquisition : Acquisition
  /-- Art. 10 first paragraph: the possessor has **demonstrated** due care and attention in
      acquiring the object (the burden of proof is his). -/
  dueCareProved : Bool
  evidence : Option DueCareEvidence := none
  deriving DecidableEq, Repr

/-- Art. 10 first and third paragraphs: the possessor is entitled to fair compensation. -/
def Possessor.entitled (p : Possessor) : Bool :=
  match p.acquisition with
  | .forValue => p.dueCareProved
  | .donationOrSuccession pred => pred

/-- Art. 10: fair compensation, fixed by the court (`fair`), is awarded only if return is
    ordered and the possessor is entitled. -/
def compensation (c : Case) (p : Possessor) (fair : Nat) : Nat :=
  if c.returnOrdered && p.entitled then fair else 0

/-- Arts. 10 fourth paragraph and 11: what the requesting State pays: the compensation (on
    return), the expenses of implementing the return order and the costs of the preservation
    measures of Art. 5(4). Art. 12: it may recover all of these from the persons responsible for
    the unlawful removal. -/
def requestingStateOutlay (compensationPaid implementationExpenses preservationCosts : Nat) :
    Nat :=
  compensationPaid + implementationExpenses + preservationCosts

/-! ## Reports (Art. 17) -/

/-- Art. 17(1) as corrected (OJ L 147, 12.6.2015): the `k`-th Member State report (from 0) is
    due by 18 December of 2020 + 5k. -/
def memberStateReportDue (k : Nat) : Date := ⟨2020 + 5 * k, 12, 18⟩

/-- The first Member State report due on or after `d`. -/
def nextReportDue (d : Date) : Date :=
  let y0 := if d.month * 100 + d.day ≤ 1218 then d.year else d.year + 1
  memberStateReportDue ((y0 - 2020 + 4) / 5)

/-! ## Theorems -/

/-- Art. 2(1): an object classified as a national treasure only after its removal is still a
    cultural object. -/
theorem classified_after_removal (o : ObjectFacts) (c : Date) (h : o.classifiedOn = some c) :
    o.isCulturalObject = true := by
  simp [ObjectFacts.isCulturalObject, h]

/-- Art. 2(2): a lawful removal is never within the return arrangements. -/
theorem lawful_not_inScope (law : RequestedStateLaw) (o : ObjectFacts)
    (h : o.removal = .lawful) : inScope law o = false := by
  simp [inScope, h, Removal.unlawful]

/-- Art. 14: without the Art. 15(2) option, a removal before 1 January 1993 is out of scope. -/
theorem pre1993_not_inScope (law : RequestedStateLaw) (o : ObjectFacts)
    (hl : law.extendsToPre1993 = false) (h : o.removalDate.toDays < cutoff.toDays) :
    inScope law o = false := by
  have : ¬ cutoff.toDays ≤ o.removalDate.toDays := Nat.not_le.mpr h
  simp [inScope, hl, this]

/-- Art. 5(3): once the six months have run out without a check, the preservation and interim
    measures cease to apply. -/
theorem measures_cease (hol : List Date) (n t : Date)
    (h : checkDeadline hol n < t.toDays) : measuresApply hol n none t = false := by
  simp [measuresApply, Nat.not_le.mpr h]

/-- Art. 5(3): a check made in time keeps the measures applicable whatever the day. -/
theorem measures_after_timely_check (hol : List Date) (n c t : Date)
    (h : c.toDays ≤ checkDeadline hol n) : measuresApply hol n (some c) t = true := by
  simp [measuresApply, h]

/-- Art. 5(3) and Reg. 1182/71 Art. 3(4): the check deadline is never a Saturday, Sunday or
    holiday. -/
theorem checkDeadline_working (hol : List Date) (n : Date) :
    Reg1182_71.isWorkingDay hol (checkDeadline hol n) = true :=
  Reg1182_71.periodEnd_isWorking hol n _

/-- Art. 5(6): arbitration is impossible without the possessor's approval. -/
theorem no_arbitration_without_possessor (r : Bool) :
    arbitrationAvailable r false = false := by
  simp [arbitrationAvailable]

/-- Art. 6: the holder is sued only if there is no possessor. -/
theorem defendant_holder {α : Type} (h : Option α) : defendant none h = h := rfl

/-- Arts. 5 and 7: an exchange without the IMI does not comply, even with other means. -/
theorem other_only_not_compliant : channelsCompliant [.other] = false := by decide

/-- Art. 8(1): the three years start only when both location and identity are known. -/
theorem no_start_without_identity (l : Date) :
    (Awareness.mk (some l) none).start = none := rfl

/-- Art. 8(1): the three years run from the later awareness day. -/
theorem start_later (l i : Date) (h : l.toDays ≤ i.toDays) :
    (Awareness.mk (some l) (some i)).start = some i := by
  simp [Awareness.start, h]

/-- Deadlines are downward closed: a filing in time stays in time if brought earlier. -/
theorem within_antitone {d d' : Nat} (h : d' ≤ d) (e : Option Nat) (hw : within d e = true) :
    within d' e = true := by
  cases e with
  | none => rfl
  | some e => simp [within] at *; omega

/-- Art. 8(1): bringing the proceedings earlier never makes them late. -/
theorem timely_antitone (law : RequestedStateLaw) (o : ObjectFacts) (b : Option Nat)
    (a : Awareness) {f f' : Date} (h : f'.toDays ≤ f.toDays)
    (ht : timely law o b a f = true) : timely law o b a f' = true := by
  simp only [timely, Bool.and_eq_true] at *
  exact ⟨within_antitone h _ ht.1, within_antitone h _ ht.2⟩

/-- Art. 8(1): ordinary objects have a 30-year absolute limit, whatever the bilateral
    agreements or the requested State's rules for specially protected objects. -/
theorem ordinary_limit (law : RequestedStateLaw) (o : ObjectFacts) (b : Option Nat)
    (h : o.specialProtection = false) : absoluteLimitYears law o b = some 30 := by
  simp [absoluteLimitYears, h]

/-- Art. 8(1) third subparagraph: for specially protected objects the limit is at least 75
    years (or there is none). -/
theorem special_limit_ge_75 (law : RequestedStateLaw) (o : ObjectFacts) (b : Option Nat)
    (h : o.specialProtection = true) (n : Nat) (hn : absoluteLimitYears law o b = some n) :
    75 ≤ n := by
  unfold absoluteLimitYears at hn
  simp only [h, ↓reduceIte] at hn
  split at hn
  · cases hn
  · split at hn <;> (cases hn; omega)

/-- A bilateral agreement can only lengthen, never shorten, the 75-year limit. -/
theorem bilateral_never_shortens (law : RequestedStateLaw) (o : ObjectFacts) (n : Nat)
    (h : o.specialProtection = true) (hl : law.noLimitForSpecialObjects = false) :
    absoluteLimitYears law o (some n) = some (max n 75) := by
  simp [absoluteLimitYears, h, hl]

private theorem addMonths_key_mono_n (d : Date) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).key ≤ (d.addMonths b).key := by
  by_cases hab : a = b
  · subst hab; exact Nat.le_refl _
  · have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + a) / 12)
      ((d.year * 12 + (d.month - 1) + a) % 12 + 1)
    have h2 := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + a) / 12)
      ((d.year * 12 + (d.month - 1) + a) % 12 + 1))
    simp only [Date.addMonths, Date.key]
    generalize min d.day (daysInMonth ((d.year * 12 + (d.month - 1) + a) / 12)
      ((d.year * 12 + (d.month - 1) + a) % 12 + 1)) = x at *
    generalize min d.day (daysInMonth ((d.year * 12 + (d.month - 1) + b) / 12)
      ((d.year * 12 + (d.month - 1) + b) % 12 + 1)) = y
    omega

/-- More months from the same valid date never give an earlier day. -/
theorem addMonths_mono_n {d : Date} (hd : d.Valid) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).toDays ≤ (d.addMonths b).toDays :=
  Date.toDays_le_of_key_le (Date.addMonths_valid hd a) (Date.addMonths_valid hd b)
    (addMonths_key_mono_n d h)

/-- Art. 8(1): a filing in time for an ordinary object is in time for the same object if it is
    specially protected (public collection or ecclesiastical inventory): the special regime is
    never less favourable to the requesting State. -/
theorem special_never_worse (law : RequestedStateLaw) (o : ObjectFacts) (b : Option Nat)
    (a : Awareness) (f : Date) (hv : o.removalDate.Valid)
    (ht : timely law o b a f = true) :
    timely law { o with specialProtection := true } b a f = true := by
  cases hs : o.specialProtection
  · -- ordinary object: its deadline is 30 years; the special one is later or absent
    simp only [timely, Bool.and_eq_true] at *
    refine ⟨ht.1, ?_⟩
    have h2 := ht.2
    simp only [absoluteDeadline, absoluteLimitYears, hs, Bool.false_eq_true, ↓reduceIte,
      Option.map, within, decide_eq_true_eq] at h2
    simp only [absoluteDeadline, absoluteLimitYears, ↓reduceIte]
    split
    · rfl
    · split
      · next n _ =>
        simp only [Option.map, within, decide_eq_true_eq]
        exact Nat.le_trans h2 (addMonths_mono_n hv (by omega))
      · simp only [Option.map, within, decide_eq_true_eq]
        exact Nat.le_trans h2 (addMonths_mono_n hv (by omega))
  · have : ({ o with specialProtection := true } : ObjectFacts) = o := by
      cases o; simp_all
    rw [this]; exact ht

/-- Art. 8(1): the three-year limit is not enough: a case discovered and brought quickly is
    still barred after 30 years (ordinary object removed in 1994, found in 2025). -/
theorem relative_not_sufficient :
    timely {} ⟨some ⟨1994, 3, 1⟩, .breachNationalRules, ⟨1994, 3, 1⟩, false⟩ none
      ⟨some ⟨2025, 1, 10⟩, some ⟨2025, 1, 10⟩⟩ ⟨2025, 6, 1⟩ = false := by decide

/-- Art. 8(1): and the absolute limit is not enough either: three years after awareness the
    claim is barred even if the removal is recent. -/
theorem absolute_not_sufficient :
    timely {} ⟨some ⟨2018, 3, 1⟩, .breachNationalRules, ⟨2018, 3, 1⟩, false⟩ none
      ⟨some ⟨2019, 1, 10⟩, some ⟨2019, 1, 10⟩⟩ ⟨2022, 1, 11⟩ = false := by decide

/-- Art. 8(2): if the removal is no longer unlawful when proceedings are brought, no return is
    ordered. -/
theorem no_return_if_no_longer_unlawful (c : Case) (h : c.stillUnlawfulAtFiling = false) :
    c.returnOrdered = false := by
  simp [Case.returnOrdered, Case.admissible, h]

/-- Art. 6: without the two accompanying documents, no return is ordered. -/
theorem no_return_without_documents (c : Case) (h : c.filing.documented = false) :
    c.returnOrdered = false := by
  simp [Case.returnOrdered, Case.admissible, h]

/-- Art. 10: compensation is paid only where return is ordered. -/
theorem compensation_requires_return (c : Case) (p : Possessor) (fair : Nat)
    (h : c.returnOrdered = false) : compensation c p fair = 0 := by
  simp [compensation, h]

/-- Art. 10 first paragraph (burden of proof): a purchaser who does not prove due care gets
    nothing, whatever his actual diligence or the evidence on file. -/
theorem no_compensation_without_proof (c : Case) (p : Possessor) (fair : Nat)
    (ha : p.acquisition = .forValue) (h : p.dueCareProved = false) :
    compensation c p fair = 0 := by
  simp [compensation, Possessor.entitled, ha, h]

/-- Art. 10 third paragraph: a donee or heir is not better off than his predecessor: if the
    predecessor's due care is not proved, he gets nothing, even if his own conduct was
    impeccable. -/
theorem heir_not_better_off (c : Case) (p : Possessor) (fair : Nat)
    (ha : p.acquisition = .donationOrSuccession false) : compensation c p fair = 0 := by
  simp [compensation, Possessor.entitled, ha]

/-- Art. 10: compensation never exceeds the fair amount fixed by the court. -/
theorem compensation_le_fair (c : Case) (p : Possessor) (fair : Nat) :
    compensation c p fair ≤ fair := by
  unfold compensation; split <;> omega

/-- Arts. 10 and 11: the requesting State's outlay is at least the compensation and at least
    the return expenses. -/
theorem outlay_ge (comp exp pres : Nat) :
    comp ≤ requestingStateOutlay comp exp pres ∧ exp ≤ requestingStateOutlay comp exp pres := by
  unfold requestingStateOutlay; omega

/-- Art. 17(1): report years are 2020, 2025, 2030, ... -/
theorem report_year_mod (k : Nat) : (memberStateReportDue k).year % 5 = 0 := by
  show (2020 + 5 * k) % 5 = 0
  omega

/-- Art. 17(1): the next report due on or after a valid day is indeed not before it. -/
theorem nextReportDue_not_before (d : Date) (hd : d.Valid) :
    d.key ≤ (nextReportDue d).key := by
  obtain ⟨_, _, h3, _, h5⟩ := hd
  have := daysInMonth_le d.year d.month
  simp only [nextReportDue, memberStateReportDue, Date.key]
  split <;> omega

end EuLaw.Culture.ReturnOfObjects
