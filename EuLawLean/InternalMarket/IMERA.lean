import EuLawLean.Time.Reg1182_71Periods
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.LowVoltage
import EuLawLean.InternalMarket.Lifts
import EuLawLean.InternalMarket.PPERegulation
import EuLawLean.InternalMarket.ObstacleMechanism

/-!
# Regulation (EU) 2024/2747: Internal Market Emergency and Resilience Act (IMERA)

Regulation (EU) 2024/2747 of the European Parliament and of the Council of 9 October 2024
establishing a framework of measures related to an internal market emergency and to the
resilience of the internal market and amending Council Regulation (EC) No 2679/98 (Internal
Market Emergency and Resilience Act), OJ L, 2024/2747, 8.11.2024,
ELI <http://data.europa.eu/eli/reg/2024/2747/oj>, CELEX 32024R2747.

## Version used

The text read on EUR-Lex on 24 December 2026. EUR-Lex lists a single consolidated version,
02024R2747-20241108, identical to the original text; the act is marked "In force". It has
48 articles and no annex. It entered into force on 28 November 2024 and applies from
29 May 2026 (Art. 48), so on 24 December 2026 it is applicable. Pending proposals were not
checked; none is modelled.

## Link with the emergency procedures of Union product legislation

Art. 28 lets the Commission activate, by implementing act, the emergency procedures that
Regulation (EU) 2024/2748 and Directive (EU) 2024/2749 inserted in the New Legislative Framework
acts. Those procedures are already modelled in this repository, each with the cumulative
conditions "implementing act under Art. 28", "designated as crisis-relevant goods", "emergency
mode activated": Arts. 22a to 22c of Directive 2014/35/EU (`LowVoltage.EmergencyConditions`),
Arts. 41a to 41e of Directive 2014/33/EU (`Lifts`), Arts. 41a to 41e of Regulation (EU) 2016/425
(`PPERegulation`). This module derives those conditions from the state of the IMERA modes
(`toProductConditions`) and proves that the product rules apply exactly when Art. 28 has been
used during an activated emergency mode for listed goods, and that the presumption of the
emergency standards ends with the mode. Art. 47 (Art. 5a of Regulation 2679/98) is linked to
`ObstacleMechanism.appliesInEmergency`.

## Modelled

* Dates: publication, entry into force and application (Art. 48), the digital tools deadline
  (Art. 44(1)), the periodic and post-crisis evaluations (Art. 46(1), (2)).
* Scope (Art. 2(2), (3)): the seven excluded categories and the derogation for medicinal
  products, medical devices and medical countermeasures (Arts. 20 to 23 and 44 apply).
* Governance and contingency: three Board meetings a year (Art. 4(9)), stress tests at least
  every two years (Art. 12(4)), the four factors of ad hoc alerts (Art. 13).
* Vigilance mode (Arts. 3(2), 14 to 16): the six-month threat horizon, the procedure (Commission
  proposal taking the Board's opinion into account, Council implementing act), the content of
  the act, the six-month maximum, extensions by at most six months at a time with the best
  efforts 30-day proposal, full or partial deactivation, monitoring and voluntary requests.
* Emergency mode (Arts. 3(3), 17 to 19): the criteria of Art. 17(1), the indicators of
  Art. 17(2), activation without prior vigilance and coexistence or replacement (Art. 18(2)),
  the optional list of crisis-relevant goods and services (Art. 18(4)), extension and
  deactivation, and the end of the measures of Arts. 27 to 35 on deactivation (Art. 19(3)).
* Free movement (Arts. 20, 21, 23): the nine prohibited restrictions with their internal
  conditions, information before entry into force, the transparency duty and its scope.
* Emergency response (Arts. 26 to 33): the two-tier activation, information requests (voluntary
  and by implementing act, the 20 working day limit, the one-time extension request and the
  one working day reply, refusal for disruption, national security), the activation of
  emergency procedures in product legislation (Art. 28), priority-rated requests (conditions,
  acceptance, precedence, liability waiver, national security), fines of at most EUR 100 000
  or EUR 25 000 for SMEs, the limitation periods for imposing (two years, absolute four years)
  and enforcing (five years) fines, the 21-day minimum for observations.
* Public procurement (Arts. 36 to 41): requests by two or more Member States, modification of
  contracts above 50 % and up to 100 % of the initial value, joining by simple majority, the
  countries that may join a joint procurement, the duties before national procurement in the
  emergency mode, the exclusivity clause and its exception.

Not modelled: the tasks of the Board, the dialogue, platform and liaison offices (Arts. 5 to 8),
the contingency framework, crisis protocols and training (Arts. 9 to 11), the mitigation
measures and single points of contact (Arts. 22, 24, 25), solidarity and supply measures
(Arts. 34, 35, recommendations only), the negotiating mandate (Art. 37), data protection and
confidentiality (Arts. 42, 43), the committee (Art. 45), the content of the evaluations
(Art. 46(3) to (5)); the qualitative assessments (necessity, proportionality, concrete and
reliable evidence) are Boolean inputs.

## Checked figures and rules

* Art. 3(2): threat of escalation "within the next six months".
* Art. 4(9): at least three Board meetings a year. Art. 12(4): stress tests "at least once every
  two years".
* Arts. 14(1), 18(4): activation "a maximum of six months". Arts. 15(1), 19(1): extension "by no
  more than six months at a time"; best efforts to propose "no later than 30 days before the
  expiry".
* Art. 18(1): activation "only" if the criteria of Art. 17(1) are fulfilled; Art. 18(2):
  activation without prior vigilance; vigilance may continue; replacement in part or in full.
* Art. 19(3): the measures of Arts. 27 to 35 cease to apply upon deactivation.
* Art. 21: points (a) to (i); (c) only where the restriction causes (i) disruptions or
  (ii) shortages; (g) only where the travel is permitted within the Member State; (h) only where
  there are no such restrictions within the Member State.
* Art. 23(1): only measures restricting free movement of persons between Member States and not
  covered by another Union notification duty; contents (a) to (c).
* Art. 26(1): measures of Section I only with an activated emergency mode and a Council list.
* Art. 27(1)(a) to (d) cumulative; Art. 27(2)(a) or (b); Art. 27(4)(b): three months of
  expected output; Art. 27(7)(e): not exceeding 20 working days; one-time extension requested
  until two days before expiry, reply within one working day.
* Art. 28(1), (2): Council act under Art. 18, shortage of crisis-relevant goods; only for the
  duration of the emergency mode.
* Art. 29(1)(a), (b) cumulative; Art. 29(4): implementing act only after express acceptance;
  Art. 29(6)(a) to (c) cumulative; Art. 29(10): EUR 100 000, SMEs EUR 25 000, intention or gross
  negligence after express acceptance.
* Art. 31: two years; from awareness or, for continuous or repeated non-compliance, from
  cessation; each interruption restarts; absolute limit of twice the period, extended by court
  suspension. Art. 32: five years from the decision becoming final; interruptions restart;
  suspension while time to pay is allowed or enforcement is suspended by the Court.
* Art. 33(2): not less than 21 days.
* Art. 36(1): two or more Member States. Art. 38(2)(a): above 50 % and up to 100 % of the initial
  contract value; (b) simple majority of the participating Member States; Art. 38(3)(a) to (c).
* Art. 39(2): Member States, EFTA States, candidate countries, Andorra, Monaco, San Marino,
  Vatican City State.
* Art. 40: best efforts to inform on ongoing procedures; before new procedures (a) inform,
  (b) consult, (c) coordinate.
* Art. 41(1), (2): exclusivity clause "where appropriate"; additional quantities with the
  agreement of the Commission, after consulting all other participating Member States, without
  undermining; applies to new contracts during the activation.
* Art. 44(1): 29 May 2026. Art. 46(1): 29 November 2029 and every five years; Art. 46(2): four
  months after deactivation.
* Art. 48: entry into force on the twentieth day following publication on 8 November 2024
  (28 November 2024); application from 29 May 2026.

## Assumptions

* Arts. 14(1), 18(4): an activation is represented by its first day and its last day. "A maximum
  of six months" is read as: the last day falls before the same date six months after the first
  day (`Date.addMonths`, which takes the last day of a shorter month). The other reading (last day
  on that date) gives one more day; `sixMonths_readings_differ` shows the gap.
* Arts. 15(1), 19(1): an extension sets a new last day, later than the current one and at most
  six months after the day following it, under the same reading.
* Art. 3(2): the threat horizon is expressed in whole months; a threat expected to escalate in
  six months or less is within "the next six months".
* Art. 17(1), second subparagraph, is read as part of the criteria that Art. 18(1) makes
  necessary: where the crisis disrupts supply chains, activation also needs a finding that the
  goods or services cannot be diversified or substituted, or the workers cannot be substituted.
  The text says only that the Commission and the Council "shall assess whether" they can.
* Art. 17(2): the indicators are taken into account but none is a condition; they are modelled as
  a count (`Indicators.count`) with no threshold.
* Art. 21: the internal conditions of points (c), (g), (h) are Boolean inputs, as are
  discrimination and the other facts.
* Art. 27(7): the 20 working days run from notification of the individual decision, counted
  under Art. 3(3) of Regulation 1182/71 with the Commission's holidays as a parameter;
  "until two days prior to its expiration" is read as no later than two calendar days before the
  last day.
* Art. 31(5): the absolute limit of twice the limitation period (four years) is counted from the
  day on which time began to run under Art. 31(2); only that absolute limit is extended by the
  days of suspension before the Court. Art. 32: the five years restart from the last interruption
  and are extended by the days of suspension. Years are counted with `Date.addMonths`.
* Title V, Chapter I: the Commission's procurement on behalf of Member States is available during
  the vigilance mode or the emergency mode (title of the Chapter); the goods must be of critical
  importance or crisis-relevant (Art. 36(1)).
* Art. 38(2): modifications up to 50 % follow the Financial Regulation and are not modelled here.
* Art. 46(1): "every five years thereafter" is counted from 29 November 2029.
-/

namespace EuLaw.InternalMarket.IMERA

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 44, 46, 48) -/

/-- Art. 48 and signature: adopted at Strasbourg on 9 October 2024. -/
def adoption : Date := ⟨2024, 10, 9⟩

/-- Art. 48: published in the Official Journal, OJ L, 2024/2747, on 8 November 2024. -/
def published : Date := ⟨2024, 11, 8⟩

/-- Art. 48, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 48, second paragraph: the Regulation applies from 29 May 2026. -/
def application : Date := ⟨2026, 5, 29⟩

/-- Art. 48: whether the Regulation applies on a given day. -/
def applies (day : Date) : Bool := decide (application ≤ day)

/-- Art. 44(1): the digital tools are to be set up by 29 May 2026. -/
def digitalToolsDeadline : Date := ⟨2026, 5, 29⟩

/-- Art. 46(1): the `n`-th periodic evaluation (n = 0 for the first, by 29 November 2029, then
    every five years). -/
def evaluationDue (n : Nat) : Date := (⟨2029, 11, 29⟩ : Date).addMonths (60 * n)

/-- Art. 46(2): the evaluation of a mode is due four months after its deactivation. -/
def crisisReportDue (deactivation : Date) : Date := deactivation.addMonths 4

/-- Art. 48: entry into force on 28 November 2024, before the application on 29 May 2026. -/
theorem inForce_date : inForce = ⟨2024, 11, 28⟩ ∧ inForce < application := by decide

/-- Arts. 44(1), 48: the digital tools are due on the day the Regulation starts to apply. -/
theorem tools_due_on_application : digitalToolsDeadline = application := rfl

/-! ## Scope (Art. 2) -/

/-- Art. 2(2): the categories to which the Regulation does not apply. -/
inductive Excluded where
  /-- Art. 2(2)(a): medicinal products (Directive 2001/83/EC). -/
  | medicinalProduct
  /-- Art. 2(2)(b): medical devices (Regulation (EU) 2022/123). -/
  | medicalDevice
  /-- Art. 2(2)(c): other medical countermeasures (Regulations 2022/2371, 2022/2372). -/
  | medicalCountermeasure
  /-- Art. 2(2)(d): semiconductors (Regulation (EU) 2023/1781). -/
  | semiconductor
  /-- Art. 2(2)(e): energy products, electricity and other products of Directive 2003/96/EC. -/
  | energy
  /-- Art. 2(2)(f): financial services. -/
  | financialService
  /-- Art. 2(2)(g): defence-related products. -/
  | defence
  deriving DecidableEq, Repr

/-- Art. 2(3): the excluded categories to which Arts. 20 to 23 and 44 still apply. -/
def Excluded.derogation : Excluded → Bool
  | .medicinalProduct | .medicalDevice | .medicalCountermeasure => true
  | _ => false

/-- Art. 2(1) to (3): whether article `art` applies to goods or services of category `cat`
    (`none` for goods, services and persons that are not excluded). -/
def articleApplies (cat : Option Excluded) (art : Nat) : Bool :=
  match cat with
  | none => true
  | some c => c.derogation && ((20 ≤ art && art ≤ 23) || art == 44)

/-- Art. 2(3): the ban on export bans of Art. 21 reaches medical devices, but priority-rated
    requests (Art. 29) do not. -/
theorem medical_devices_free_movement_only :
    articleApplies (some .medicalDevice) 21 = true ∧
      articleApplies (some .medicalDevice) 29 = false := by decide

/-- Art. 2(2)(d), (3): no article applies to semiconductors. -/
theorem semiconductors_outside (art : Nat) : articleApplies (some .semiconductor) art = false :=
  rfl

/-! ## Governance and contingency (Arts. 4, 12, 13) -/

/-- Art. 4(9): the Board meets at least three times a year. -/
def boardMeetingsOk (meetingsInYear : Nat) : Bool := decide (3 ≤ meetingsInYear)

/-- Art. 12(4): Union-level stress tests at least once every two years: each test (dates in
    chronological order) is held no later than two years after the previous one. -/
def stressTestsRegular : List Date → Bool
  | a :: b :: rest => decide (b ≤ a.addMonths 24) && stressTestsRegular (b :: rest)
  | _ => true

/-- Art. 13(3): the factors the central liaison office takes into account when deciding whether
    an incident is to be notified as significant under Art. 13(1). -/
inductive AlertFactor where
  /-- Art. 13(3)(a): market position or number of economic operators affected. -/
  | operatorsAffected
  /-- Art. 13(3)(b): duration or anticipated duration. -/
  | duration
  /-- Art. 13(3)(c): geographical area, share of the internal market, cross-border effects. -/
  | geography
  /-- Art. 13(3)(d): impact on non-diversifiable and non-substitutable goods. -/
  | nonSubstitutableGoods
  deriving DecidableEq, Repr

/-- Art. 13(3): all four factors must be taken into account. -/
def alertFactors : List AlertFactor :=
  [.operatorsAffected, .duration, .geography, .nonSubstitutableGoods]

/-- Art. 13(1): a significant incident is notified to the Commission and to the central liaison
    offices of the other Member States; the recipients for a notifying Member State `ms`. -/
def alertRecipients (ms : String) (memberStates : List String) : List String :=
  "Commission" :: memberStates.filter (· != ms)

/-! ## Activation periods (Arts. 14, 15, 18, 19) -/

/-- Arts. 14(1), 18(4): the maximum duration of an activation, in months. -/
def maxActivationMonths : Nat := 6

/-- Arts. 14(1), 18(4): an activation from `first` to `last` (both included) respects the
    six-month maximum (see the module assumptions). -/
def durationOk (first last : Date) : Bool :=
  decide (first ≤ last) && decide (last < first.addMonths maxActivationMonths)

/-- Arts. 14(1), 18(4): the other reading of "a maximum of six months" allows exactly one more
    day: activation from 1 June 2026 may last until 30 November 2026, not 1 December. -/
theorem sixMonths_readings_differ :
    durationOk ⟨2026, 6, 1⟩ ⟨2026, 11, 30⟩ = true ∧
      durationOk ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ = false := by decide

/-- Arts. 15(1), 19(1): an extension from the current last day `current` to `newLast` adds at
    most six months at a time. -/
def extensionOk (current newLast : Date) : Bool :=
  decide (current < newLast) && decide (newLast < (current.addDays 1).addMonths 6)

/-- Arts. 15(1), 19(1): the Commission makes best efforts to propose an extension no later than
    30 days before expiry, unless urgent and exceptional changes of circumstances. -/
def extensionProposalTimely (proposal last : Date) (urgentChange : Bool) : Bool :=
  urgentChange || decide (proposal.addDays 30 ≤ last)

/-- Arts. 14, 15, 18, 19: an activated mode: first day, last day of the initial activation,
    successive extensions (new last days) and an optional deactivation date (first day on which
    the mode no longer applies). -/
structure Activation where
  /-- Arts. 14(1), 18(4): first day of the activation. -/
  first : Date
  /-- Arts. 14(1), 18(4): last day of the activation fixed in the implementing act. -/
  initialLast : Date
  /-- Arts. 15(1), 19(1): successive extensions, each a new last day. -/
  extensions : List Date := []
  /-- Arts. 15(2), 19(2): Council deactivation in full, from that day. -/
  deactivatedFrom : Option Date := none
  deriving DecidableEq, Repr

/-- Arts. 15(1), 19(1): the chain of extensions is lawful from the last day `cur`. -/
def extensionsOk (cur : Date) : List Date → Bool
  | [] => true
  | e :: rest => extensionOk cur e && extensionsOk e rest

/-- Arts. 15(1), 19(1): the last day after all extensions. -/
def Activation.scheduledLast (a : Activation) : Date :=
  a.extensions.foldl (fun _ e => e) a.initialLast

/-- Arts. 14(1), 15(1), 18(4), 19(1): the initial duration and every extension respect the
    six-month limits. -/
def Activation.lawful (a : Activation) : Bool :=
  durationOk a.first a.initialLast && extensionsOk a.initialLast a.extensions

/-- Arts. 14 to 19: whether the mode applies on a given day. -/
def Activation.activeOn (a : Activation) (day : Date) : Bool :=
  decide (a.first ≤ day) && decide (day ≤ a.scheduledLast) &&
    (match a.deactivatedFrom with
     | none => true
     | some d => decide (day < d))

/-- Arts. 15(2), 19(2): a day is never before itself (used for deactivation). -/
theorem date_not_lt_self (d : Date) : ¬ d < d := Nat.lt_irrefl d.toDays

/-- Arts. 15(2), 19(2): a deactivated mode no longer applies from the deactivation day. -/
theorem deactivated_inactive (a : Activation) (d : Date) :
    ({ a with deactivatedFrom := some d } : Activation).activeOn d = false := by
  simp [Activation.activeOn, date_not_lt_self]

/-! ## Vigilance mode (Arts. 3(2), 14 to 16) -/

/-- Art. 3(2): the threat of a crisis that may escalate into an internal market emergency within
    the next six months (`monthsToEscalation`). -/
def vigilanceConditions (threatOfCrisis : Bool) (monthsToEscalation : Nat) : Bool :=
  threatOfCrisis && decide (monthsToEscalation ≤ 6)

/-- Art. 14(2): the criteria the Commission and the Council take into account, at least. -/
inductive VigilanceCriterion where
  /-- Art. 14(2)(a): anticipated time before escalation. -/
  | timeToEscalation
  /-- Art. 14(2)(b): number or market position of operators expected to be affected. -/
  | operatorsAffected
  /-- Art. 14(2)(c): extent of the impact on goods and services of critical importance. -/
  | criticalGoodsImpact
  /-- Art. 14(2)(d): geographical area, border regions and outermost regions. -/
  | geography
  deriving DecidableEq, Repr

/-- Art. 14(2): the four criteria. -/
def vigilanceCriteria : List VigilanceCriterion :=
  [.timeToEscalation, .operatorsAffected, .criticalGoodsImpact, .geography]

/-- Arts. 14(1), 18(3), (4): the procedure common to both modes. -/
structure ModeProcedure where
  /-- Arts. 14(1), 18(3): the Commission took the Board's opinion into consideration. -/
  boardOpinionConsidered : Bool := true
  /-- Arts. 14(1), 18(3), (4): proposal of the Commission to the Council. -/
  commissionProposal : Bool := true
  /-- Arts. 14(1), 18(4): Council implementing act. -/
  councilImplementingAct : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 14(1), 18(3), (4): each step is required. -/
def ModeProcedure.ok (p : ModeProcedure) : Bool :=
  p.boardOpinionConsidered && p.commissionProposal && p.councilImplementingAct

/-- Art. 14(1): the Council implementing act activating the vigilance mode. -/
structure VigilanceAct where
  /-- Art. 14(1): procedure. -/
  procedure : ModeProcedure := {}
  /-- Art. 14(1)(a): assessment of the potential impact on free movement and supply chains. -/
  impactAssessment : Bool := true
  /-- Art. 14(1)(b): list of goods and services of critical importance concerned. -/
  criticalGoods : List String
  /-- Art. 14(1)(c): vigilance measures with a justification of necessity and proportionality. -/
  measuresJustified : Bool := true
  /-- Art. 14(1): duration of the activation. -/
  period : Activation
  deriving DecidableEq, Repr

/-- Arts. 3(2), 14(1), 15(1): lawful activation of the vigilance mode. -/
def VigilanceAct.lawful (v : VigilanceAct) (threat : Bool) (monthsToEscalation : Nat) : Bool :=
  vigilanceConditions threat monthsToEscalation && v.procedure.ok && v.impactAssessment &&
    !v.criticalGoods.isEmpty && v.measuresJustified && v.period.lawful

/-- Art. 15(2): partial deactivation for some goods: the goods still covered. -/
def VigilanceAct.coveredGoods (v : VigilanceAct) (deactivatedGoods : List String) :
    List String :=
  v.criticalGoods.filter (fun g => !deactivatedGoods.contains g)

/-- Art. 16(1): the monitoring duty of the competent authorities applies while the vigilance
    mode is active. -/
def monitoringDuty (v : VigilanceAct) (day : Date) : Bool := v.period.activeOn day

/-- Art. 16(4): competent authorities send requests for voluntary information only where the
    information cannot be obtained from other sources, to the most relevant operators in the
    inventory; the reply is voluntary. -/
def voluntaryRequestAllowed (vigilanceActive availableElsewhere inInventory : Bool) : Bool :=
  vigilanceActive && !availableElsewhere && inInventory

/-- Art. 16(4): an operator who does not reply to a vigilance request commits no breach. -/
def vigilanceReplyRequired : Bool := false

/-! ## Emergency mode (Arts. 3(3), 17 to 19) -/

/-- Art. 17(1): the facts relevant to the activation of the emergency mode. -/
structure EmergencyFacts where
  /-- Art. 17(1): concrete and reliable evidence. -/
  reliableEvidence : Bool := true
  /-- Art. 17(1): the crisis creates obstacles to the free movement of goods, services or
      persons. -/
  obstacleToFreeMovement : Bool := true
  /-- Art. 17(1): number of sectors of vital societal functions or economic activities
      affected. -/
  sectorsAffected : Nat := 1
  /-- Art. 17(1), second subparagraph: the crisis disrupts supply chains. -/
  supplyChainDisruption : Bool := false
  /-- Art. 17(1), second subparagraph: goods or services can be diversified or substituted, or
      the workers concerned substituted. -/
  substitutable : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 17(1), 18(1): the criteria for the emergency mode (see the module assumptions on the
    second subparagraph). -/
def EmergencyFacts.criteria (f : EmergencyFacts) : Bool :=
  f.reliableEvidence && f.obstacleToFreeMovement && decide (1 ≤ f.sectorsAffected) &&
    (!f.supplyChainDisruption || !f.substitutable)

/-- Art. 17(2): the indicators taken into account; none is a condition. -/
structure Indicators where
  /-- Art. 17(2)(a): number of significant incidents notified under Art. 13(1). -/
  incidents : Nat := 0
  /-- Art. 17(2)(b): IPCR, UCPM or EU Health Security Framework activated. -/
  otherMechanismActivated : Bool := false
  /-- Art. 17(2)(f): affected operators could not find a voluntary solution in reasonable time. -/
  noVoluntarySolution : Bool := false
  /-- Art. 17(2)(i): absence or shortage of substitutes. -/
  noSubstitutes : Bool := false
  deriving DecidableEq, Repr

/-- Art. 17(2): how many of the modelled Boolean indicators point to an emergency, plus whether
    incidents were notified. -/
def Indicators.count (i : Indicators) : Nat :=
  [decide (0 < i.incidents), i.otherMechanismActivated, i.noVoluntarySolution,
    i.noSubstitutes].countP id

/-- Art. 18(1): without the criteria of Art. 17(1), no activation, whatever the indicators. -/
theorem indicators_not_enough (f : EmergencyFacts) (h : f.obstacleToFreeMovement = false) :
    f.criteria = false := by
  simp [EmergencyFacts.criteria, h]

/-- Art. 18(4): the Council implementing act activating the emergency mode. -/
structure EmergencyAct where
  /-- Art. 18(3), (4): procedure. -/
  procedure : ModeProcedure := {}
  /-- Art. 18(4): the optional list of crisis-relevant goods and services (empty: no list). -/
  crisisRelevant : List String := []
  /-- Art. 18(4): duration of the activation. -/
  period : Activation
  deriving DecidableEq, Repr

/-- Arts. 17(1), 18(1), (4), 19(1): lawful activation of the emergency mode. Prior vigilance is
    not required (Art. 18(2)). -/
def EmergencyAct.lawful (e : EmergencyAct) (f : EmergencyFacts) : Bool :=
  f.criteria && e.procedure.ok && e.period.lawful

/-- Art. 18(4): the activation is complete without a list of crisis-relevant goods. -/
theorem list_optional (p : Activation) (f : EmergencyFacts) :
    ({ period := p } : EmergencyAct).lawful f = (f.criteria && p.lawful) := by
  simp [EmergencyAct.lawful, ModeProcedure.ok]

/-- Art. 18(2): relation of the emergency mode to a vigilance mode on the same goods. -/
inductive VigilanceRelation where
  /-- Art. 18(2), first subparagraph: no vigilance mode was activated. -/
  | none
  /-- Art. 18(2), second subparagraph: the vigilance mode continues alongside. -/
  | coexists
  /-- Art. 18(2), second subparagraph: the emergency mode replaces it in part. -/
  | replacesPartly
  /-- Art. 18(2), second subparagraph: the emergency mode replaces it entirely. -/
  | replacesEntirely
  deriving DecidableEq, Repr

/-- Art. 18(2): Art. 16 monitoring continues unless the emergency mode entirely replaced the
    vigilance mode. -/
def monitoringContinues : VigilanceRelation → Bool
  | .coexists | .replacesPartly => true
  | _ => false

/-- Art. 19(2): the Commission proposes deactivation without delay once it considers that the
    emergency no longer exists; the Board may send an opinion to that effect. -/
def deactivationProposalDue (emergencyPersists : Bool) : Bool := !emergencyPersists

/-! ## Free movement during the emergency mode (Arts. 20, 21, 23) -/

/-- Art. 21: the features of a national measure adopted in response to an internal market
    emergency. -/
structure NationalMeasure where
  /-- Art. 21(a): the measure is limited in time. -/
  limitedInTime : Bool := true
  /-- Art. 21(b): ban on intra-Union export or transit of crisis-relevant goods (or services
      for export), or equivalent effect. -/
  exportOrTransitBan : Bool := false
  /-- Art. 21(c): restriction of intra-Union exports or of cross-border services. -/
  exportOrServiceRestriction : Bool := false
  /-- Art. 21(c)(i): the restriction disrupts supply chains of crisis-relevant goods or
      services. -/
  causesDisruption : Bool := false
  /-- Art. 21(c)(ii): the restriction causes or increases shortages. -/
  causesShortage : Bool := false
  /-- Art. 21(d): discrimination by nationality or by seat of a company. -/
  discriminates : Bool := false
  /-- Art. 21(e): denial of entry, exit or transit towards the Member State of nationality or
      residence. -/
  deniesReturn : Bool := false
  /-- Art. 21(f): prohibition of business travel linked to crisis-relevant goods. -/
  banBusinessTravel : Bool := false
  /-- Art. 21(g): prohibition of travel between Member States for imperative family reasons. -/
  banFamilyTravel : Bool := false
  /-- Art. 21(g): such travel is permitted within the Member State. -/
  familyTravelAllowedInternally : Bool := true
  /-- Art. 21(h): travel restrictions on service providers, business representatives and
      workers going to their workplace in another Member State. -/
  restrictsCommuting : Bool := false
  /-- Art. 21(h): there are no such restrictions within the Member State. -/
  noInternalRestriction : Bool := true
  /-- Art. 21(i)(i): restriction preventing travel of crisis-relevant providers and workers or
      civil protection workers. -/
  blocksCrisisWorkers : Bool := false
  /-- Art. 21(i)(ii): restriction preventing transport of their equipment. -/
  blocksEquipment : Bool := false
  deriving DecidableEq, Repr

/-- Art. 21: the points of Art. 21 that a measure infringes. -/
inductive Art21Point where
  /-- Art. 21(a). -/ | a
  /-- Art. 21(b). -/ | b
  /-- Art. 21(c). -/ | c
  /-- Art. 21(d). -/ | d
  /-- Art. 21(e). -/ | e
  /-- Art. 21(f). -/ | f
  /-- Art. 21(g). -/ | g
  /-- Art. 21(h). -/ | h
  /-- Art. 21(i). -/ | i
  deriving DecidableEq, Repr

/-- Art. 21(a) to (i): the prohibited restrictions found in a measure. -/
def art21Breaches (m : NationalMeasure) : List Art21Point :=
  (if m.limitedInTime then [] else [.a]) ++
  (if m.exportOrTransitBan then [.b] else []) ++
  (if m.exportOrServiceRestriction && (m.causesDisruption || m.causesShortage) then [.c]
    else []) ++
  (if m.discriminates then [.d] else []) ++
  (if m.deniesReturn then [.e] else []) ++
  (if m.banBusinessTravel then [.f] else []) ++
  (if m.banFamilyTravel && m.familyTravelAllowedInternally then [.g] else []) ++
  (if m.restrictsCommuting && m.noInternalRestriction then [.h] else []) ++
  (if m.blocksCrisisWorkers || m.blocksEquipment then [.i] else [])

/-- Art. 21: during the emergency mode, a measure may be introduced only if it infringes no
    point; outside the mode, Art. 21 does not apply (Art. 20 and the Treaties still do). -/
def art21Allowed (modeActive : Bool) (m : NationalMeasure) : Bool :=
  !modeActive || art21Breaches m == []

/-- Art. 21(c): an export restriction that causes neither disruption nor shortage is not caught
    by point (c); it remains subject to Art. 20. -/
theorem harmless_restriction_not_c :
    art21Breaches { exportOrServiceRestriction := true } = [] := rfl

/-- Art. 21(g): a family travel ban is caught only if such travel is allowed internally. -/
theorem family_ban_equal_treatment :
    art21Breaches { banFamilyTravel := true, familyTravelAllowedInternally := false } = [] ∧
      art21Breaches { banFamilyTravel := true } = [.g] := by decide

/-- Art. 21(a): an open-ended measure is always prohibited during the mode. -/
theorem open_ended_prohibited (m : NationalMeasure) (h : m.limitedInTime = false) :
    art21Allowed true m = false := by
  simp [art21Allowed, art21Breaches, h]

/-- Art. 20(4): affected citizens and stakeholders are informed before the entry into force. -/
def informedInTime (informed entryIntoForce : Date) : Bool := decide (informed < entryIntoForce)

/-- Art. 20(2): a measure is removed as soon as it is no longer justified or proportionate. -/
def mustBeRemoved (stillJustified stillProportionate : Bool) : Bool :=
  !(stillJustified && stillProportionate)

/-- Art. 23(1): whether a national emergency measure must be communicated to the Commission and
    the other Member States via the Union-level liaison office. -/
def art23Duty (modeActivatedUnder18_4 restrictsPersonsBetweenMS otherNotificationDuty : Bool) :
    Bool :=
  modeActivatedUnder18_4 && restrictsPersonsBetweenMS && !otherNotificationDuty

/-- Art. 23(1)(a) to (c): the content of the communication. -/
structure Art23Communication where
  /-- Art. 23(1)(a): reasons, justification and proportionality, supporting data. -/
  reasons : Bool
  /-- Art. 23(1)(b): scope. -/
  scope : Bool
  /-- Art. 23(1)(c): date of adoption, date of application and duration. -/
  datesAndDuration : Bool
  deriving DecidableEq, Repr

/-- Art. 23(1)(a) to (c): all three elements are required. -/
def Art23Communication.complete (c : Art23Communication) : Bool :=
  c.reasons && c.scope && c.datesAndDuration

/-- Art. 23(3): communicating a draft under Art. 23(2) does not prevent adoption. -/
def draftBlocksAdoption (_draftCommunicated : Bool) : Bool := false

/-- Art. 23(1): a restriction on goods only (not persons) is outside the Art. 23 duty. -/
theorem goods_only_no_art23 : art23Duty true false false = false := rfl

/-! ## Two-tier activation and information requests (Arts. 26, 27) -/

/-- Art. 26(1), (2): a measure of Chapter III, Section I may be adopted for goods `g` on day
    `day` only if the emergency mode is active and the Council list contains `g`. -/
def twoTier (e : EmergencyAct) (g : String) (day : Date) : Bool :=
  e.period.activeOn day && e.crisisRelevant.contains g

/-- Art. 26(1): without a Council list, no measure of Section I is possible. -/
theorem no_list_no_section1 (p : Activation) (g : String) (d : Date) :
    twoTier { period := p } g d = false := by
  simp [twoTier]

/-- Art. 27(1)(a) to (d): conditions for inviting operators to provide information voluntarily. -/
structure Art27Conditions where
  /-- Art. 27(1)(a): severe shortages or imminent threat. -/
  severeShortage : Bool := true
  /-- Art. 27(1)(b): strictly necessary to assess Art. 28 or Arts. 34 to 39 measures. -/
  strictlyNecessary : Bool := true
  /-- Art. 27(1)(c): information from the Board or Member States insufficient. -/
  boardInfoInsufficient : Bool := true
  /-- Art. 27(1)(d): no other source. -/
  noOtherSource : Bool := true
  deriving DecidableEq, Repr

/-- Art. 27(1): the four conditions are cumulative (and Art. 26 applies). -/
def voluntaryInvitation (twoTierOk : Bool) (c : Art27Conditions) : Bool :=
  twoTierOk && c.severeShortage && c.strictlyNecessary && c.boardInfoInsufficient &&
    c.noOtherSource

/-- Art. 27(2), (3): an information request by implementing act after the voluntary stage: no
    reply in time or still insufficient information; necessity and proportionality assessed. -/
def mandatoryRequest (invited noReplyInTime stillInsufficient necessaryProportionate
    nationalSecurity : Bool) : Bool :=
  invited && (noReplyInTime || stillInsufficient) && necessaryProportionate && !nationalSecurity

/-- Art. 27(4)(b): the expected output schedule covers three months after receipt. -/
def outputScheduleMonths : Nat := 3

/-- Art. 27(7)(e): the time limit of an individual decision, at most 20 working days. -/
def maxWorkingDays : Nat := 20

/-- Art. 27(7)(e): the latest possible day for replying to a decision notified on `notified`
    (Regulation 1182/71, Art. 3(3)). -/
def latestReplyDay (hol : List Date) (notified : Date) : Date :=
  Date.ofDays (workingDaysPeriodEnd hol notified maxWorkingDays)

/-- Art. 27(7)(e): a time limit `limit` set by the Commission is lawful. -/
def timeLimitOk (hol : List Date) (notified limit : Date) : Bool :=
  decide (notified < limit) && decide (limit ≤ latestReplyDay hol notified)

/-- Art. 27(7), third subparagraph: the one-time extension may be requested until two days
    before expiry, if the gravity of the situation requires it. -/
def extensionRequestTimely (request limit : Date) (alreadyExtended gravity : Bool) : Bool :=
  !alreadyExtended && gravity && decide (request.addDays 2 ≤ limit)

/-- Art. 27(7), third subparagraph: the Commission replies within one working day. -/
def extensionReplyDue (hol : List Date) (request : Date) : Date :=
  Date.ofDays (workingDaysPeriodEnd hol request 1)

/-- Art. 27(8): an operator may refuse, with reasons, if processing the request could
    significantly disrupt its operations; the refusal is not disclosed. -/
def mayRefuse (significantDisruption reasonsGiven : Bool) : Bool :=
  significantDisruption && reasonsGiven

/-! ## Emergency procedures in product legislation (Art. 28) -/

/-- Art. 28(1), (2): the Commission may activate the emergency procedures of the acts amended by
    Regulation 2024/2748 and Directive 2024/2749 for goods `g` on day `day`. -/
def art28Available (e : EmergencyAct) (g : String) (day : Date) (shortage : Bool) : Bool :=
  e.procedure.councilImplementingAct && e.period.activeOn day && e.crisisRelevant.contains g &&
    shortage

/-- The state of the IMERA modes as seen by the product legislation on a given day. -/
structure ProductState where
  /-- Art. 28(1): a Commission implementing act activates the procedures for these goods. -/
  art28Act : Bool
  /-- Art. 18(4): the goods are on the Council list of crisis-relevant goods. -/
  listed : Bool
  /-- Art. 18: the emergency mode is active on that day (Art. 28(2)). -/
  modeActive : Bool
  deriving DecidableEq, Repr

/-- Art. 28: the conditions of Art. 22a of Directive 2014/35/EU (and Art. 41a of Directive
    2014/33/EU) derived from the IMERA state. -/
def toProductConditions (s : ProductState) : LowVoltage.EmergencyConditions :=
  { art28Act := s.art28Act, crisisRelevant := s.listed, modeActive := s.modeActive }

/-- Art. 28 with Art. 22a of Directive 2014/35/EU, Art. 41a of Directive 2014/33/EU and
    Art. 41a of Regulation 2016/425: the product emergency rules apply exactly when an Art. 28
    act covers listed goods during the emergency mode. -/
theorem product_rules_iff (s : ProductState) :
    (LowVoltage.emergencyApplies (toProductConditions s) = true ↔
      s.art28Act = true ∧ s.listed = true ∧ s.modeActive = true) ∧
    Lifts.emergencyApplies (toProductConditions s) =
      LowVoltage.emergencyApplies (toProductConditions s) ∧
    PPERegulation.emergencyRulesApply s.art28Act s.listed s.modeActive =
      LowVoltage.emergencyApplies (toProductConditions s) := by
  cases s with
  | mk a l m => cases a <;> cases l <;> cases m <;> decide

/-- Art. 28(2), Art. 22b(5) of Directive 2014/35/EU: on the day after the last day of the
    emergency mode the presumption from the emergency standards is gone. -/
theorem presumption_ends_with_mode (e : EmergencyAct) (c : Bool) :
    LowVoltage.emergencyPresumption c e.period.scheduledLast
      (e.period.scheduledLast.addDays 1) = false :=
  LowVoltage.presumption_ends c _

/-- Art. 19(3): the measures of Arts. 27 to 35 cease to apply upon deactivation. -/
def responseMeasureApplies (art : Nat) (e : EmergencyAct) (day : Date) : Bool :=
  !(27 ≤ art && art ≤ 35) || e.period.activeOn day

/-- Art. 19(3): after deactivation no Art. 29 measure applies. -/
theorem measures_cease (e : EmergencyAct) (d : Date) :
    responseMeasureApplies 29
      { e with period := { e.period with deactivatedFrom := some d } } d = false := by
  simp [responseMeasureApplies, Activation.activeOn, date_not_lt_self]

/-- Art. 47, Art. 5a(1) of Regulation 2679/98: during the emergency mode the obstacle mechanism
    ceases to apply to the listed crisis-relevant goods. -/
theorem obstacle_mechanism_suspended (e : EmergencyAct) (g : String) (d : Date)
    (h : twoTier e g d = true) :
    ObstacleMechanism.appliesInEmergency (e.period.activeOn d) (e.crisisRelevant.contains g)
      = false := by
  simp only [twoTier, Bool.and_eq_true] at h
  rw [h.1, h.2]
  rfl

/-! ## Priority-rated requests and fines (Arts. 29 to 33) -/

/-- Art. 29(1) to (3), (7): conditions for addressing a priority-rated request. -/
structure PriorityConditions where
  /-- Art. 29(1): exceptional situation, Member States of establishment consulted. -/
  memberStatesConsulted : Bool := true
  /-- Art. 29(1)(a): severe and persistent shortage. -/
  severePersistentShortage : Bool := true
  /-- Art. 29(1)(b): other measures, including Art. 35 and Title V, could not achieve supply. -/
  otherMeasuresInsufficient : Bool := true
  /-- Art. 29(2): non-discriminatory choice, competition rules complied with. -/
  nonDiscriminatory : Bool := true
  /-- Art. 29(3): objective data; freedom to refuse stated in the request. -/
  freedomToRefuseStated : Bool := true
  /-- Art. 29(7): the goods touch the essential interests of national security or defence. -/
  nationalSecurity : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 26, 29(1) to (3), (7): the request may be addressed. -/
def PriorityConditions.ok (twoTierOk : Bool) (c : PriorityConditions) : Bool :=
  twoTierOk && c.memberStatesConsulted && c.severePersistentShortage &&
    c.otherMeasuresInsufficient && c.nonDiscriminatory && c.freedomToRefuseStated &&
    !c.nationalSecurity

/-- Art. 29(4): the binding implementing act is adopted only after express acceptance. -/
def bindingActPossible (conditionsOk expresslyAccepted : Bool) : Bool :=
  conditionsOk && expresslyAccepted

/-- Art. 29(5): an accepted priority-rated request takes precedence over prior performance
    obligations, under private or public law, on the same goods. -/
def takesPrecedence (bindingAct sameGoods : Bool) : Bool := bindingAct && sameGoods

/-- Art. 29(6)(a) to (c): no liability for a breach of a contract governed by national law. -/
def liabilityWaived (bindingAct breachNecessary actComplied soleAvoidancePurpose : Bool) :
    Bool :=
  bindingAct && breachNecessary && actComplied && !soleAvoidancePurpose

/-- Art. 29(10): the maximum fine in euro. -/
def maxFine (sme : Bool) : Nat := if sme then 25000 else 100000

/-- Art. 29(10), Art. 30(1): a fine of `amount` euro is possible only after express acceptance,
    for intentional or grossly negligent non-compliance, within the cap. -/
def fineLawful (accepted nonCompliance intentOrGrossNegligence necessaryProportionate sme : Bool)
    (amount : Nat) : Bool :=
  accepted && nonCompliance && intentOrGrossNegligence && necessaryProportionate &&
    decide (amount ≤ maxFine sme)

/-- Art. 29(3), (10): an operator that refused the request can never be fined. -/
theorem refusal_never_fined (n i p s : Bool) (amt : Nat) :
    fineLawful false n i p s amt = false := rfl

/-- Art. 29(10): the SME cap is a quarter of the general cap. -/
theorem sme_cap : maxFine true * 4 = maxFine false := rfl

/-- Art. 31(1): the limitation period for imposing fines, in months (two years). -/
def impositionLimitMonths : Nat := 24

/-- Art. 31(2): the day time begins to run: awareness, or cessation of continuous or repeated
    non-compliance. -/
def impositionStart (awareness : Date) (ceased : Option Date) : Date :=
  match ceased with
  | none => awareness
  | some c => c

/-- Art. 31(3) to (5): the last day on which a fine can still be imposed, given the start of the
    period, the last interruption and the days of suspension before the Court. -/
def impositionDeadline (start : Date) (lastInterruption : Option Date) (suspensionDays : Nat) :
    Date :=
  let ordinary := (lastInterruption.getD start).addMonths impositionLimitMonths
  let absolute := (start.addMonths (2 * impositionLimitMonths)).addDays suspensionDays
  if ordinary ≤ absolute then ordinary else absolute

/-- Art. 31: a fine imposed on `day` is not time-barred. -/
def impositionInTime (start : Date) (lastInterruption : Option Date) (suspensionDays : Nat)
    (day : Date) : Bool :=
  decide (day ≤ impositionDeadline start lastInterruption suspensionDays)

/-- Art. 31(5): interruptions cannot push the deadline past four years from the start (without
    suspension). -/
theorem absolute_cap :
    impositionDeadline ⟨2027, 1, 10⟩ (some ⟨2030, 6, 1⟩) 0 = ⟨2031, 1, 10⟩ := by decide

/-- Art. 32(1): the limitation period for enforcing fines, in months (five years). -/
def enforcementLimitMonths : Nat := 60

/-- Art. 32(2) to (5): the last day for enforcing a fine, from the day the decision becomes
    final, restarted by the last interruption and extended by suspension days. -/
def enforcementDeadline (final : Date) (lastInterruption : Option Date) (suspensionDays : Nat) :
    Date :=
  ((lastInterruption.getD final).addMonths enforcementLimitMonths).addDays suspensionDays

/-- Art. 33(2): the minimum time limit for observations, in days. -/
def minObservationDays : Nat := 21

/-- Art. 33(2): the time limit fixed in the preliminary findings is lawful. -/
def observationLimitOk (findings limit : Date) : Bool :=
  decide (findings.addDays minObservationDays ≤ limit)

/-- Art. 33(3): a decision may rest only on objections the operator could comment on. -/
def objectionUsable (operatorCouldComment : Bool) : Bool := operatorCouldComment

/-! ## Public procurement (Arts. 36 to 41) -/

/-- Art. 36(1) and title of Title V, Chapter I: a request to the Commission to procure on behalf
    of or in the name of Member States. -/
def procurementRequestAdmissible (requestingStates : Nat) (vigilanceOrEmergency
    criticalOrCrisisRelevant : Bool) : Bool :=
  decide (2 ≤ requestingStates) && vigilanceOrEmergency && criticalOrCrisisRelevant

/-- Art. 36(2): if the Commission does not grant the request, it gives reasons. -/
def refusalLawful (reasonsGiven boardAndStatesInformed : Bool) : Bool :=
  reasonsGiven && boardAndStatesInformed

/-- Art. 38(3)(a) to (c): a modification substantially alters the subject matter of the
    contract. -/
def substantialAlteration (changesCompetition shiftsBalance extendsScope : Bool) : Bool :=
  changesCompetition || shiftsBalance || extendsScope

/-- Art. 38(2): the outcome for a proposed value increase. -/
inductive ModificationOutcome where
  /-- Art. 38(1): up to 50 %, the Financial Regulation governs (not modelled here). -/
  | financialRegulation
  /-- Art. 38(2)(a): allowed. -/
  | allowed
  /-- Art. 38(2)(a): not allowed. -/
  | refused
  deriving DecidableEq, Repr

/-- Art. 38(2)(a), (3): a modification raising the value by `increasePct` per cent of the initial
    value. -/
def modification (increasePct : Nat) (urgencyOrUnforeseen contractorAgrees substantial : Bool) :
    ModificationOutcome :=
  if increasePct ≤ 50 then .financialRegulation
  else if increasePct ≤ 100 && urgencyOrUnforeseen && contractorAgrees && !substantial then
    .allowed
  else .refused

/-- Art. 38(2)(a): doubling the contract is the maximum. -/
theorem beyond_double_refused (p : Nat) (h : 100 < p) (u c s : Bool) :
    modification p u c s = .refused := by
  unfold modification
  have h1 : ¬ p ≤ 50 := by omega
  have h2 : decide (p ≤ 100) = false := by simp; omega
  simp [h1, h2]

/-- Art. 38(2)(b): other Member States may join a signed contract with the agreement of a simple
    majority of the participating Member States. -/
def joiningAllowed (inFavour participating : Nat) (urgencyOrUnforeseen contractorAgrees
    substantial : Bool) : Bool :=
  decide (participating < 2 * inFavour) && urgencyOrUnforeseen && contractorAgrees && !substantial

/-- Art. 39(2): the kinds of country that may take part in a joint procurement. -/
inductive Participant where
  /-- Art. 39(2): Member State. -/
  | memberState
  /-- Art. 39(2): EFTA State. -/
  | efta
  /-- Art. 39(2): Union candidate country. -/
  | candidate
  /-- Art. 39(2): Andorra, Monaco, San Marino or the Vatican City State. -/
  | microstate
  /-- Any other third country. -/
  | otherThirdCountry
  deriving DecidableEq, Repr

/-- Art. 39(2): eligibility to participate. -/
def Participant.eligible : Participant → Bool
  | .otherThirdCountry => false
  | _ => true

/-- Art. 40: duties before a Member State launches a new procurement procedure for
    crisis-relevant goods during the emergency mode. -/
def art40Complied (modeActive informed consulted coordinated : Bool) : Bool :=
  !modeActive || (informed && consulted && coordinated)

/-- Art. 41(1), second subparagraph: own procurement of additional quantities under an
    exclusivity clause. -/
def ownProcurementAllowed (exclusivityClause commissionAgrees allOthersConsulted
    undermines : Bool) : Bool :=
  !exclusivityClause || (commissionAgrees && allOthersConsulted && !undermines)

/-- Art. 41(2): the exclusivity clause binds new contracts concluded during the activation. -/
def clauseBinds (e : EmergencyAct) (contractDay : Date) (newContract : Bool) : Bool :=
  newContract && e.period.activeOn contractDay

/-- Art. 41(1): without the Commission's agreement, own procurement under a clause is barred. -/
theorem exclusivity_needs_commission (c u : Bool) :
    ownProcurementAllowed true false c u = false := by
  simp [ownProcurementAllowed]

end EuLaw.InternalMarket.IMERA
