import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments

/-!
# Directive (EU) 2018/1972 establishing the European Electronic Communications Code (EECC)

Source: OJ L 321, 17.12.2018, p. 36, ELI <http://data.europa.eu/eli/dir/2018/1972/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32018L1972>. Version used: the
consolidated text 02018L1972-20241018 retrieved from CELLAR on 11 December 2026, which includes
the only amending act, Directive (EU) 2022/2555 (NIS2, OJ L 333, 27.12.2022, p. 80: Arts. 40 and
41 deleted with effect from 18 October 2024, security of networks and services now under NIS2),
and the corrigenda OJ L 334, 27.12.2019, p. 164 and OJ L 419, 11.12.2020, p. 36.

## Legal status at 11 December 2026

* In force. Art. 126: entry into force on the third day following publication (17 December 2018),
  i.e. 20 December 2018. Art. 124(1): transposition and application from 21 December 2020.
* Digital Networks Act: the Commission proposed on 21 January 2026 a Regulation that would repeal
  Directive (EU) 2018/1972 and Regulation (EU) 2018/1971 and replace them with directly applicable
  rules. On 11 December 2026 it has not been adopted (the Council Presidency issued a progress
  report on 24 November 2026; no agreement between Parliament and Council was found). It is
  mentioned only, not modelled.

## Checked figures and rules

* Art. 12(2): the provision of networks or services, other than number-independent interpersonal
  communications services (NI-ICS), may be subject only to a general authorisation, without
  prejudice to rights of use for radio spectrum (Art. 46) and numbering resources (Art. 94).
* Art. 12(3): a Member State may require at most a notification; no explicit decision or other
  administrative act before exercising the rights.
* Art. 12(4): the notification is limited to points (a) to (h) (name, legal status and
  registration number, address, website, contact person, short description, Member States
  concerned, estimated start date); no additional or separate notification requirements.
* Art. 48(6): decision on individual rights of use for radio spectrum as soon as possible after
  receipt of the complete application and within six weeks for radio spectrum declared available
  in the National Frequency Allocation Plan. Art. 55(7): where competitive or comparative
  selection procedures are used, Member States may extend the six weeks for as long as necessary,
  by no longer than eight months.
* Art. 49(2): for harmonised wireless broadband spectrum granted for a limited period, regulatory
  predictability over at least 20 years; rights valid for at least 15 years and including, where
  necessary, an adequate extension. Art. 49(3): derogations (a) to (e); Art. 49(4): durations
  may be adjusted to ensure simultaneous expiry.
* Art. 84(1) and (3), Annex V: affordable adequate broadband internet access and voice
  communications at a fixed location; the adequate service must support at least the eleven
  services of Annex V.
* Art. 94(3) and (4): decision on numbering resources allocated for specific purposes within three
  weeks of the complete application, extendable by up to three further weeks for numbers of
  exceptional economic value granted by competitive or comparative selection.
* Art. 102(3): contract summary with at least points (a) to (f), free of charge, before
  conclusion; if impossible, without undue delay afterwards, and the contract becomes effective on
  the consumer's confirmation. Excluded: transmission services for machine-to-machine (M2M).
* Art. 105(1): maximum commitment period 24 months for consumer contracts other than NI-ICS and
  M2M transmission services; Member States may set shorter maxima; not for a separate instalment
  contract for the deployment of a physical connection. Art. 105(2): also for microenterprises,
  small enterprises and not-for-profit organisations unless they explicitly waived it.
* Art. 105(3): after automatic prolongation, termination at any time with at most one month of
  notice.
* Art. 105(6): compensation on early termination only for retained subsidised terminal equipment,
  at most the smaller of its pro rata temporis value and the remaining service fee.
* Art. 106(1): loss of internet access service during switching not more than one working day.
* Art. 106(3): right to port the number for at least one month after termination unless renounced.
* Art. 106(4): no direct charges to end-users for number portability.
* Art. 106(5): number activated within one working day from the date agreed with the end-user;
  loss of service at most one working day.
* Art. 106(8): Member States lay down rules on compensation of end-users for delays in porting.
* Art. 124(2): Art. 53(2) to (4) apply from 20 December 2018 for harmonised wireless broadband
  spectrum; Art. 54 applies from 31 December 2020.
* Art. 109(1), (2), (6): access to emergency services by '112' free of charge and without means of
  payment, for providers of number-based interpersonal communications services (NB-ICS) allowing
  calls to numbers; routing to the most appropriate PSAP; caller location free of charge.

## Corrections to the brief

* The brief placed porting within one working day in Art. 106(4) and (5). Art. 106(4) concerns
  cost-oriented pricing between providers and the ban on direct charges to end-users; the
  one-working-day rules are in Art. 106(5) (porting and loss of service) and Art. 106(1)
  (loss of internet access service during switching).

## Assumptions

* Art. 106(5) "within one working day from the date agreed": the latest lawful activation is the
  end of the first working day after the agreed date (`addWorkingDays` with one working day).
  Working days follow the holiday list of the Member State concerned (input `hol`). Activation
  before the agreed date is not treated as a breach of Art. 106(5) (`portingTimely` only checks
  the upper bound).
* Arts. 106(1) and (5) "loss of service ... shall not exceed one working day": a loss starting on
  day `start` is lawful if service is restored by the end of the first working day after `start`,
  so a loss from Friday to Monday counts as one working day.
* Art. 55(7) "extend the maximum period of six weeks ... by no longer than eight months": read as
  an extension of up to eight months added to the six weeks, so the outer limit is six weeks from
  the day eight months after the complete application. The narrower reading (eight months in
  total) is equally arguable.
* The six-week and three-week periods of Arts. 48(6) and 94(3) are computed with Reg 1182/71
  (period from the receipt of the complete application).
* Art. 49(2): `extensionYears` is the extension the right of use provides for (subject to the
  Art. 49(2) assessment); compliance is read as initial duration at least 15 years and initial
  plus extension at least 20 years.
* Art. 106(8) leaves the form of compensation to Member States; it is modelled as a national
  per-day amount with an optional cap.
* Art. 84: affordability is a national price ceiling (input); the Directive does not fix it.
* Art. 109(2): the 112 duty attaches to NB-ICS that allow calls to numbers; other emergency
  numbers and the delegated act under Art. 109(8) are not modelled.

Not modelled: the institutional and market-analysis chapters (Arts. 3 to 11, 26 to 39, 61 to 83),
spectrum coordination and peer review (Arts. 28, 35, 45 to 47, 50 to 60 except as above), access
and SMP obligations, universal service financing (Arts. 85 to 92), the rest of the end-user
chapter (Arts. 98 to 101, 103, 104, 107, 108, 110 to 116), Annexes I to IV and VI to XIII.
-/

namespace EuLaw.Digital.ElectronicCommunications

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments

/-! ## Timeline (Arts. 124 and 126) -/

/-- Art. 126: publication in OJ L 321 of 17 December 2018. -/
def published : Date := ⟨2018, 12, 17⟩

/-- Art. 126: entry into force on the third day following publication. -/
def entryIntoForce : Date := published.addDays 3

/-- Art. 124(1): national measures apply from 21 December 2020. -/
def applicationDate : Date := ⟨2020, 12, 21⟩

/-- Art. 124(2), first subparagraph: Art. 53(2) to (4) apply from 20 December 2018 for bands with
    harmonised wireless broadband conditions set by then. -/
def art53From : Date := ⟨2018, 12, 20⟩

/-- Art. 124(2), second subparagraph: measures complying with Art. 54 apply from
    31 December 2020. -/
def art54From : Date := ⟨2020, 12, 31⟩

/-! ## Services (Art. 2) -/

/-- Art. 2(4), (5), (6), (7): kinds of electronic communications services, with the
    M2M transmission services excluded from several end-user rules. -/
inductive Service where
  /-- Internet access service (Art. 2(4)(a)). -/
  | internetAccess
  /-- Number-based interpersonal communications service (Art. 2(6)). -/
  | numberBasedICS
  /-- Number-independent interpersonal communications service (Art. 2(7)). -/
  | numberIndependentICS
  /-- Transmission service used for machine-to-machine services. -/
  | m2mTransmission
  /-- Any other conveyance-of-signals service, e.g. broadcasting transmission. -/
  | otherTransmission
  deriving DecidableEq, Repr

/-- Art. 12(1): an activity is the provision of a network or of a service. -/
inductive Activity where
  /-- Provision of an electronic communications network. -/
  | network
  /-- Provision of an electronic communications service. -/
  | service (s : Service)
  deriving DecidableEq, Repr

/-! ## General authorisation (Art. 12) -/

/-- Art. 12(2): an activity falls under the general authorisation regime unless it is a
    number-independent interpersonal communications service. -/
def Activity.underGeneralAuthorisation : Activity → Bool
  | .service .numberIndependentICS => false
  | _ => true

/-- Art. 12(3): what a Member State may require before an undertaking starts. -/
inductive PriorRequirement where
  /-- Nothing. -/
  | none
  /-- A mere notification. -/
  | notification
  /-- An explicit decision or other administrative act. -/
  | explicitDecision
  deriving DecidableEq, Repr

/-- Art. 12(2) and (3): a prior requirement is lawful if it is nothing, or a notification for an
    activity under the general authorisation; an explicit decision is never lawful. -/
def priorRequirementLawful (a : Activity) : PriorRequirement → Bool
  | .none => true
  | .notification => a.underGeneralAuthorisation
  | .explicitDecision => false

/-- Art. 12(2): resources for which individual rights of use may be required. -/
inductive Resource where
  /-- Radio spectrum (Art. 46). -/
  | radioSpectrum
  /-- Numbering resources (Art. 94). -/
  | numbering
  /-- Any other resource or activity. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 12(2): individual rights of use only for radio spectrum and numbering resources. -/
def individualRightPermitted : Resource → Bool
  | .other => false
  | _ => true

/-- Art. 12(4): items of information a notification may contain. -/
inductive NotificationItem where
  /-- Point (a): name of the provider. -/
  | name
  /-- Point (b): legal status, form and registration number. -/
  | legalStatus
  /-- Point (c): geographical address of the main establishment and branches. -/
  | address
  /-- Point (d): website address. -/
  | website
  /-- Point (e): contact person and contact details. -/
  | contact
  /-- Point (f): short description of the networks or services. -/
  | description
  /-- Point (g): Member States concerned. -/
  | memberStates
  /-- Point (h): estimated date for starting the activity. -/
  | startDate
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 12(4): only points (a) to (h) may be required. -/
def NotificationItem.permitted : NotificationItem → Bool
  | .other => false
  | _ => true

/-- Art. 12(4), first and second subparagraphs: a notification template is lawful iff it asks only
    for points (a) to (h). -/
def notificationContentLawful (items : List NotificationItem) : Bool :=
  items.all NotificationItem.permitted

/-- Art. 12(4): a lawful template never asks for extra information. -/
theorem notification_no_other (items : List NotificationItem)
    (h : notificationContentLawful items = true) : NotificationItem.other ∉ items := by
  intro hm
  unfold notificationContentLawful at h
  have := List.all_eq_true.mp h _ hm
  simp [NotificationItem.permitted] at this

/-- Art. 12(2) and (3): no notification may be required for NI-ICS. -/
theorem nics_no_notification :
    priorRequirementLawful (.service .numberIndependentICS) .notification = false := rfl

/-- Art. 12(3): an explicit decision is never lawful. -/
theorem no_explicit_decision (a : Activity) :
    priorRequirementLawful a .explicitDecision = false := rfl

/-! ## Rights of use: procedure time limits (Arts. 48(6), 94(3), 94(4)) -/

/-- Art. 48(6) and 55(7): outer limit (day number) for the decision on rights of use for radio
    spectrum declared available in the National Frequency Allocation Plan: six weeks from the
    receipt of the complete application, or, for competitive or comparative selection procedures
    whose period the Member State extended, at most eight months more; `none` when only "as soon
    as possible" applies. -/
def spectrumDecisionDeadline (hol : List Date) (complete : Date) (declaredAvailable : Bool)
    (competitiveExtended : Bool) : Option Nat :=
  if declaredAvailable then
    some (periodEnd hol (if competitiveExtended then complete.addMonths 8 else complete) (.weeks 6))
  else none

/-- Art. 94(3) and (4): last day for the decision on numbering resources allocated for specific
    purposes: three weeks, plus an extension of up to three weeks (capped) for numbers of
    exceptional economic value; `none` outside specific-purpose numbers. -/
def numberDecisionDeadline (hol : List Date) (complete : Date) (specificPurpose : Bool)
    (extensionWeeks : Nat) : Option Nat :=
  if specificPurpose then some (periodEnd hol complete (.weeks (3 + min extensionWeeks 3)))
  else none

/-- Art. 48(6): the spectrum decision is due at least 42 days after the complete application. -/
theorem spectrumDeadline_ge (hol : List Date) (complete : Date) :
    ∃ d, spectrumDecisionDeadline hol complete true false = some d ∧ complete.toDays + 42 ≤ d := by
  refine ⟨periodEnd hol complete (.weeks 6), rfl, ?_⟩
  have := lastDay_le_periodEnd hol complete (.weeks 6)
  simp only [Period.lastDay] at this
  omega

/-- Art. 94(4): the extension cannot exceed three weeks. -/
theorem numberDeadline_extension_capped (hol : List Date) (c : Date) (e : Nat) (h : 3 ≤ e) :
    numberDecisionDeadline hol c true e = numberDecisionDeadline hol c true 3 := by
  simp only [numberDecisionDeadline, ↓reduceIte]
  rw [Nat.min_eq_right h]
  rfl

/-! ## Duration of rights of use for radio spectrum (Art. 49) -/

/-- Art. 49: an individual right of use for radio spectrum. -/
structure SpectrumRight where
  /-- Harmonised conditions for wireless broadband services (Decision 676/2002/EC). -/
  harmonisedWBB : Bool
  /-- Granted for a limited period. -/
  limitedPeriod : Bool
  /-- A duly justified derogation of Art. 49(3)(a) to (e) applies, or the duration was adjusted
      for simultaneous expiry under Art. 49(4). -/
  derogation : Bool
  /-- Initial duration in years. -/
  initialYears : Nat
  /-- Extension provided for, in years. -/
  extensionYears : Nat
  deriving DecidableEq, Repr

/-- Art. 49(2), (3) and (4): paragraph 2 applies to harmonised wireless broadband spectrum granted for
    a limited period, unless a derogation applies. -/
def SpectrumRight.art49_2Applies (r : SpectrumRight) : Bool :=
  r.harmonisedWBB && r.limitedPeriod && !r.derogation

/-- Art. 49(2): at least 15 years initially and, with the extension, at least 20 years of
    regulatory predictability. -/
def SpectrumRight.art49_2Compliant (r : SpectrumRight) : Bool :=
  !r.art49_2Applies || (decide (15 ≤ r.initialYears) && decide (20 ≤ r.initialYears + r.extensionYears))

/-- Art. 49(2), second subparagraph: the extension needed to reach 20 years. -/
def requiredExtension (initialYears : Nat) : Nat := 20 - initialYears

/-- Art. 49(2): a compliant right ensures 15 years initially and 20 years of predictability. -/
theorem predictability_20 (r : SpectrumRight) (ha : r.art49_2Applies = true)
    (hc : r.art49_2Compliant = true) :
    15 ≤ r.initialYears ∧ 20 ≤ r.initialYears + r.extensionYears := by
  unfold SpectrumRight.art49_2Compliant at hc
  rw [ha] at hc
  simp at hc
  exact hc

/-- Art. 49(2): from an initial 15 years or more, the required extension reaches 20 years and
    never exceeds five years. -/
theorem requiredExtension_spec (i : Nat) (h : 15 ≤ i) :
    20 ≤ i + requiredExtension i ∧ requiredExtension i ≤ 5 := by
  unfold requiredExtension; omega

/-- Art. 49(3), counterexample: under a derogation a ten-year right is compliant. -/
theorem derogation_short_right :
    SpectrumRight.art49_2Compliant ⟨true, true, true, 10, 0⟩ = true := rfl

/-! ## Universal service (Art. 84, Annex V) -/

/-- Annex V: the minimum set of services the adequate broadband service must support. -/
inductive AnnexVService where
  /-- (1) E-mail. -/
  | email
  /-- (2) Search engines. -/
  | searchEngines
  /-- (3) Basic training and education online tools. -/
  | education
  /-- (4) Online newspapers or news. -/
  | news
  /-- (5) Buying or ordering goods or services online. -/
  | shopping
  /-- (6) Job searching. -/
  | jobSearch
  /-- (7) Professional networking. -/
  | professionalNetworking
  /-- (8) Internet banking. -/
  | banking
  /-- (9) eGovernment. -/
  | eGovernment
  /-- (10) Social media and instant messaging. -/
  | socialMedia
  /-- (11) Calls and video calls (standard quality). -/
  | calls
  deriving DecidableEq, Repr

/-- Annex V: the list of the eleven services. -/
def annexV : List AnnexVService :=
  [.email, .searchEngines, .education, .news, .shopping, .jobSearch, .professionalNetworking,
   .banking, .eGovernment, .socialMedia, .calls]

/-- Annex V has eleven points. -/
theorem annexV_length : annexV.length = 11 := rfl

/-- Art. 84(1): an offer of broadband internet access and voice communications. -/
structure BroadbandOffer where
  /-- Annex V services the bandwidth supports. -/
  supported : List AnnexVService
  /-- Monthly price in cents. -/
  monthlyPriceCents : Nat
  /-- Provided at a fixed location. -/
  atFixedLocation : Bool
  /-- Includes voice communications services. -/
  voice : Bool
  deriving DecidableEq, Repr

/-- Art. 84(3): adequate iff it supports every Annex V service. -/
def BroadbandOffer.adequate (o : BroadbandOffer) : Bool := annexV.all (o.supported.contains ·)

/-- Art. 84(1): affordable in light of national conditions, here a national price ceiling. -/
def BroadbandOffer.affordable (ceilingCents : Nat) (o : BroadbandOffer) : Bool :=
  decide (o.monthlyPriceCents ≤ ceilingCents)

/-- Art. 84(1): the offer meets the universal service requirement. -/
def BroadbandOffer.art84Satisfied (ceilingCents : Nat) (o : BroadbandOffer) : Bool :=
  o.atFixedLocation && o.voice && o.adequate && o.affordable ceilingCents

/-- Art. 84(1): a higher national ceiling never makes an affordable offer unaffordable. -/
theorem affordable_mono (o : BroadbandOffer) {a b : Nat} (hab : a ≤ b)
    (h : o.affordable a = true) : o.affordable b = true := by
  unfold BroadbandOffer.affordable at *
  simp at *
  omega

/-! ## Contract information and summary (Art. 102) -/

/-- Art. 102(3), points (a) to (f): content of a contract summary. -/
structure ContractSummary where
  /-- (a) Name, address and contact information of the provider. -/
  providerContact : Bool
  /-- (b) Main characteristics of each service. -/
  mainCharacteristics : Bool
  /-- (c) Prices for activation and recurring or consumption charges. -/
  prices : Bool
  /-- (d) Duration and conditions for renewal and termination. -/
  durationAndTermination : Bool
  /-- (e) Design for end-users with disabilities. -/
  accessibility : Bool
  /-- (f) Internet access: summary of Art. 4(1)(d), (e) of Regulation 2015/2120. -/
  internetAccessInfo : Bool
  /-- Provided free of charge. -/
  freeOfCharge : Bool
  deriving DecidableEq, Repr

/-- Art. 102(1) and (3): the summary duty applies to every service except M2M transmission. -/
def summaryRequired (s : Service) : Bool := s != .m2mTransmission

/-- Art. 102(3): a summary is complete; point (c) only where paid by direct monetary payment and
    point (f) only for internet access services. -/
def ContractSummary.complete (s : Service) (directPayment : Bool) (c : ContractSummary) : Bool :=
  c.providerContact && c.mainCharacteristics && (!directPayment || c.prices) &&
    c.durationAndTermination && c.accessibility &&
    (s != .internetAccess || c.internetAccessInfo) && c.freeOfCharge

/-- Art. 102(3), fourth subparagraph: the contract is effective when the summary was given before
    conclusion, or otherwise once the consumer confirmed after receiving it. -/
def contractEffective (summaryBeforeConclusion confirmedAfterReceipt : Bool) : Bool :=
  summaryBeforeConclusion || confirmedAfterReceipt

/-! ## Contract duration and termination (Art. 105) -/

/-- Art. 105(1), (2): the end-user party to the contract. -/
inductive EndUser where
  /-- A consumer. -/
  | consumer
  /-- A microenterprise, small enterprise or not-for-profit organisation; `waived` if it
      explicitly agreed to waive Art. 105(1). -/
  | microSmallNfp (waived : Bool)
  /-- Any other end-user. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 105(2): end-users protected by Art. 105(1). -/
def EndUser.protected105 : EndUser → Bool
  | .consumer => true
  | .microSmallNfp w => !w
  | .other => false

/-- Art. 105(1): a contract for a publicly available electronic communications service. -/
structure Contract where
  /-- The service. -/
  service : Service
  /-- The end-user. -/
  endUser : EndUser
  /-- Commitment period in months. -/
  commitmentMonths : Nat
  /-- Separate instalment contract exclusively for deploying a physical connection. -/
  connectionInstalment : Bool
  deriving DecidableEq, Repr

/-- Art. 105(1), (2): the 24-month cap applies to protected end-users, services other than NI-ICS
    and M2M transmission, and not to a separate connection instalment contract. -/
def Contract.art105_1Applies (c : Contract) : Bool :=
  c.endUser.protected105 && c.service != .numberIndependentICS &&
    c.service != .m2mTransmission && !c.connectionInstalment

/-- Art. 105(1): the maximum commitment, 24 months or a shorter national maximum. -/
def maxCommitment : Option Nat → Nat
  | none => 24
  | some n => min n 24

/-- Art. 105(1): the maximum never exceeds 24 months. -/
theorem maxCommitment_le_24 (cap : Option Nat) : maxCommitment cap ≤ 24 := by
  cases cap with
  | none => exact Nat.le_refl 24
  | some n => exact Nat.min_le_right n 24

/-- Art. 105(1): the commitment period is lawful. -/
def Contract.commitmentLawful (cap : Option Nat) (c : Contract) : Bool :=
  !c.art105_1Applies || decide (c.commitmentMonths ≤ maxCommitment cap)

/-- Art. 105(1): a lawful covered contract never commits the end-user for more than 24 months. -/
theorem commitment_le_24 (cap : Option Nat) (c : Contract) (ha : c.art105_1Applies = true)
    (hl : c.commitmentLawful cap = true) : c.commitmentMonths ≤ 24 := by
  unfold Contract.commitmentLawful at hl
  rw [ha] at hl
  simp at hl
  exact Nat.le_trans hl (maxCommitment_le_24 cap)

/-- Art. 105(1), counterexample: an NI-ICS contract with a 36-month commitment is not caught. -/
theorem nics_long_commitment :
    Contract.commitmentLawful none ⟨.numberIndependentICS, .consumer, 36, false⟩ = true := rfl

/-- Art. 105(1), second subparagraph, counterexample: a separate 48-month instalment contract for
    a fibre connection is not caught. -/
theorem instalment_not_caught :
    Contract.commitmentLawful none ⟨.internetAccess, .consumer, 48, true⟩ = true := rfl

/-- Art. 105(1), non-vacuity: a 24-month consumer internet contract is lawful, a 25-month one is
    not. -/
theorem commitment_witness :
    Contract.commitmentLawful none ⟨.internetAccess, .consumer, 24, false⟩ = true ∧
    Contract.commitmentLawful none ⟨.internetAccess, .consumer, 25, false⟩ = false :=
  ⟨rfl, rfl⟩

/-- Art. 105(3): after automatic prolongation, the notice period is at most one month. -/
def prolongedNoticeLawful (noticeMonths : Nat) : Bool := decide (noticeMonths ≤ 1)

/-- Art. 105(6): compensation for retained subsidised terminal equipment, the smaller of its pro
    rata temporis value and the remaining service fee (in cents). -/
def terminalCompensation (proRataCents remainingFeeCents : Nat) : Nat :=
  min proRataCents remainingFeeCents

/-- Art. 105(6): the compensation is bounded by both amounts. -/
theorem terminalCompensation_le (p r : Nat) :
    terminalCompensation p r ≤ p ∧ terminalCompensation p r ≤ r :=
  ⟨Nat.min_le_left p r, Nat.min_le_right p r⟩

/-! ## Switching and number portability (Art. 106) -/

/-- Art. 106(5): latest day (day number) for activating a ported number, one working day from the
    date agreed with the end-user. -/
def portingDeadline (hol : List Date) (agreed : Date) : Nat :=
  addWorkingDays hol agreed.toDays 1

/-- Art. 106(5): activation on time. -/
def portingTimely (hol : List Date) (agreed activated : Date) : Bool :=
  decide (activated.toDays ≤ portingDeadline hol agreed)

/-- Art. 106(5): the deadline is the first working day after the agreed date. -/
theorem portingDeadline_eq (hol : List Date) (agreed : Date) :
    portingDeadline hol agreed = nextWorkingDay hol (agreed.toDays + 1) := rfl

/-- Art. 106(5): the deadline is a working day, strictly after the agreed date. -/
theorem portingDeadline_spec (hol : List Date) (agreed : Date) :
    isWorkingDay hol (portingDeadline hol agreed) = true ∧
    agreed.toDays + 1 ≤ portingDeadline hol agreed :=
  ⟨addWorkingDays_isWorking hol _ 0, le_addWorkingDays hol _ 1⟩

/-- Art. 106(5): exactly one working day: no working day lies strictly between the agreed date
    and the deadline. -/
theorem portingDeadline_one_working_day (hol : List Date) (agreed : Date) (x : Nat)
    (h1 : agreed.toDays + 1 ≤ x) (h2 : x < portingDeadline hol agreed) :
    isWorkingDay hol x = false :=
  nextWorkingDay_min hol h1 h2

/-- Art. 106(5): activation on the agreed date itself is always timely. -/
theorem porting_sameDay_timely (hol : List Date) (agreed : Date) :
    portingTimely hol agreed agreed = true := by
  have := (portingDeadline_spec hol agreed).2
  unfold portingTimely
  simp
  omega

/-- Art. 106(1) and (5): loss of service from day `start` to day `stop` lasts at most one working
    day. -/
def serviceLossLawful (hol : List Date) (start stop : Nat) : Bool :=
  decide (stop ≤ addWorkingDays hol start 1)

/-- Art. 106(3): the end of the minimum period (one month after termination) during which the
    number can still be ported. -/
def portRightUntil (termination : Date) : Date := termination.addMonths 1

/-- Art. 106(3): a porting request after termination must be honoured. -/
def mustPortAfterTermination (renounced : Bool) (termination request : Date) : Bool :=
  !renounced && decide (request ≤ portRightUntil termination)

/-- Art. 106(4): no direct charge to the end-user for number portability. -/
def portingChargeLawful (chargeCents : Nat) : Bool := chargeCents == 0

/-- Art. 106(8): a national compensation rule for delayed porting. -/
structure CompensationRule where
  /-- Amount per day of delay, in cents. -/
  perDayCents : Nat
  /-- Optional cap, in cents. -/
  capCents : Option Nat
  deriving DecidableEq, Repr

/-- Art. 106(5) and (8): days of delay beyond the porting deadline. -/
def delayDays (hol : List Date) (agreed activated : Date) : Nat :=
  activated.toDays - portingDeadline hol agreed

/-- Art. 106(8): compensation owed under the national rule. -/
def portingCompensation (rule : CompensationRule) (hol : List Date) (agreed activated : Date) :
    Nat :=
  match rule.capCents with
  | none => rule.perDayCents * delayDays hol agreed activated
  | some c => min (rule.perDayCents * delayDays hol agreed activated) c

/-- Art. 106(8): a later activation never reduces the delay. -/
theorem delayDays_mono (hol : List Date) (agreed : Date) {a b : Date}
    (h : a.toDays ≤ b.toDays) : delayDays hol agreed a ≤ delayDays hol agreed b := by
  unfold delayDays; omega

/-- Art. 106(5) and (8): no compensation for timely porting. -/
theorem compensation_zero_if_timely (rule : CompensationRule) (hol : List Date)
    (agreed activated : Date) (h : portingTimely hol agreed activated = true) :
    portingCompensation rule hol agreed activated = 0 := by
  have hd : delayDays hol agreed activated = 0 := by
    unfold portingTimely at h
    unfold delayDays
    simp at h
    omega
  unfold portingCompensation
  rw [hd, Nat.mul_zero]
  cases rule.capCents <;> simp

/-! ## Emergency communications (Art. 109) -/

/-- Art. 109(1), (2), (6): features of the access to emergency services offered by a provider. -/
structure EmergencyAccess where
  /-- '112' reachable free of charge. -/
  freeOfCharge : Bool
  /-- Without having to use any means of payment. -/
  noPaymentMeans : Bool
  /-- Routed to the most appropriate PSAP. -/
  routedToPSAP : Bool
  /-- Caller location transmitted free of charge without delay. -/
  callerLocation : Bool
  deriving DecidableEq, Repr

/-- Art. 109(2): the duty applies to NB-ICS allowing calls to numbers in a numbering plan. -/
def emergencyDutyApplies (s : Service) (allowsCallsToNumbers : Bool) : Bool :=
  s == .numberBasedICS && allowsCallsToNumbers

/-- Art. 109(1), (2), (6): compliance with the emergency access duty. -/
def emergencyCompliant (s : Service) (allowsCallsToNumbers : Bool) (e : EmergencyAccess) : Bool :=
  !emergencyDutyApplies s allowsCallsToNumbers ||
    (e.freeOfCharge && e.noPaymentMeans && e.routedToPSAP && e.callerLocation)

/-- Art. 109(2): NI-ICS are not bound by the 112 access duty. -/
theorem nics_no_emergency_duty (b : Bool) :
    emergencyDutyApplies .numberIndependentICS b = false := by
  cases b <;> rfl

/-- Art. 109(1): a covered provider charging for 112 calls is not compliant. -/
theorem paid_112_not_compliant (e : EmergencyAccess) (h : e.freeOfCharge = false) :
    emergencyCompliant .numberBasedICS true e = false := by
  unfold emergencyCompliant
  simp [h, emergencyDutyApplies]

end EuLaw.Digital.ElectronicCommunications
