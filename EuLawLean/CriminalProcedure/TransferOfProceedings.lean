import EuLawLean.Time.Reg1182_71

/-!
# Transfer of proceedings in criminal matters: Regulation (EU) 2024/3011

Source: Regulation (EU) 2024/3011 of the European Parliament and of the Council of 27 November
2024 on the transfer of proceedings in criminal matters, OJ L, 2024/3011, 18.12.2024, ELI
<http://data.europa.eu/eli/reg/2024/3011/oj>, consolidated version 02024R3011-20241218 (with
the Corrigendum of 31 October 2025), retrieved from CELLAR.

Checked figures and rules:
* Art. 5(1): a request only where the efficient and proper administration of justice,
  including proportionality, is better served by proceedings in another Member State.
* Art. 5(2): eleven criteria (a) to (k): territory of the offence, nationality or residence,
  presence with refusal to surrender, EAW refusal for fundamental rights, evidence and
  witnesses, parallel proceedings against the same or other persons, sentence, rehabilitation,
  victims, concentration of proceedings.
* Art. 5(3): proposals of the suspect, accused person or victim never create an obligation.
* Art. 11: the requested authority decides to accept or refuse in whole or in part; an
  acceptance is reasoned; it may ask for additional information.
* Art. 13(1): decision within 60 days of receipt. Art. 13(2): extension by at most 30 days,
  with reasons. Art. 13(3): where privilege or immunity applies, the period starts on the day
  the waiver is known.
* Art. 36: entry into force on the twentieth day following publication (OJ, 18 December 2024,
  so 7 January 2025); application from 1 February 2027.

Assumptions:
* The criteria are an enumerated list; the facts that make one relevant are inputs.
* The waiver date of a privilege or immunity is an input.

Not modelled: jurisdiction (Art. 3), waiver and discontinuation (Art. 4), the rights of the
suspect or accused person and of the victim (Arts. 6, 7), the request procedure (Arts. 8 to
10), withdrawal (Art. 10), refusal grounds (Art. 12), consultations (Art. 14), information to
the persons concerned (Arts. 15, 16), legal remedies (Art. 17), Eurojust cooperation (Art. 18),
costs (Art. 19), central authorities (Art. 20), the effects in both States (Arts. 21, 22),
communication and the IT system (Arts. 23 to 27), statistics (Art. 28), the forms (Arts. 29 to
31), notifications (Art. 32), international agreements (Art. 33), reporting (Art. 34) and
transitional provisions (Art. 35).
-/

namespace EuLaw.CriminalProcedure.TransferOfProceedings

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Criteria for a request (Art. 5) -/

/-- Art. 5(2): the criteria of the request, points (a) to (k). -/
inductive Criterion where
  | offenceTerritory
  | nationalityOrResidence
  | presenceRefusedSurrender
  | eawFundamentalRightsRefusal
  | evidenceAndWitnesses
  | parallelProceedingsSamePerson
  | parallelProceedingsOtherPersons
  | sentenceInRequestedState
  | rehabilitation
  | victims
  | concentrationOfProceedings
  deriving DecidableEq, Repr

/-- Art. 5(2): the eleven criteria. -/
def criteria : List Criterion :=
  [.offenceTerritory, .nationalityOrResidence, .presenceRefusedSurrender,
   .eawFundamentalRightsRefusal, .evidenceAndWitnesses, .parallelProceedingsSamePerson,
   .parallelProceedingsOtherPersons, .sentenceInRequestedState, .rehabilitation, .victims,
   .concentrationOfProceedings]

/-- Art. 5(2): eleven criteria. -/
theorem criteria_length : criteria.length = 11 := rfl

/-- Art. 5(1): a request only where transfer better serves the administration of justice. -/
def requestMayBeIssued (betterServed : Bool) : Bool :=
  betterServed

/-- Art. 5(1): no request without a better administration of justice. -/
theorem no_request_unless_better : requestMayBeIssued false = false := rfl

/-- Art. 5(3): a proposal by the suspect, accused person or victim. -/
structure Proposal where
  bySuspect : Bool
  byAccused : Bool
  byVictim : Bool
  deriving DecidableEq, Repr

/-- Art. 5(3): a proposal creates no obligation to request or transfer. -/
def proposalObliges (_ : Proposal) : Bool :=
  false

/-- Art. 5(3): no proposal ever obliges the authorities. -/
theorem proposal_no_obligation (p : Proposal) : proposalObliges p = false := rfl

/-! ## Decision and time limits (Arts. 11 and 13) -/

/-- Art. 11(1): the decision on the request. -/
inductive Decision where
  | accepted
  | partiallyAccepted
  | refused
  deriving DecidableEq, Repr

/-- Art. 11(1) and (4): an acceptance is reasoned, and a refusal gives its reasons. -/
def decisionReasoned : Decision → Bool
  | _ => true

/-- Art. 11(3): additional information may be requested.
    Art. 11(4): a refusal is reasoned. -/
def mayRequestInformation (insufficient : Bool) : Bool :=
  insufficient

/-- Art. 11(3): information is requested only when insufficient. -/
theorem information_only_if_insufficient : mayRequestInformation false = false := rfl

/-- Art. 13(1): the decision is communicated within 60 days of receipt. -/
def decisionDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.days 60)

/-- Art. 13(1): the period is at least 60 calendar days. -/
theorem decisionDeadline_ge (hol : List Date) (r : Date) :
    r.toDays + 60 ≤ decisionDeadline hol r :=
  days_le_periodEnd hol r 60

/-- Art. 13(2): the extension is at most 30 days, so 90 days in total. -/
def maxDecisionDays : Nat := 60 + 30

/-- Art. 13(2): the maximum is 90 days. -/
theorem maxDecisionDays_eq : maxDecisionDays = 90 := rfl

/-- Art. 13(3): where privilege or immunity applies, the start is the day the waiver is known. -/
def periodStart (waiverDate : Option Date) (received : Date) : Date :=
  waiverDate.getD received

/-- Art. 13(3): without a waiver, the period starts at receipt. -/
theorem start_without_waiver (r : Date) : periodStart none r = r := rfl

/-! ## Entry into force and application (Art. 36) -/

/-- OJ publication on 18 December 2024. -/
def published : Date := ⟨2024, 12, 18⟩

/-- Art. 36: the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 36: 7 January 2025. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2025, 1, 7⟩ := by decide

/-- Art. 36: application from 1 February 2027. -/
def applicationDate : Date := ⟨2027, 2, 1⟩

/-- Art. 36: application comes after entry into force. -/
theorem entry_before_application : entryIntoForce < applicationDate := by decide

end EuLaw.CriminalProcedure.TransferOfProceedings
