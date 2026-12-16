import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2003/110/EC: assistance in cases of transit for the purposes of removal by air

Council Directive 2003/110/EC of 25 November 2003 on assistance in cases of transit for the
purposes of removal by air, OJ L 321, 6.12.2003, p. 26,
ELI <http://data.europa.eu/eli/dir/2003/110/oj>, CELEX 32003L0110.

## Version used

The only consolidated text, of 6 December 2003 (02003L0110-20031206), which is the original
text: the Directive has never been amended. No pending proposal is modelled.

## Checked figures and rules

* Art. 3(1), (2): a direct flight is considered first; transit by air via another Member State
  may be requested only when a direct flight cannot be used, and in principle not when a change
  of airport is needed.
* Art. 3(3): the five grounds on which the requested Member State may refuse transit; Art. 3(4):
  for practical impossibility it proposes a date as close as possible; Art. 3(5): an
  authorisation may be revoked on the same grounds; Art. 3(6): reasons are given.
* Art. 4(1): a written request reaching the requested Member State at least two days before the
  transit, save urgent and justified cases. Art. 4(2): an answer within two days, extendable by
  at most 48 hours; no start without approval, except by notification after the deadline passes
  without answer or under a bilateral or multilateral arrangement.
* Art. 5(1), (4): the transit lasts at most 24 hours, extendable by at most 48 hours when
  completion cannot be ensured. Art. 5(2): the six assistance measures, with no consultation
  needed for emergency medical care. Art. 5(6): the requesting Member State bears the cost of
  medical care and sustenance, and other costs if actual and quantifiable.
* Art. 6: the four cases of readmission by the requesting Member State, which bears the cost of
  the return.
* Art. 7: escorts are unarmed and in civilian clothes, act only in self-defence or, absent or in
  support of local officers, reasonably and proportionately against an immediate and serious
  risk.
* Art. 10(1): transposition before 6 December 2005; Art. 12: entry into force on the day of
  publication (6 December 2003).

## Assumptions

* The two-day time limits of Art. 4 are counted as 48 hours, and the lead time of Art. 4(1) in
  calendar days between receipt and transit.
* Practical reasons, urgency, justification, risks and costs being actual and quantifiable are
  Boolean inputs.

Not modelled: the purpose (Art. 1), the definitions (Art. 2), the Annex form, the central
authorities and contact points (Art. 4(3) to (5)), secure facilities and coercive means
(Art. 5(3)), the decision on the extent of assistance (Art. 5(5)), the information on cost
criteria (Art. 5(6), third subparagraph), the Geneva Convention and human rights reservation
(Art. 8), the committee (Art. 9), references and communication of national law (Art. 10(1),
second subparagraph, and (2)), the repeal of the Schengen Executive Committee Decision
(Art. 11) and the addressees (Art. 13).
-/

namespace EuLaw.Migration.TransitAssistance

open EuLaw.Time

/-! ## Dates (Arts. 10 and 12) -/

/-- Publication in OJ L 321 of 6 December 2003. -/
def published : Date := ⟨2003, 12, 6⟩

/-- Art. 12: entry into force on the day of publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 10(1): national measures must be in force before this date. -/
def transpositionLimit : Date := ⟨2005, 12, 6⟩

/-- Art. 10(1): national measures brought into force on `d` comply with the deadline. -/
def transposedInTime (d : Date) : Bool := decide (d < transpositionLimit)

/-! ## Request and refusal (Art. 3) -/

/-- Art. 3(1), (2): the requesting Member State may ask for transit by air. -/
def mayRequest (directFlightUsable changeOfAirport : Bool) : Bool :=
  !directFlightUsable && !changeOfAirport

/-- Art. 3(3): the grounds on which the requested Member State may refuse transit. -/
inductive Ground where
  /-- Art. 3(3)(a): criminal charges, or wanted to serve a sentence, in the requested State. -/
  | criminalProceedings
  /-- Art. 3(3)(b): transit through other States or admission at destination is not feasible. -/
  | onwardNotFeasible
  /-- Art. 3(3)(c): the removal requires a change of airport in the requested State. -/
  | changeOfAirport
  /-- Art. 3(3)(d): assistance is impossible at that moment for practical reasons. -/
  | practicalImpossibility
  /-- Art. 3(3)(e): a threat to public policy, security, health or international relations. -/
  | threat
  deriving DecidableEq, Repr

/-- Art. 3(3) and (5): transit may be refused, or an authorisation revoked, when a ground is
present. -/
def mayRefuse (grounds : List Ground) : Bool := !grounds.isEmpty

/-- Art. 3(4): practical impossibility obliges the requested State to propose another date. -/
def mustProposeDate (g : Ground) : Bool := g == .practicalImpossibility

/-! ## Time limits (Art. 4) -/

/-- Art. 4(1): a request received on `received` for a transit on `transit` is in time. -/
def requestInTime (urgentAndJustified : Bool) (received transit : Date) : Bool :=
  urgentAndJustified || decide (received.addDays 2 ≤ transit)

/-- Art. 4(2): the deadline for the answer in hours, with an extension in justified cases
capped at 48 hours. -/
def answerDeadlineHours (extension : Nat) : Nat := 48 + min extension 48

/-- Art. 4(2): the answer of the requested Member State. -/
inductive Answer where
  /-- Transit approved. -/
  | approved
  /-- Transit refused under Art. 3(3). -/
  | refused
  /-- No answer yet. -/
  | pending
  deriving DecidableEq, Repr

/-- Art. 4(2): the transit may start `hours` after the request, given the answer, the
extension, whether a bilateral or multilateral arrangement allows starting by notification and
whether the requesting State notified the start. -/
def mayStart (a : Answer) (extension hours : Nat) (arrangement notified : Bool) : Bool :=
  match a with
  | .approved => true
  | .refused => false
  | .pending => notified && (arrangement || decide (answerDeadlineHours extension < hours))

/-- Art. 4(2): a refused transit never starts. -/
theorem refused_never_starts (e h : Nat) (r n : Bool) : mayStart .refused e h r n = false := rfl

/-- Art. 4(2): the answer deadline is at most four days. -/
theorem answer_within_four_days (e : Nat) : answerDeadlineHours e ≤ 96 := by
  simp [answerDeadlineHours]
  omega

/-! ## Assistance and costs (Art. 5) -/

/-- Art. 5(1), (4): the transit lasting `hours` is within the limit, with or without the
extension for continued assistance. -/
def durationOk (extended : Bool) (hours : Nat) : Bool :=
  decide (hours ≤ 24 + if extended then 48 else 0)

/-- Art. 5(2): the assistance measures. -/
inductive Measure where
  /-- Art. 5(2)(a): meeting and escorting the person to the connecting flight. -/
  | meetAndEscort
  /-- Art. 5(2)(b): emergency medical care. -/
  | emergencyMedicalCare
  /-- Art. 5(2)(c): sustenance. -/
  | sustenance
  /-- Art. 5(2)(d): receiving, keeping and forwarding travel documents. -/
  | travelDocuments
  /-- Art. 5(2)(e): in unescorted transit, informing of the place and time of departure. -/
  | departureInformation
  /-- Art. 5(2)(f): informing of serious incidents. -/
  | incidentInformation
  deriving DecidableEq, Repr

/-- Art. 5(2): mutual consultations are needed before the measure, except for medical care. -/
def consultationNeeded : Measure → Bool
  | .emergencyMedicalCare => false
  | _ => true

/-- Art. 5(6): the requesting Member State bears the cost of the measure. -/
def requestingStatePays (actualAndQuantifiable : Bool) : Measure → Bool
  | .emergencyMedicalCare => true
  | .sustenance => true
  | _ => actualAndQuantifiable

/-! ## Readmission (Art. 6) -/

/-- Art. 6(1): what happened to the transit. -/
inductive Event where
  /-- The transit was completed. -/
  | completed
  /-- Art. 6(1)(a): the authorisation was refused or revoked under Art. 3(3) or (5). -/
  | refusedOrRevoked
  /-- Art. 6(1)(b): the person entered the requested State without authorisation. -/
  | unauthorisedEntry
  /-- Art. 6(1)(c): onward removal or boarding of the connecting flight failed. -/
  | onwardFailed
  /-- Art. 6(1)(d): transit is not possible for another reason. -/
  | otherwiseImpossible
  deriving DecidableEq, Repr

/-- Art. 6(1): the requesting Member State must readmit the person forthwith, and under
Art. 6(2) bears the cost of the return. -/
def mustReadmit : Event → Bool
  | .completed => false
  | _ => true

/-! ## Escorts (Art. 7) -/

/-- Art. 7: an escort's conduct during transit. -/
structure EscortConduct where
  /-- Art. 7(2): the escort carries a weapon. -/
  armed : Bool := false
  /-- Art. 7(2): the escort wears civilian clothes. -/
  civilianClothes : Bool := true
  /-- Art. 7(1): the escort used force. -/
  usedForce : Bool := false
  /-- Art. 7(1): the force was in self-defence. -/
  selfDefence : Bool := false
  /-- Art. 7(1): local officers were absent, or the escort supported them. -/
  officersAbsentOrSupported : Bool := false
  /-- Art. 7(1): the force answered an immediate and serious risk of escape, injury or damage,
  reasonably and proportionately. -/
  proportionateToSeriousRisk : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7: the escort's conduct is lawful. -/
def EscortConduct.lawful (c : EscortConduct) : Bool :=
  !c.armed && c.civilianClothes &&
    (!c.usedForce || c.selfDefence || (c.officersAbsentOrSupported && c.proportionateToSeriousRisk))

/-- Art. 7(2): an armed escort is never lawful. -/
theorem armed_escort_unlawful (c : EscortConduct) (h : c.armed = true) : c.lawful = false := by
  simp [EscortConduct.lawful, h]

end EuLaw.Migration.TransitAssistance
