import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.CriminalProcedure.PresumptionOfInnocence

/-!
# Directive 2002/90/EC: facilitation of unauthorised entry, transit and residence

Source: Council Directive 2002/90/EC of 28 November 2002 defining the facilitation of
unauthorised entry, transit and residence, OJ L 328, 5.12.2002, p. 17, ELI
<http://data.europa.eu/eli/dir/2002/90/oj>, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32002L0090>). Version used: the original text
`32002L0090`. CELLAR records no amending act and no corrigendum, and no consolidated version:
the Directive has not been amended or replaced and its seven articles are in force.

The accompanying Council Framework Decision 2002/946/JHA (penalties, liability of legal persons,
jurisdiction; recital 3) was not read on CELLAR in this run and is not modelled. Pending
proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1(1)(a): any person who intentionally assists a person who is not a national of a Member
  State to enter, or transit across, the territory of a Member State in breach of the laws of
  the State concerned on the entry or transit of aliens. No financial gain is required.
* Art. 1(1)(b): any person who, for financial gain, intentionally assists a person who is not a
  national of a Member State to reside within the territory of a Member State in breach of the
  laws of the State concerned on the residence of aliens.
* Art. 1(2): any Member State may decide not to impose sanctions on the behaviour of
  paragraph 1(a), by applying its national law and practice, where the aim of the behaviour is to
  provide humanitarian assistance to the person concerned. The option is limited to 1(a).
* Art. 2: the sanctions also apply to the instigator of, the accomplice in, and the person who
  attempts to commit an infringement of Art. 1(1)(a) or (b).
* Art. 3: effective, proportionate and dissuasive sanctions for the infringements of Arts. 1
  and 2.
* Art. 4(1): national measures in force before 5 December 2004, with a reference to the
  Directive; Art. 4(2): communication of the main provisions and a correlation table.
* Art. 5: Art. 27(1) of the 1990 Schengen Convention repealed as from 5 December 2004, or from
  the date of implementation for a Member State implementing earlier.
* Art. 6: entry into force on the day of publication, 5 December 2002 (OJ L 328 of that day).
* Art. 7 with recitals 7 and 8: addressed to the Member States; Ireland (and the United Kingdom)
  take part; Denmark is not bound.

## Case law (operative parts read in this run)

* C-460/23 Kinsa (3 June 2025): the conduct of a person who, in breach of the rules on the
  movement of persons across borders, brings into a Member State third-country national minors
  accompanying him or her, over whom he or she exercises actual care, falls outside Art. 1(1)(a),
  and Art. 1(1)(a) read with Arts. 7, 24 and 52(1) of the Charter precludes national legislation
  criminalising it.
* C-218/15 Paoletti (6 October 2016): the accession of a State to the Union does not preclude
  another Member State imposing a criminal penalty on persons who, before the accession,
  facilitated illegal immigration of nationals of the first State.
* C-83/12 Vo (10 April 2012): Arts. 21 and 34 of the Visa Code do not preclude national
  provisions treating as an offence the assistance to third-country nationals holding visas
  obtained fraudulently, without prior annulment of those visas.
* C-48/06 Commission v Luxembourg (7 December 2006): failure to transpose within the period.

## Assumptions

* "Breach of the laws of the State concerned", "intentionally" and "humanitarian assistance" are
  assessed under national law: they are Boolean inputs.
* An act is either assistance to entry or transit, or assistance to residence (`Conduct`), so the
  two offences are exclusive for one act; a course of conduct covering both is two acts.
* Art. 1(2) is an option of the Member State (`NationalChoice`); when exercised, the humanitarian
  aim of the actual behaviour removes the duty to sanction it. The option is read as carrying over
  to instigation, complicity and attempt relating to behaviour under 1(a), because Art. 2 extends
  "the sanctions referred to in Article 1", which are limited by Art. 1(2).
* For an attempt, the facts describe the intended infringement; Art. 2 adds no further element.
* The Kinsa exclusion is applied to Art. 1(1)(a) only, as in the ruling.
* "Before 5 December 2004" (Art. 4(1)) is strict: 4 December 2004 is the last day.
* Whether the assisted person is a national of a Member State is assessed on the date of the
  conduct (Paoletti); a later accession of the person's State does not matter.
* Denmark's decision under Art. 5 of the Protocol on its position (recital 8) and the position of
  Iceland and Norway (recital 6) are not modelled.
-/

namespace EuLaw.CriminalProcedure.Facilitation

open EuLaw.Time
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)

/-! ## Dates and addressees (Arts. 4 to 7) -/

/-- Art. 6: publication in OJ L 328 of 5 December 2002. -/
def publication : Date := ⟨2002, 12, 5⟩

/-- Art. 6: the Directive enters into force on the day of its publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication (some .dayOfPublication)

/-- Art. 4(1) and Art. 5: the date before which the national measures must be in force, and from
    which Art. 27(1) of the Schengen Convention is repealed. -/
def transpositionLimit : Date := ⟨2004, 12, 5⟩

/-- Art. 4(1): national measures brought into force on `d` are in time if `d` is before
    5 December 2004. -/
def transposedInTime (d : Date) : Bool := decide (d.toDays < transpositionLimit.toDays)

/-- Art. 4: what a Member State did to transpose: date of entry into force of its measures (if
    any), reference to the Directive, communication with a correlation table. -/
structure Transposition where
  /-- Art. 4(1): date on which the national measures entered into force, if they did. -/
  inForce : Option Date
  /-- Art. 4(1), second subparagraph: the measures refer to the Directive. -/
  reference : Bool
  /-- Art. 4(2): main provisions and correlation table communicated to the Commission. -/
  communicated : Bool
  deriving Repr

/-- Art. 4: transposition complies with the Directive. -/
def Transposition.compliant (t : Transposition) : Bool :=
  match t.inForce with
  | none => false
  | some d => transposedInTime d && t.reference && t.communicated

/-- Art. 5: Art. 27(1) of the 1990 Schengen Convention still applies to a Member State on `d`,
    given the date `implemented` on which it implemented the Directive (if any). It ceases from
    5 December 2004, or from the earlier date of implementation. -/
def schengenArt27Applies (implemented : Option Date) (d : Date) : Bool :=
  match implemented with
  | none => decide (d.toDays < transpositionLimit.toDays)
  | some i => decide (d.toDays < i.toDays) && decide (d.toDays < transpositionLimit.toDays)

/-- Recitals 7 and 8, Art. 7: Member States bound by the Directive. Ireland takes part; Denmark
    is not bound. -/
def bound : State → Bool
  | .denmark => false
  | .ireland => true
  | .otherMemberState => true

/-! ## Art. 1: the two infringements -/

/-- Art. 1(1): what the assistance is directed at. -/
inductive Conduct where
  /-- Art. 1(1)(a): entry into, or transit across, the territory of a Member State. -/
  | entryOrTransit
  /-- Art. 1(1)(b): residence within the territory of a Member State. -/
  | residence
  deriving DecidableEq, Repr

/-- Art. 1(1): the two infringements defined by the Directive. -/
inductive Infringement where
  /-- Art. 1(1)(a): facilitation of unauthorised entry or transit. -/
  | entryOrTransit
  /-- Art. 1(1)(b): facilitation of unauthorised residence for financial gain. -/
  | residence
  deriving DecidableEq, Repr

/-- Art. 1(1): the facts of one act of assistance, as found under national law. -/
structure Facts where
  /-- Art. 1(1): what the assistance is directed at. -/
  conduct : Conduct
  /-- Art. 1(1): the person assists another person. -/
  assists : Bool
  /-- Art. 1(1): the assisted person is not a national of a Member State (on the date of the
      conduct; see `nonNationalAt`). -/
  assistedIsNonNational : Bool
  /-- Art. 1(1): the assistance is intentional. -/
  intentional : Bool
  /-- Art. 1(1): the entry, transit (a) or residence (b) is in breach of the laws of the State
      concerned on aliens. -/
  inBreachOfNationalLaw : Bool
  /-- Art. 1(1)(b): the assistance is for financial gain. -/
  financialGain : Bool
  /-- Art. 1(2): the aim of the behaviour is to provide humanitarian assistance. -/
  humanitarianAim : Bool
  /-- Art. 1(1)(a) as interpreted in C-460/23 Kinsa: the person brings in third-country national
      minors who accompany him or her and over whom he or she exercises actual care. -/
  carerOfAccompanyingMinors : Bool
  deriving Repr

/-- Art. 1(1)(a): facilitation of unauthorised entry or transit (financial gain irrelevant),
    outside which falls the conduct described in C-460/23 Kinsa. -/
def art1_1a (f : Facts) : Bool :=
  f.conduct == .entryOrTransit && f.assists && f.assistedIsNonNational && f.intentional &&
    f.inBreachOfNationalLaw && !f.carerOfAccompanyingMinors

/-- Art. 1(1)(b): facilitation of unauthorised residence, for financial gain. -/
def art1_1b (f : Facts) : Bool :=
  f.conduct == .residence && f.financialGain && f.assists && f.assistedIsNonNational &&
    f.intentional && f.inBreachOfNationalLaw

/-- Art. 1(1): the infringement constituted by the facts, if any. -/
def infringement (f : Facts) : Option Infringement :=
  if art1_1a f then some .entryOrTransit
  else if art1_1b f then some .residence
  else none

/-- Art. 1(2): whether the Member State has decided not to sanction humanitarian assistance under
    paragraph 1(a). -/
structure NationalChoice where
  /-- Art. 1(2): the humanitarian exception is used in national law and practice. -/
  humanitarianException : Bool
  deriving Repr

/-- Art. 1(2): the humanitarian exception is available for the facts: they constitute the
    infringement of 1(a) and the aim is humanitarian assistance. -/
def humanitarianExceptionAvailable (f : Facts) : Bool :=
  art1_1a f && f.humanitarianAim

/-- Art. 1(2): the Member State may leave the behaviour unsanctioned. -/
def exempted (c : NationalChoice) (f : Facts) : Bool :=
  c.humanitarianException && humanitarianExceptionAvailable f

/-- Arts. 1 and 3: the Member State must sanction the behaviour. -/
def sanctionRequired (c : NationalChoice) (f : Facts) : Bool :=
  (art1_1a f && !exempted c f) || art1_1b f

/-- Art. 1(1)(a) read with Arts. 7, 24 and 52(1) of the Charter, C-460/23 Kinsa: national
    legislation may not criminalise the entry of accompanying minors in the actual care of the
    person. -/
def criminalisationPrecluded (f : Facts) : Bool :=
  f.conduct == .entryOrTransit && f.carerOfAccompanyingMinors

/-- Art. 1(1), C-218/15 Paoletti: the assisted person is not a national of a Member State on the
    date of the conduct, given the accession date of the State of nationality (`none` if it has
    not acceded). -/
def nonNationalAt (accession : Option Date) (conduct : Date) : Bool :=
  match accession with
  | none => true
  | some a => decide (conduct.toDays < a.toDays)

/-! ## Art. 2: instigation, participation and attempt -/

/-- Art. 2: the role of a person in an infringement of Art. 1(1)(a) or (b). -/
inductive Role where
  /-- Art. 1(1): the person who assists. -/
  | perpetrator
  /-- Art. 2(a): the instigator. -/
  | instigator
  /-- Art. 2(b): an accomplice. -/
  | accomplice
  /-- Art. 2(c): a person who attempts to commit the infringement. -/
  | attempt
  deriving DecidableEq, Repr

/-- Art. 2: every role to which the sanctions apply. -/
def roles : List Role := [.perpetrator, .instigator, .accomplice, .attempt]

/-- Art. 2: the sanctions of Art. 1 apply to every role; for an attempt, `f` describes the
    intended infringement. -/
def liable (c : NationalChoice) (_r : Role) (f : Facts) : Bool := sanctionRequired c f

/-! ## Art. 3: sanctions -/

/-- Art. 3: assessment of the national sanctions. -/
structure Sanctions where
  /-- Art. 3: effective. -/
  effective : Bool
  /-- Art. 3: proportionate. -/
  proportionate : Bool
  /-- Art. 3: dissuasive. -/
  dissuasive : Bool
  deriving Repr

/-- Art. 3: the sanctions are effective, proportionate and dissuasive. -/
def Sanctions.compliant (s : Sanctions) : Bool :=
  s.effective && s.proportionate && s.dissuasive

/-! ## Theorems -/

/-- Art. 6: the Directive entered into force on 5 December 2002, the day of publication. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2002, 12, 5⟩ := rfl

/-- Arts. 4 and 6: entry into force precedes the transposition limit by two years. -/
theorem entryIntoForce_before_transposition : entryIntoForce < transpositionLimit := by
  decide

/-- Art. 1(2): the humanitarian exception is never available for the residence offence of
    Art. 1(1)(b), nor for any assistance to residence. -/
theorem humanitarian_never_for_residence (f : Facts) (h : f.conduct = .residence) :
    humanitarianExceptionAvailable f = false := by
  simp [humanitarianExceptionAvailable, art1_1a, h]

/-- Art. 1(2): for assistance to residence, the duty to sanction is exactly Art. 1(1)(b), whatever
    the national choice and the humanitarian aim. -/
theorem residence_sanction_ignores_exception (c : NationalChoice) (f : Facts)
    (h : f.conduct = .residence) : sanctionRequired c f = art1_1b f := by
  simp [sanctionRequired, art1_1a, h]

/-- Art. 1(1)(b): the residence offence needs financial gain. -/
theorem residence_needs_financial_gain (f : Facts) (h : art1_1b f = true) :
    f.financialGain = true := by
  simp only [art1_1b, Bool.and_eq_true] at h
  exact h.1.1.1.1.2

/-- Art. 1(1): assistance to residence without financial gain need not be sanctioned. -/
theorem residence_without_gain_not_required (c : NationalChoice) (f : Facts)
    (h1 : f.conduct = .residence) (h2 : f.financialGain = false) :
    sanctionRequired c f = false := by
  simp [sanctionRequired, art1_1a, art1_1b, h1, h2]

/-- Art. 1(1)(a): the entry offence needs no financial gain (witness). -/
theorem entry_without_gain :
    ∃ f : Facts, art1_1a f = true ∧ f.financialGain = false :=
  ⟨⟨.entryOrTransit, true, true, true, true, false, false, false⟩, rfl, rfl⟩

/-- Art. 1(1): one act constitutes at most one of the two infringements. -/
theorem offences_exclusive (f : Facts) : ¬ (art1_1a f = true ∧ art1_1b f = true) := by
  intro ⟨ha, hb⟩
  cases hc : f.conduct <;> simp_all [art1_1a, art1_1b]

/-- Art. 1(1): every infringement requires intention. -/
theorem infringement_needs_intention (f : Facts) (i : Infringement)
    (h : infringement f = some i) : f.intentional = true := by
  unfold infringement at h
  by_cases ha : art1_1a f = true
  · simp only [art1_1a, Bool.and_eq_true] at ha
    exact ha.1.1.2
  · by_cases hb : art1_1b f = true
    · simp only [art1_1b, Bool.and_eq_true] at hb
      exact hb.1.2
    · simp [ha, hb] at h

/-- Art. 1(2): using the exception can only reduce what must be sanctioned. -/
theorem exception_only_reduces (c : NationalChoice) (f : Facts)
    (h : sanctionRequired c f = true) : sanctionRequired ⟨false⟩ f = true := by
  cases ha : art1_1a f <;> cases hb : art1_1b f <;>
    simp_all [sanctionRequired, exempted]

/-- Art. 1(2): without the exception in national law, the humanitarian aim is irrelevant. -/
theorem no_exception_aim_irrelevant (f : Facts) :
    sanctionRequired ⟨false⟩ f = (art1_1a f || art1_1b f) := by
  simp [sanctionRequired, exempted]

/-- Art. 1(2): the exception, when used, does remove the duty for humanitarian entry
    assistance (non-vacuity). -/
theorem exception_effective :
    ∃ f : Facts, sanctionRequired ⟨false⟩ f = true ∧ sanctionRequired ⟨true⟩ f = false :=
  ⟨⟨.entryOrTransit, true, true, true, true, false, true, false⟩, rfl, rfl⟩

/-- Art. 1(1)(a), C-460/23 Kinsa: where national criminalisation is precluded, the Directive
    never requires a sanction. -/
theorem kinsa_no_duty (c : NationalChoice) (f : Facts) (h : criminalisationPrecluded f = true) :
    sanctionRequired c f = false := by
  simp only [criminalisationPrecluded, Bool.and_eq_true, beq_iff_eq] at h
  simp [sanctionRequired, art1_1a, art1_1b, h.1, h.2]

/-- Art. 2: an instigator, accomplice or attempter is liable exactly as the perpetrator. -/
theorem art2_same_as_perpetrator (c : NationalChoice) (r : Role) (f : Facts) :
    liable c r f = liable c .perpetrator f := rfl

/-- Art. 2: the list of roles is complete. -/
theorem roles_complete (r : Role) : r ∈ roles := by
  cases r <;> simp [roles]

/-- Art. 5: Art. 27(1) of the Schengen Convention no longer applies from 5 December 2004. -/
theorem schengen_repealed_by_limit (i : Option Date) (d : Date)
    (h : transpositionLimit.toDays ≤ d.toDays) : schengenArt27Applies i d = false := by
  cases i <;> simp [schengenArt27Applies] <;> omega

/-- Art. 5: early implementation ends the application of Art. 27(1) on the implementation
    date. -/
theorem schengen_ends_on_implementation (i d : Date) (h : i.toDays ≤ d.toDays) :
    schengenArt27Applies (some i) d = false := by
  simp [schengenArt27Applies]
  omega

/-- Art. 5: Art. 27(1) applies, once it has ceased, never again (monotone in time). -/
theorem schengen_ceases_for_good (i : Option Date) {d e : Date} (hde : d.toDays ≤ e.toDays)
    (h : schengenArt27Applies i d = false) : schengenArt27Applies i e = false := by
  cases i <;> simp [schengenArt27Applies] at h ⊢ <;> omega

/-- Art. 1(1), C-218/15 Paoletti: a national of a State that accedes later was a non-national at
    the time of conduct before the accession. -/
theorem paoletti (a c : Date) (h : c.toDays < a.toDays) : nonNationalAt (some a) c = true := by
  simp [nonNationalAt, h]

/-- Art. 4(1): transposition without national measures in force never complies. -/
theorem no_measures_not_compliant (r k : Bool) : (Transposition.mk none r k).compliant = false :=
  rfl

/-- Recital 8 and Art. 7: Denmark is the only State type not bound. -/
theorem bound_iff (s : State) : bound s = false ↔ s = .denmark := by
  cases s <;> simp [bound]

/-! ## Art. 3: scope of the sanctions; Art. 4(2): information of the other Member States -/

/-- Art. 3: the infringements a national sanctions regime covers. -/
structure SanctionScope where
  /-- Infringements of Art. 1 (facilitation). -/
  art1Covered : Bool
  /-- Infringements of Art. 2 (instigation, participation, attempt). -/
  art2Covered : Bool
  deriving DecidableEq, Repr

/-- Art. 3: both kinds of infringement carry sanctions with the three qualities. -/
def art3Compliant (sc : SanctionScope) (s : Sanctions) : Bool :=
  sc.art1Covered && sc.art2Covered && s.compliant

/-- Art. 3: a regime that leaves out the Art. 2 forms of participation does not comply. -/
theorem sanctions_need_art2 (sc : SanctionScope) (s : Sanctions) (h : sc.art2Covered = false) :
    art3Compliant sc s = false := by
  simp [art3Compliant, h]

/-- Art. 4(2), last sentence: once a Member State communicates its provisions, the Commission
    informs the other Member States. -/
def commissionInformsOthers (communicated informed : Bool) : Bool := !communicated || informed

/-- Art. 4(1): 4 December 2004 was in time, 5 December 2004 was not. -/
theorem transposition_strict :
    transposedInTime ⟨2004, 12, 4⟩ = true ∧ transposedInTime ⟨2004, 12, 5⟩ = false := by decide

end EuLaw.CriminalProcedure.Facilitation
