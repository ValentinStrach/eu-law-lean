import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Competition.MergerThresholds

/-!
# Regulation (EU) 2023/1781: the Chips Act

Regulation (EU) 2023/1781 of the European Parliament and of the Council of 13 September 2023
establishing a framework of measures for strengthening Europe's semiconductor ecosystem and
amending Regulation (EU) 2021/694 (Chips Act), OJ L 229, 18.9.2023, p. 1,
ELI <http://data.europa.eu/eli/reg/2023/1781/oj>, CELEX 32023R1781.

Version used: the original text 32023R1781, retrieved from CELLAR on 11 December 2026. CELLAR
records no amending act and no corrigendum, and links no judgment of the Court of Justice to
the Regulation; none is cited here. The amounts that Art. 39 inserts into Regulation (EU)
2021/694 (Digital Europe Programme) are modelled as inserted by Art. 39; later amendments of
Regulation 2021/694 were not checked.

Pending proposals were not checked against their text; none is modelled.

## Modelled

* Dates: entry into force (Art. 41), start of the delegation of power (Art. 37(2)), evaluation
  reports (Art. 40(1)).
* Chips for Europe Initiative: duration and funding (Art. 3), operational objectives and the
  split between the Digital Europe Programme and Horizon Europe (Art. 4(2), (3)),
  implementation by the Chips Joint Undertaking (Art. 12(1)), the Digital Europe envelope as
  amended by Art. 39, pilot lines (Art. 2(7)).
* European chips infrastructure consortiums (ECIC): founding members, joining and observers
  (Art. 7(2)), notification of and objection to statute amendments (Art. 7(7)), liability of
  members and of the Union (Art. 8), applicable law (Art. 9(1)), insolvency (Art. 10(2)).
* First-of-a-kind facilities (Art. 2(11)), integrated production facilities (Art. 13), open EU
  foundries (Art. 14), applications, decision deadline, duration, review and repeal of the
  status, and the survival of the Art. 26(1) obligation after repeal (Art. 15), public interest
  (Arts. 16(1) and 17(3)), permit granting (Art. 18).
* Monitoring: voluntary information requests (Arts. 19(5), 20(3) and (4)), review of early
  warning indicators (Art. 19(3)).
* Alerts and preventive action (Art. 22(2)), conditions for and duration, prolongation and
  termination of the crisis stage, reporting and updating the mapping (Art. 23), the emergency
  toolbox restricted to the crisis stage and, for Arts. 26 and 27, to critical sectors
  (Art. 24(1), (2), Annex IV).
* Information gathering (Art. 25), priority-rated orders (Art. 26), common purchasing
  (Art. 27).
* Voting in the European Semiconductor Board (Arts. 29(2) and 30(4)), single point of contact
  (Art. 31(3)), confidentiality (Art. 32(2), (5)).
* Penalties: grounds and caps (Art. 33), limitation for imposition (Art. 34) and enforcement
  (Art. 35), right to be heard (Art. 36(2), (3)), objection period for delegated acts
  (Art. 37(6)), committee procedure (Art. 38).

Not modelled: the general objectives (Art. 1), the content of the Initiative and synergies
(Arts. 5 and 6, Annexes I to III), the competence centres (Art. 11), the strategic mapping
itself (Art. 19(1), (2), (4)), key market actors (Art. 21), the tasks and operation of the
European Semiconductor Board (Arts. 28 and 30 other than voting).

## Checked figures and rules

* Art. 2(7): a pilot line addresses technology readiness levels 3 to 8.
* Art. 2(11): a first-of-a-kind facility is new or substantially upgraded and provides
  innovation not yet substantively present or committed to be built within the Union.
* Art. 3(1): the Initiative runs for the MFF 2021-2027; Art. 3(2): at most EUR 1 725 000 000
  (indicative) from Horizon Europe and EUR 1 575 000 000 from the Digital Europe Programme.
* Art. 4(2): five operational objectives; Art. 4(3): capacity building financed by the Digital
  Europe Programme, research and innovation by Horizon Europe.
* Art. 7(2)(d): at least three founding members, from at least three Member States; Art. 7(7):
  amendments notified within 10 days of adoption, Commission objection within 60 days of
  receipt.
* Art. 8(2): members liable up to their contributions unless the statutes provide a fixed
  liability above them or unlimited liability; Art. 8(3): the Union is not liable.
* Art. 12(1): operational objectives 1 to 4 entrusted to the Chips Joint Undertaking.
* Arts. 13(2), 14(2): first-of-a-kind at the time of the application; Arts. 13(3), 14(3): four
  requirements; Art. 14(1): an open EU foundry offers production capacity to unrelated
  undertakings; Art. 14(4): functional separation of design and manufacturing.
* Art. 15(3): decision within six months of receipt of a complete application; duration set on
  the predicted lifetime; Art. 15(7): repeal for incorrect information or persistent
  non-fulfilment, after consulting the Board; Art. 15(8): after repeal the Art. 26(1)
  obligation remains for the duration initially foreseen or as reviewed.
* Art. 18(2): highest national significance only where national law has such a status.
* Art. 19(3): early warning indicators reviewed at least every two years.
* Art. 23(1): two cumulative conditions; Art. 23(3): crisis stage activated by Council
  implementing act (qualified majority) for at most 12 months; reports at least every three
  months; Art. 23(4): prolongation, limited and specified, once or more; Art. 23(7): measures
  under Arts. 25 to 27 cease immediately on expiry or early termination; Art. 23(8): mapping
  updated within six months after expiry.
* Art. 27(1): common purchasing on request of two or more Member States.
* Art. 33(3): fines at most EUR 300 000 (point (a)), EUR 150 000 (point (b)), EUR 50 000 for an
  SME; Art. 33(4): periodic penalty payments at most 1.5 % of the current daily turnover per
  working day of non-compliance (0.5 % for an SME).
* Art. 34(1): two, two and three years; Art. 34(5): absolute limit twice the period, extended by
  the time of court proceedings; Art. 35(1): three years from the final decision.
* Art. 36(2): at least 14 days for observations.
* Art. 37(2): delegation from 19 September 2023; Art. 37(6): two months, extended by two.
* Art. 40(1): first evaluation report by 20 September 2026, then every four years.
* Art. 41: entry into force on the third day following publication on 18 September 2023, that
  is on 21 September 2023.

## Assumptions

* Art. 37(2) dates the delegation from 19 September 2023, two days before entry into force on
  21 September 2023 (Art. 41); the dates are modelled as written.
* Art. 7(2)(d): "from at least three Member States" is read as applying to every combination of
  founding members; a Member State that is a member counts as being from itself.
* Art. 7(2)(e): a Member State providing no financial or non-financial contribution joins as an
  observer; other Member States and legal entities join as members.
* Art. 7(7): "take effect after" the expiry, waiver or revocation is read as from the next day.
* Art. 8(2): a "fixed liability above their respective contributions" is an extra amount on top
  of the contribution.
* Art. 13(1): an integrated production facility is located in the Union, also when it produces
  equipment or key components.
* Art. 15(7) refers to "the procedure in paragraph 5" (the operator's request for review);
  paragraph 6 (opportunity to comment and propose measures) seems meant. The condition is kept
  as a Boolean input `priorProcedureCompleted` covering whichever procedure applies.
* Art. 15: the duration of the status is counted in whole years from the decision.
* Art. 23(3): the duration in the Council implementing act is counted in months from the
  activation date; the stage is active from that date up to, excluding, the day the duration
  ends. Art. 23(8): "expiry of the duration" is read as the end of the stage, also after an
  early termination.
* Art. 33(3): the EUR 50 000 cap for SMEs applies to fines under both points (a) and (b).
* Art. 33(4): working days are counted with `Reg1182_71.isWorkingDay` from the date set in the
  decision (included) to the day of compliance (excluded); the cap per day is rounded down to
  the cent.
* Arts. 34 and 35: periods run under Regulation 1182/71 from the day of the infringement, of the
  last interruption or of the final decision; the time of suspension is added in days.
* Art. 26(7): the liability exclusion is measured as a quantity of breached obligations, of
  which the necessary part is excluded.
-/

namespace EuLaw.InternalMarket.ChipsAct

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal
open EuLaw.Competition (MemberState)

/-! ## Dates (Arts. 37, 40, 41) -/

/-- Art. 41: publication in OJ L 229 of 18 September 2023. -/
def published : Date := ⟨2023, 9, 18⟩

/-- Art. 41: entry into force on the third day following publication. -/
def inForce : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 41: the Regulation entered into force on 21 September 2023. -/
theorem inForce_eq : inForce = ⟨2023, 9, 21⟩ := by decide

/-- Art. 37(2): the delegation of power runs from 19 September 2023. -/
def delegationStart : Date := ⟨2023, 9, 19⟩

/-- Arts. 37(2) and 41: the stated start of the delegation precedes entry into force. -/
theorem delegationStart_before_inForce : delegationStart < inForce := by decide

/-- Art. 40(1): due date of the `k`-th evaluation report (k = 0 is the first, by
    20 September 2026, then every four years). -/
def evaluationDue (k : Nat) : Date := ⟨2026 + 4 * k, 9, 20⟩

/-- Art. 40(1): each report is due after the previous one. -/
theorem evaluationDue_key_lt (k : Nat) : (evaluationDue k).key < (evaluationDue (k + 1)).key := by
  simp only [evaluationDue, Date.key]; omega

/-! ## Chips for Europe Initiative (Arts. 2(7), 3, 4, 12, 39) -/

/-- Art. 3(2): maximum indicative amount from Horizon Europe, EUR 1 725 000 000, in cents. -/
def horizonEuropeCents : Nat := 172500000000

/-- Art. 3(2): maximum indicative amount from the Digital Europe Programme (Specific Objective
    6), EUR 1 575 000 000, in cents. -/
def digitalEuropeCents : Nat := 157500000000

/-- Art. 3(2): total indicative funding of the Initiative. -/
def initiativeFundingCents : Nat := horizonEuropeCents + digitalEuropeCents

/-- Art. 3(2): EUR 3 300 000 000 in all. -/
theorem initiativeFunding_eq : initiativeFundingCents = 330000000000 := by decide

/-- Art. 3(1): the Initiative runs for the Multiannual Financial Framework 2021-2027. -/
def initiativeYear (y : Nat) : Bool := 2021 ≤ y && y ≤ 2027

/-- Art. 4(2): the five operational objectives of the Initiative. -/
inductive OperationalObjective where
  /-- Art. 4(2)(a): advanced design capacities. -/
  | design
  /-- Art. 4(2)(b): advanced pilot lines. -/
  | pilotLines
  /-- Art. 4(2)(c): quantum chips. -/
  | quantumChips
  /-- Art. 4(2)(d): network of competence centres. -/
  | competenceCentres
  /-- Art. 4(2)(e): Chips Fund activities. -/
  | chipsFund
  deriving DecidableEq, Repr

/-- Art. 12(1) and Art. 4(2)(e): who implements an operational objective. -/
inductive Implementer where
  /-- Art. 12(1): the Chips Joint Undertaking, through its work programme. -/
  | chipsJointUndertaking
  /-- Art. 4(2)(e): a blending facility under the InvestEU Fund and the European Innovation
      Council. -/
  | investEUAndEIC
  deriving DecidableEq, Repr

/-- Art. 12(1): operational objectives 1 to 4 are entrusted to the Chips Joint Undertaking;
    Art. 4(2)(e): objective 5 goes through InvestEU and the EIC. -/
def implementer : OperationalObjective → Implementer
  | .chipsFund => .investEUAndEIC
  | _ => .chipsJointUndertaking

/-- Art. 4(3): kinds of activity under the operational objectives. -/
inductive Activity where
  /-- Capacity building. -/
  | capacityBuilding
  /-- Related research and innovation. -/
  | researchAndInnovation
  deriving DecidableEq, Repr

/-- Art. 3(2): the two funding programmes. -/
inductive Programme where
  /-- Regulation (EU) 2021/694. -/
  | digitalEurope
  /-- Regulation (EU) 2021/695. -/
  | horizonEurope
  deriving DecidableEq, Repr

/-- Art. 4(3): capacity building is financed by the Digital Europe Programme, research and
    innovation by Horizon Europe. -/
def fundedBy : Activity → Programme
  | .capacityBuilding => .digitalEurope
  | .researchAndInnovation => .horizonEurope

/-- Art. 2(7): a pilot line addresses technology readiness levels 3 to 8. -/
def pilotLineTRL (trl : Nat) : Bool := 3 ≤ trl && trl ≤ 8

/-- Art. 39(3): Digital Europe envelope for 2021-2027 as amended, EUR 8 168 000 000, in
    euros. -/
def depEnvelopeEuros : Nat := 8168000000

/-- Art. 39(3): indicative distribution over Specific Objectives 1 to 6 (in euros), as
    inserted into Art. 9(2) of Regulation 2021/694. -/
def depDistributionEuros : List Nat :=
  [2019914000, 1663956000, 1399566000, 507347000, 1002217000, 1575000000]

/-- Art. 39(3): the six amounts add up to the envelope. -/
theorem depDistribution_sum : depDistributionEuros.sum = depEnvelopeEuros := by decide

/-- Arts. 3(2) and 39(3): Specific Objective 6 receives the amount set in Art. 3(2). -/
theorem dep_so6_eq_art3 : depDistributionEuros.getLast? = some (digitalEuropeCents / 100) := by
  decide

/-! ## European chips infrastructure consortiums (Arts. 7 to 10) -/

/-- Art. 7(2)(d): a founding member of an ECIC. -/
structure FoundingMember where
  /-- The Member State that is the member or where the legal entity is from. -/
  country : MemberState
  /-- Whether the member is a Member State (otherwise a public or private legal entity). -/
  isMemberState : Bool
  deriving DecidableEq, Repr

/-- Art. 7(2)(d): at least three founding members, from at least three Member States. -/
def validFounding (ms : List FoundingMember) : Bool :=
  3 ≤ ms.length && 3 ≤ (ms.map (·.country)).eraseDups.length

/-- Art. 7(2)(d): a valid ECIC has at least three founding members. -/
theorem validFounding_three (ms : List FoundingMember) (h : validFounding ms = true) :
    3 ≤ ms.length := by
  by_cases hm : 3 ≤ ms.length
  · exact hm
  · simp [validFounding, hm] at h

/-- Art. 7(2)(e): who asks to join an ECIC after its establishment. -/
inductive Joiner where
  /-- A Member State, with or without a financial or non-financial contribution. -/
  | memberState (contributes : Bool)
  /-- A public or private legal entity. -/
  | legalEntity
  deriving DecidableEq, Repr

/-- Art. 7(2)(e): capacity in which a joiner takes part. -/
inductive JoinRole where
  /-- Member. -/
  | member
  /-- Observer without voting rights. -/
  | observer
  deriving DecidableEq, Repr

/-- Art. 7(2)(e): Member States join as members at any time, legal entities on fair and
    reasonable terms, and Member States without contribution as observers. -/
def joinRole : Joiner → JoinRole
  | .memberState true => .member
  | .memberState false => .observer
  | .legalEntity => .member

/-- Art. 7(2)(e): observers have no voting rights. -/
def hasVote : JoinRole → Bool
  | .member => true
  | .observer => false

/-- Art. 7(7): last day for notifying a statute amendment, 10 days after adoption. -/
def amendmentNotificationDeadline (hol : List Date) (adoption : Date) : Nat :=
  periodEnd hol adoption (.days 10)

/-- Art. 7(7): last day for the Commission's objection, 60 days after receipt. -/
def objectionDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.days 60)

/-- Art. 7(7): the Commission's reaction to a notified amendment. -/
inductive CommissionReaction where
  /-- No objection within the period. -/
  | silent
  /-- The Commission waived its right to object on that day. -/
  | waived (on : Date)
  /-- The Commission objected and maintains its objection. -/
  | objected
  /-- The Commission revoked its objection on that day. -/
  | objectionRevoked (on : Date)
  deriving DecidableEq, Repr

/-- Art. 7(7), third subparagraph: day number from which a statute amendment takes effect;
    `none` while an objection stands. -/
def amendmentEffectiveFrom (hol : List Date) (receipt : Date) : CommissionReaction → Option Nat
  | .silent => some (objectionDeadline hol receipt + 1)
  | .waived d => some (d.toDays + 1)
  | .objected => none
  | .objectionRevoked d => some (d.toDays + 1)

/-- Art. 7(7): without a waiver, an amendment never takes effect within 60 days of
    receipt. -/
theorem silent_after_sixty (hol : List Date) (receipt : Date) (n : Nat)
    (h : amendmentEffectiveFrom hol receipt .silent = some n) : receipt.toDays + 60 < n := by
  simp only [amendmentEffectiveFrom, Option.some.injEq] at h
  have := days_le_periodEnd hol receipt 60
  unfold objectionDeadline at h
  omega

/-- Art. 8(2): extent of a member's liability for the ECIC's debts under the statutes. -/
inductive MemberLiability where
  /-- Default: limited to the member's contribution. -/
  | limitedToContribution
  /-- A fixed liability of that amount (cents) above the contribution. -/
  | fixedAbove (extraCents : Nat)
  /-- Unlimited liability. -/
  | unlimited
  deriving DecidableEq, Repr

/-- Art. 8(2): cap on a member's liability in cents; `none` means unlimited. -/
def memberLiabilityCap (contributionCents : Nat) : MemberLiability → Option Nat
  | .limitedToContribution => some contributionCents
  | .fixedAbove x => some (contributionCents + x)
  | .unlimited => none

/-- Art. 8(2): the statutes can only raise a member's liability above its contribution. -/
theorem contribution_le_cap (c cap : Nat) (l : MemberLiability)
    (h : memberLiabilityCap c l = some cap) : c ≤ cap := by
  cases l <;> simp [memberLiabilityCap] at h <;> omega

/-- Art. 8(3): the Union is not liable for an ECIC's debts. -/
def unionLiableForECIC : Bool := false

/-- Art. 9(1): the sources governing the setting-up and functioning of an ECIC. -/
inductive ECICLaw where
  /-- Art. 9(1)(a): Union law, in particular this Regulation. -/
  | unionLaw
  /-- Art. 9(1)(b): national law of the Member State of the statutory seat. -/
  | seatLaw
  /-- Art. 9(1)(c): the statutes and their implementing rules. -/
  | statutes
  deriving DecidableEq, Repr

/-- Art. 9(1): the governing source for a matter, by how far Union law regulates it; Art. 10(2):
    insolvency follows the law of the seat. -/
def governingLaw (fullyRegulatedByUnionLaw insolvency : Bool) : ECICLaw :=
  if insolvency then .seatLaw else if fullyRegulatedByUnionLaw then .unionLaw else .seatLaw

/-! ## First-of-a-kind facilities, IPFs and open EU foundries (Arts. 2(11), 13 to 18) -/

/-- Art. 2(11) and Art. 13(1): what the facility produces. -/
inductive FacilityActivity where
  /-- Semiconductor manufacturing (Art. 2(15)), front-end or back-end. -/
  | semiconductorManufacturing
  /-- Equipment or key components for such equipment predominantly used in semiconductor
      manufacturing. -/
  | equipmentOrKeyComponents
  deriving DecidableEq, Repr

/-- Arts. 2(11), 13 and 14: facts about a facility. -/
structure Facility where
  /-- Art. 2(11): what the facility produces. -/
  activity : FacilityActivity := .semiconductorManufacturing
  /-- Art. 2(11): new or substantially upgraded. -/
  newOrSubstantiallyUpgraded : Bool := true
  /-- Art. 2(11): innovation in process or product not yet substantively present or committed
      to be built within the Union. -/
  novelInUnion : Bool := true
  /-- Arts. 13(1), 14(1): located in the Union. -/
  inUnion : Bool := true
  /-- Art. 14(1): offers production capacity to unrelated undertakings. -/
  offersCapacityToUnrelated : Bool := false
  /-- Art. 14(4): functional separation of design and manufacturing. -/
  functionalSeparation : Bool := false
  /-- Arts. 13(3)(a), 14(3)(a): clear positive spill-over impact on the Union value chain. -/
  positiveSpillover : Bool := true
  /-- Arts. 13(3)(b), 14(3)(b): assurance of no extraterritorial public service obligations of
      third countries undermining Art. 26(1), and commitment to inform the Commission. -/
  noThirdCountryPSO : Bool := true
  /-- Arts. 13(3)(c), 14(3)(c): investment in continued innovation in the Union. -/
  continuedInnovation : Bool := true
  /-- Arts. 13(3)(d), 14(3)(d): support for the talent pipeline. -/
  talentPipeline : Bool := true
  deriving DecidableEq, Repr

/-- Art. 2(11): first-of-a-kind facility. -/
def firstOfAKind (f : Facility) : Bool := f.newOrSubstantiallyUpgraded && f.novelInUnion

/-- Art. 15(1): the two statuses. -/
inductive Status where
  /-- Art. 13: integrated production facility. -/
  | integratedProductionFacility
  /-- Art. 14: open EU foundry. -/
  | openEUFoundry
  deriving DecidableEq, Repr

/-- Arts. 13(1), (2) and 14(1), (2): the facility fits the status sought; an open EU foundry is
    a semiconductor manufacturing facility offering capacity to unrelated undertakings. -/
def fitsStatus : Status → Facility → Bool
  | .integratedProductionFacility, f => firstOfAKind f && f.inUnion
  | .openEUFoundry, f =>
      firstOfAKind f && f.inUnion && f.activity == .semiconductorManufacturing &&
        f.offersCapacityToUnrelated

/-- Arts. 13(3) and 14(3), (4): the four requirements, plus functional separation for an open
    EU foundry. -/
def meetsRequirements (s : Status) (f : Facility) : Bool :=
  f.positiveSpillover && f.noThirdCountryPSO && f.continuedInnovation && f.talentPipeline &&
    (s != .openEUFoundry || f.functionalSeparation)

/-- Art. 15(2): an application for the status. -/
structure Application where
  /-- Status sought. -/
  status : Status
  /-- The facility, with the commitments of Art. 13(3) or 14(3). -/
  facility : Facility
  /-- Art. 15(2)(b): business plan on financial and technical viability. -/
  businessPlan : Bool := true
  /-- Art. 15(2)(c): proven experience in similar facilities. -/
  provenExperience : Bool := true
  /-- Art. 15(2)(d): document proving the readiness of the host Member State(s). -/
  hostStateSupport : Bool := true
  /-- Art. 15(2)(e): policies protecting undisclosed information and IP rights. -/
  ipProtection : Bool := true
  deriving DecidableEq, Repr

/-- Art. 15(2): all elements on which the Commission assesses the application are present. This
    is a necessary condition for a grant; the Commission decides after taking into account the
    views of the European Semiconductor Board. -/
def eligibleForStatus (a : Application) : Bool :=
  fitsStatus a.status a.facility && meetsRequirements a.status a.facility && a.businessPlan &&
    a.provenExperience && a.hostStateSupport && a.ipProtection

/-- Arts. 13(2), 14(2), 15(2)(a): no status without a first-of-a-kind facility. -/
theorem eligible_firstOfAKind (a : Application) (h : eligibleForStatus a = true) :
    firstOfAKind a.facility = true := by
  cases hf : firstOfAKind a.facility
  · cases hs : a.status <;> simp [eligibleForStatus, fitsStatus, hf, hs] at h
  · rfl

/-- Art. 14(1): an equipment producer can never be an open EU foundry. -/
theorem equipment_not_foundry (a : Application) (hs : a.status = .openEUFoundry)
    (he : a.facility.activity = .equipmentOrKeyComponents) : eligibleForStatus a = false := by
  simp [eligibleForStatus, fitsStatus, hs, he]

/-- Art. 15(3): day number by which the Commission decides, six months after receipt of a
    complete application; `none` while the application is incomplete. -/
def decisionDeadline (hol : List Date) (completeOn : Option Date) : Option Nat :=
  completeOn.map (fun d => periodEnd hol d (.months 6))

/-- Art. 15(3): a later complete application never gives an earlier deadline. -/
theorem decisionDeadline_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) :
    periodEnd hol a (.months 6) ≤ periodEnd hol b (.months 6) :=
  periodEnd_mono ha hb h hol _

/-- Art. 15(3), (5), (7): the record of a granted status. -/
structure StatusRecord where
  /-- Date of the Commission's decision. -/
  grantedOn : Date
  /-- Art. 15(3): duration in years, on the predicted lifetime of the project. -/
  durationYears : Nat
  /-- Art. 15(5): duration as revised on review, if any. -/
  reviewedYears : Option Nat := none
  /-- Art. 15(7): date of the repeal decision, if any. -/
  repealedOn : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 15(3) and (5): the applicable duration in years. -/
def StatusRecord.years (r : StatusRecord) : Nat := r.reviewedYears.getD r.durationYears

/-- Art. 15(3), (5), (8): first day after the duration of the status. -/
def StatusRecord.durationEnd (r : StatusRecord) : Nat :=
  (r.grantedOn.addMonths (12 * r.years)).toDays

/-- Arts. 15(3) and 15(8): the facility holds the status on day `d` (within the duration and
    not repealed). -/
def StatusRecord.holds (r : StatusRecord) (d : Date) : Bool :=
  decide (r.grantedOn.toDays ≤ d.toDays) && decide (d.toDays < r.durationEnd) &&
    (match r.repealedOn with
     | none => true
     | some x => decide (d.toDays < x.toDays))

/-- Arts. 26(1) and 15(8): the facility is bound to accept priority-rated orders on day `d`;
    repeal does not end the obligation before the duration runs out. -/
def StatusRecord.boundByArt26 (r : StatusRecord) (d : Date) : Bool :=
  decide (r.grantedOn.toDays ≤ d.toDays) && decide (d.toDays < r.durationEnd)

/-- Arts. 15(8) and 26(1): a holder of the status is bound by Art. 26(1). -/
theorem holds_bound (r : StatusRecord) (d : Date) (h : r.holds d = true) :
    r.boundByArt26 d = true := by
  simp only [StatusRecord.holds, Bool.and_eq_true] at h
  simp only [StatusRecord.boundByArt26, Bool.and_eq_true]
  exact h.1

/-- Art. 15(8): after repeal the facility loses the status but stays bound by Art. 26(1) until
    the duration runs out. -/
theorem repeal_keeps_obligation (r : StatusRecord) (x d : Date) (hr : r.repealedOn = some x)
    (h1 : r.grantedOn.toDays ≤ d.toDays) (h2 : x.toDays ≤ d.toDays) (h3 : d.toDays < r.durationEnd) :
    r.holds d = false ∧ r.boundByArt26 d = true := by
  have : ¬ d.toDays < x.toDays := by omega
  constructor
  · simp [StatusRecord.holds, hr, this]
  · simp [StatusRecord.boundByArt26, h1, h3]

/-- Art. 15(7): the Commission may repeal the status for incorrect information in the
    application, or where the requirements are still not met after the prior procedure; in
    both cases after consulting the European Semiconductor Board. -/
def mayRepeal (incorrectInformation requirementsMet priorProcedureCompleted boardConsulted : Bool) :
    Bool :=
  boardConsulted && (incorrectInformation || (!requirementsMet && priorProcedureCompleted))

/-- Art. 15(6), (7): a facility that still meets the requirements and gave correct information
    keeps its status. -/
theorem no_repeal_if_compliant (p b : Bool) : mayRepeal false true p b = false := by
  cases p <;> cases b <;> rfl

/-- Arts. 16(1) and 17(3): integrated production facilities, open EU foundries and design centres
    of excellence are in the public interest. -/
def publicInterest (_ : Status) : Bool := true

/-- Art. 18: the national permit-granting context. -/
structure PermitContext where
  /-- Art. 18(2): national law has a status of highest national significance. -/
  highestSignificanceStatusExists : Bool
  /-- Art. 18(3): the other conditions of Art. 6(4) or 16(1)(c) of Directive 92/43/EEC or
      Art. 4(7) of Directive 2000/60/EC are fulfilled. -/
  otherDerogationConditionsMet : Bool
  deriving DecidableEq, Repr

/-- Art. 18(2): the facility gets the highest national significance only where national law has
    such a status; there is no obligation to create one. -/
def highestNationalSignificance (c : PermitContext) : Bool := c.highestSignificanceStatusExists

/-- Art. 18(3): the facility may be considered of overriding public interest under the Habitats
    and Water Framework Directives only if their other conditions are met. -/
def overridingPublicInterestAvailable (c : PermitContext) : Bool := c.otherDerogationConditionsMet

/-! ## Monitoring (Arts. 19 and 20) -/

/-- Arts. 19(5), 20(3), 20(4) and 25: the legal basis of a request for information. -/
inductive RequestBasis where
  /-- Art. 19(5): voluntary request for the strategic mapping. -/
  | mapping
  /-- Art. 20(3): voluntary invitation for monitoring. -/
  | monitoring
  /-- Art. 20(4): voluntary request by a Member State to key market actors. -/
  | memberStateMonitoring
  /-- Art. 25: request during the crisis stage. -/
  | crisis
  deriving DecidableEq, Repr

/-- Arts. 19(5), 20(3), (4) and 25(6): only crisis-stage requests are binding. -/
def binding : RequestBasis → Bool
  | .crisis => true
  | _ => false

/-- Art. 19(3): the next review of the early warning indicators is due at the latest two years
    after the last one. -/
def earlyWarningReviewDue (lastReview : Date) : Date := lastReview.addMonths 24

/-! ## Critical sectors (Annex IV) -/

/-- Art. 2(20), Annex IV: the critical sectors. -/
inductive CriticalSector where
  | energy | transport | banking | financialMarketInfrastructure | health | drinkingWater
  | wasteWater | digitalInfrastructure | publicAdministration | space | food | defence
  | security
  deriving DecidableEq, Repr

/-- Annex IV: the list of critical sectors. -/
def criticalSectors : List CriticalSector :=
  [.energy, .transport, .banking, .financialMarketInfrastructure, .health, .drinkingWater,
   .wasteWater, .digitalInfrastructure, .publicAdministration, .space, .food, .defence, .security]

/-- Annex IV: thirteen critical sectors. -/
theorem criticalSectors_length : criticalSectors.length = 13 := rfl

/-- Annex IV: the list is complete. -/
theorem mem_criticalSectors (s : CriticalSector) : s ∈ criticalSectors := by
  cases s <;> simp [criticalSectors]

/-! ## Alerts and the crisis stage (Arts. 22 and 23) -/

/-- Art. 23(1): the two cumulative conditions of a semiconductor crisis. -/
structure CrisisConditions where
  /-- Art. 23(1)(a): serious disruptions or obstacles causing significant shortages. -/
  seriousDisruptionWithShortages : Bool
  /-- Art. 23(1)(b): the shortages prevent the supply, repair or maintenance of essential
      products of critical sectors with serious detrimental effect. -/
  criticalSectorsSeriouslyAffected : Bool
  deriving DecidableEq, Repr

/-- Art. 23(1): a semiconductor crisis occurs. -/
def crisisOccurs (c : CrisisConditions) : Bool :=
  c.seriousDisruptionWithShortages && c.criticalSectorsSeriouslyAffected

/-- Art. 23(2): the Commission may propose activation on concrete and reliable evidence, after
    consulting the European Semiconductor Board. -/
def mayProposeActivation (c : CrisisConditions) (evidence boardConsulted : Bool) : Bool :=
  crisisOccurs c && evidence && boardConsulted

/-- Art. 23(3): a Council implementing act adopted by qualified majority activates the stage for
    a specified duration of at most 12 months. -/
def validActivation (qualifiedMajority : Bool) (months : Nat) : Bool :=
  qualifiedMajority && 0 < months && months ≤ 12

/-- Art. 23(3): an activation never exceeds 12 months. -/
theorem validActivation_le (q : Bool) (m : Nat) (h : validActivation q m = true) : m ≤ 12 := by
  by_cases hm : m ≤ 12
  · exact hm
  · simp [validActivation, hm] at h

/-- Art. 23: a crisis stage as activated, prolonged and possibly terminated. -/
structure CrisisStage where
  /-- Art. 23(3): date of activation. -/
  activatedOn : Date
  /-- Art. 23(3): duration in months (at most 12). -/
  months : Nat
  /-- Art. 23(4): the duration of each prolongation, in months. -/
  prolongations : List Nat := []
  /-- Art. 23(5): date of early termination, if any. -/
  terminatedOn : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 23(3), (4): first day after the activated and prolonged duration. -/
def CrisisStage.scheduledEnd (s : CrisisStage) : Nat :=
  (s.activatedOn.addMonths (s.months + s.prolongations.sum)).toDays

/-- Art. 23(5), (7): first day after the stage, taking an early termination into account. -/
def CrisisStage.stageEnd (s : CrisisStage) : Nat :=
  match s.terminatedOn with
  | none => s.scheduledEnd
  | some t => min t.toDays s.scheduledEnd

/-- Art. 23: the crisis stage is in force on day `d`. -/
def CrisisStage.isActive (s : CrisisStage) (d : Date) : Bool :=
  decide (s.activatedOn.toDays ≤ d.toDays) && decide (d.toDays < s.stageEnd)

/-- Art. 23(5): early termination can only shorten the stage. -/
theorem stageEnd_le_scheduled (s : CrisisStage) : s.stageEnd ≤ s.scheduledEnd := by
  unfold CrisisStage.stageEnd
  cases s.terminatedOn with
  | none => exact Nat.le_refl _
  | some t => exact Nat.min_le_right _ _

/-- Art. 23(7): on expiry the stage is over. -/
theorem inactive_after_end (s : CrisisStage) (d : Date) (h : s.stageEnd ≤ d.toDays) :
    s.isActive d = false := by
  have : ¬ d.toDays < s.stageEnd := by omega
  simp [CrisisStage.isActive, this]

/-- Art. 23(5), (7): after an early termination the stage is over. -/
theorem inactive_after_termination (s : CrisisStage) (t d : Date) (ht : s.terminatedOn = some t)
    (h : t.toDays ≤ d.toDays) : s.isActive d = false := by
  have : s.stageEnd ≤ t.toDays := by
    simp only [CrisisStage.stageEnd, ht]; exact Nat.min_le_left _ _
  exact inactive_after_end s d (by omega)

/-- Art. 23(3): next report to the Board and the Parliament due at the latest three months after
    the last one. -/
def nextCrisisReportDue (last : Date) : Date := last.addMonths 3

/-- Art. 23(8): the mapping and monitoring are updated within six months after the end of the
    stage. -/
def mappingUpdateDue (s : CrisisStage) : Date := (Date.ofDays s.stageEnd).addMonths 6

/-- Arts. 25, 26 and 27: the emergency measures. -/
inductive Measure where
  /-- Art. 25: information gathering. -/
  | informationGathering
  /-- Art. 26: priority-rated orders. -/
  | priorityRatedOrder
  /-- Art. 27: common purchasing. -/
  | commonPurchasing
  deriving DecidableEq, Repr

/-- Arts. 23(7) and 24(1): an emergency measure is available only while a crisis stage is
    active. -/
def measureAvailable (stage : Option CrisisStage) (d : Date) (_ : Measure) : Bool :=
  match stage with
  | none => false
  | some s => s.isActive d

/-- Art. 24(2): Arts. 26 and 27, but not Art. 25, are restricted to the disturbed critical
    sectors. -/
def restrictedToCriticalSectors : Measure → Bool
  | .informationGathering => false
  | _ => true

/-- Art. 24(1): no emergency measure without a crisis stage. -/
theorem no_measure_without_crisis (d : Date) (m : Measure) : measureAvailable none d m = false :=
  rfl

/-- Art. 23(7): the measures cease to apply immediately at the end of the stage. -/
theorem measures_cease (s : CrisisStage) (d : Date) (m : Measure) (h : s.stageEnd ≤ d.toDays) :
    measureAvailable (some s) d m = false :=
  inactive_after_end s d h

/-- Art. 22(2): the preventive actions on an alert, available outside the crisis stage. -/
inductive PreventiveAction where
  /-- Art. 22(2)(a): extraordinary meeting of the European Semiconductor Board. -/
  | extraordinaryBoardMeeting
  /-- Art. 22(2)(b): consultations or cooperation with third countries. -/
  | thirdCountryCooperation
  /-- Art. 22(2)(c): asking national authorities to assess the preparedness of key market
      actors. -/
  | preparednessAssessment
  deriving DecidableEq, Repr

/-- Art. 22(2): on becoming aware of a risk of serious disruption, the Commission carries out all
    the preventive actions, without a crisis stage. -/
def preventiveActions (riskAware : Bool) : List PreventiveAction :=
  if riskAware then [.extraordinaryBoardMeeting, .thirdCountryCooperation, .preparednessAssessment]
  else []

/-! ## Information gathering (Art. 25) -/

/-- Art. 25(1), (4): a request for information during the crisis stage. -/
structure InfoRequest where
  /-- Art. 25(4): states its legal basis. -/
  statesLegalBasis : Bool := true
  /-- Art. 25(4): time limit for the reply. -/
  timeLimit : Option Date
  /-- Art. 25(4): states the penalties of Art. 33. -/
  statesPenalties : Bool := true
  /-- Art. 25(1), (4): limited to what is necessary and proportionate. -/
  limitedToNecessary : Bool := true
  /-- Art. 25(1): would require disclosure contrary to national security interests. -/
  nationalSecurity : Bool := false
  deriving DecidableEq, Repr

/-- Art. 25(1), (4): the request may be made. -/
def validInfoRequest (crisisActive : Bool) (r : InfoRequest) : Bool :=
  crisisActive && r.statesLegalBasis && r.timeLimit.isSome && r.statesPenalties &&
    r.limitedToNecessary && !r.nationalSecurity

/-- Art. 25(6): the reply of an undertaking. -/
structure InfoReply where
  /-- Date of the reply, if any. -/
  repliedOn : Option Date
  /-- The information is correct, complete and not misleading. -/
  accurateAndComplete : Bool := true
  /-- Art. 25(6): sufficient reasons for not supplying the information. -/
  sufficientReasons : Bool := false
  deriving DecidableEq, Repr

/-- Art. 25(6): the reply breaches the request (incorrect, incomplete, misleading or late), and
    no sufficient reasons excuse it. -/
def replyInBreach (r : InfoRequest) (a : InfoReply) : Bool :=
  let onTime := match r.timeLimit, a.repliedOn with
    | some limit, some d => decide (d.toDays ≤ limit.toDays)
    | none, some _ => true
    | _, none => false
  (!onTime || !a.accurateAndComplete) && !a.sufficientReasons

/-! ## Priority-rated orders (Art. 26) -/

/-- Art. 26(1) to (3): the envisaged recipient of a priority-rated order. -/
inductive Recipient where
  /-- Art. 26(1): an integrated production facility or open EU foundry. -/
  | ipfOrFoundry
  /-- Art. 26(2): another semiconductor undertaking that accepted the possibility when
      receiving public support. -/
  | acceptedWithPublicSupport
  /-- Art. 26(3): an undertaking subject to a third-country priority-rated order; `true` when
      that order has a significant impact on critical sectors. -/
  | thirdCountryOrderSubject (significantImpact : Bool)
  /-- Any other undertaking. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 26(1) to (3): who can be required to accept and prioritise an order. -/
def canBeRequired : Recipient → Bool
  | .ipfOrFoundry => true
  | .acceptedWithPublicSupport => true
  | .thirdCountryOrderSubject b => b
  | .other => false

/-- Art. 26(4): the beneficiary of a priority-rated order. -/
structure Beneficiary where
  /-- A user of semiconductors from, or a supplier to, this critical sector (Art. 2(20)). -/
  sector : Option CriticalSector
  /-- Activities disrupted or at risk of disruption. -/
  disruptedOrAtRisk : Bool := true
  /-- Appropriate risk mitigation measures implemented, without being able to avoid the
      impact of the shortage. -/
  mitigatedInVain : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 24(2) and 26(4): eligible beneficiary. -/
def eligibleBeneficiary (b : Beneficiary) : Bool :=
  b.sector.isSome && b.disruptedOrAtRisk && b.mitigatedInVain

/-- Art. 26(5), (6): the Commission's decision on a priority-rated order. -/
structure OrderDecision where
  /-- Art. 23: the crisis stage is active. -/
  crisisActive : Bool := true
  /-- The recipient. -/
  recipient : Recipient := .ipfOrFoundry
  /-- The beneficiary. -/
  beneficiary : Beneficiary
  /-- Art. 26(5): last resort, necessary and proportionate. -/
  lastResort : Bool := true
  /-- Art. 26(5): after consulting the European Semiconductor Board. -/
  boardConsulted : Bool := true
  /-- Art. 26(6): the recipient was heard on feasibility and details. -/
  heard : Bool := true
  /-- Art. 26(6)(a): unable to perform even under preferential treatment. -/
  unableToPerform : Bool := false
  /-- Art. 26(6)(b): unreasonable economic burden and particular hardship. -/
  unreasonableBurden : Bool := false
  /-- Art. 26(5): legal basis stated and time limit fixed. -/
  basisAndTimeLimit : Bool := true
  /-- Art. 26(5): fair and reasonable price. -/
  fairPrice : Bool := true
  deriving DecidableEq, Repr

/-- Art. 26: the Commission may issue the priority-rated order. -/
def mayIssueOrder (o : OrderDecision) : Bool :=
  o.crisisActive && canBeRequired o.recipient && eligibleBeneficiary o.beneficiary &&
    o.lastResort && o.boardConsulted && o.heard && !o.unableToPerform &&
    !o.unreasonableBurden && o.basisAndTimeLimit && o.fairPrice

/-- Arts. 24(1) and 26(1): no priority-rated order outside the crisis stage. -/
theorem order_requires_crisis (o : OrderDecision) (h : mayIssueOrder o = true) :
    o.crisisActive = true := by
  cases hc : o.crisisActive
  · simp [mayIssueOrder, hc] at h
  · rfl

/-- Art. 26(6)(a): no order to an undertaking unable to perform it. -/
theorem no_order_if_unable (o : OrderDecision) (h : o.unableToPerform = true) :
    mayIssueOrder o = false := by
  simp [mayIssueOrder, h]

/-- Art. 26(6)(b): no order placing an unreasonable burden. -/
theorem no_order_if_burden (o : OrderDecision) (h : o.unreasonableBurden = true) :
    mayIssueOrder o = false := by
  simp [mayIssueOrder, h]

/-- Arts. 24(2) and 26(4): no order for a beneficiary outside the critical sectors. -/
theorem no_order_outside_critical (o : OrderDecision) (h : o.beneficiary.sector = none) :
    mayIssueOrder o = false := by
  simp [mayIssueOrder, eligibleBeneficiary, h]

/-- Art. 26(7): residual contractual liability, where `breached` units of contractual
    obligations were not performed and `necessary` of them were necessary to comply with the
    order. -/
def residualLiability (breached necessary : Nat) : Nat := breached - necessary

/-- Art. 26(7): the exclusion never increases liability. -/
theorem residualLiability_le (b n : Nat) : residualLiability b n ≤ b := Nat.sub_le b n

/-- Art. 26(7): a breach going beyond what the order required stays actionable. -/
theorem residualLiability_pos (b n : Nat) (h : n < b) : 0 < residualLiability b n := by
  unfold residualLiability; omega

/-! ## Common purchasing (Art. 27) -/

/-- Art. 27(1): a request for common purchasing. -/
structure PurchasingRequest where
  /-- Art. 23: the crisis stage is active. -/
  crisisActive : Bool := true
  /-- The requesting Member States. -/
  requesting : List MemberState
  /-- Art. 27(1): the request sets out reasons. -/
  reasonsStated : Bool := true
  /-- Art. 27(1): crisis-relevant products for critical sectors. -/
  forCriticalSectors : Bool := true
  /-- Art. 27(1): used exclusively against the semiconductor supply-chain disruptions. -/
  exclusivelyForCrisis : Bool := true
  deriving DecidableEq, Repr

/-- Art. 27(1): the conditions for the Commission to act as central purchasing body; Art. 27(2):
    the Commission still assesses utility, necessity and proportionality. -/
def mayActAsCentralPurchaser (r : PurchasingRequest) : Bool :=
  r.crisisActive && 2 ≤ r.requesting.eraseDups.length && r.reasonsStated &&
    r.forCriticalSectors && r.exclusivelyForCrisis

/-- Art. 27(1): one Member State alone cannot trigger common purchasing. -/
theorem single_state_insufficient (r : PurchasingRequest) (m : MemberState)
    (h : r.requesting = [m]) : mayActAsCentralPurchaser r = false := by
  have h1 : r.requesting.eraseDups.length = 1 := by rw [h]; rfl
  simp [mayActAsCentralPurchaser, h1]

/-! ## Governance (Arts. 29 to 32) -/

/-- Arts. 29 and 30(4): participants in the European Semiconductor Board. -/
inductive BoardParticipant where
  /-- Art. 29(2): a representative (or alternate) of a Member State. -/
  | representative (ms : MemberState)
  /-- Art. 29(1): the Commission representative chairing the Board. -/
  | chair
  /-- Art. 30(4): an observer, including the Parliament representative. -/
  | observer
  /-- Art. 30(4): an invited expert. -/
  | expert
  deriving DecidableEq, Repr

/-- Art. 29(2): the Member State a participant votes for, if any. -/
def BoardParticipant.votesFor : BoardParticipant → Option MemberState
  | .representative ms => some ms
  | _ => none

/-- Art. 29(2): only Member States vote, one vote each regardless of the number of
    representatives; Art. 30(4): observers and experts do not vote. -/
def boardVotes (ps : List BoardParticipant) : Nat :=
  (ps.filterMap BoardParticipant.votesFor).eraseDups.length

/-- Art. 29(1), (2): the chair adds no vote. -/
theorem chair_no_vote (ps : List BoardParticipant) :
    boardVotes (.chair :: ps) = boardVotes ps := rfl

/-- Art. 31(3): the single point of contact; where only one competent authority is designated,
    it is the single point of contact. -/
def singlePointOfContact (authorities : List String) (designated : Option String) :
    Option String :=
  match authorities with
  | [a] => some a
  | _ => designated

/-- Art. 32(2): sources of information under professional secrecy. -/
inductive InfoSource where
  /-- Art. 15: applications. -/
  | application
  /-- Art. 20: monitoring. -/
  | monitoring
  /-- Art. 25: crisis information requests. -/
  | crisisRequest
  /-- Art. 26(3): third-country priority-rated orders. -/
  | thirdCountryOrder
  /-- Art. 19: strategic mapping. -/
  | mapping
  deriving DecidableEq, Repr

/-- Art. 32(2): information acquired under Arts. 15, 20, 25 and 26(3) is subject to professional
    secrecy. -/
def professionalSecrecy : InfoSource → Bool
  | .mapping => false
  | _ => true

/-- Art. 32(5): information may be exchanged with third-country authorities only if acquired
    under Art. 20 or 25, aggregated, under a confidentiality arrangement and after notifying the
    Board. -/
def mayShareWithThirdCountry (s : InfoSource) (aggregated arrangement boardNotified : Bool) :
    Bool :=
  (s == .monitoring || s == .crisisRequest) && aggregated && arrangement && boardNotified

/-! ## Penalties (Arts. 33 to 36) -/

/-- Art. 33(1): the three grounds. -/
inductive Infringement where
  /-- Art. 33(1)(a): incorrect, incomplete, misleading or late reply to an Art. 25 request. -/
  | informationRequest
  /-- Art. 33(1)(b): failure to inform of a third-country request or order (Arts. 25(7),
      26(3)). -/
  | thirdCountryNotice
  /-- Art. 33(1)(c): failure to prioritise under Art. 26 (periodic penalty payments). -/
  | priorityOrder
  deriving DecidableEq, Repr

/-- Art. 33(1), (2): the Commission may impose a fine or periodic penalty payment only for intent
    or gross negligence, where necessary and proportionate, after hearing the undertaking. -/
def mayPenalise (intentOrGrossNegligence necessaryAndProportionate heard : Bool) : Bool :=
  intentOrGrossNegligence && necessaryAndProportionate && heard

/-- Art. 33(3): maximum fine in cents for ground (a) or (b); `none` for ground (c), which carries
    periodic penalty payments instead. -/
def fineCapCents (i : Infringement) (sme : Bool) : Option Nat :=
  match i with
  | .priorityOrder => none
  | .informationRequest => some (if sme then 5000000 else 30000000)
  | .thirdCountryNotice => some (if sme then 5000000 else 15000000)

/-- Art. 33(3): no fine exceeds EUR 300 000. -/
theorem fineCap_le (i : Infringement) (sme : Bool) (c : Nat) (h : fineCapCents i sme = some c) :
    c ≤ 30000000 := by
  cases i <;> cases sme <;> simp [fineCapCents] at h <;> omega

/-- Art. 33(3): the SME cap is never above the general cap. -/
theorem fineCap_sme_le (i : Infringement) :
    (fineCapCents i true).getD 0 ≤ (fineCapCents i false).getD 0 := by
  cases i <;> decide

/-- Art. 33(4): cap on periodic penalty payments, in basis points of the current daily
    turnover: 150 (1.5 %), or 50 (0.5 %) for an SME. -/
def periodicRateBp (sme : Bool) : Nat := if sme then 50 else 150

/-- Art. 33(4): cap per working day, in cents. -/
def dailyPenaltyCapCents (dailyTurnoverCents : Nat) (sme : Bool) : Nat :=
  dailyTurnoverCents * periodicRateBp sme / 10000

/-- Art. 33(4): cap for `days` working days of non-compliance. -/
def periodicPenaltyCapCents (dailyTurnoverCents : Nat) (sme : Bool) (days : Nat) : Nat :=
  days * dailyPenaltyCapCents dailyTurnoverCents sme

/-- Art. 33(4): working days of non-compliance from the date set in the decision (included) to
    compliance (excluded). -/
def workingDaysBetween (hol : List Date) (start stop : Date) : Nat :=
  ((List.range (stop.toDays - start.toDays)).filter
    (fun i => isWorkingDay hol (start.toDays + i))).length

/-- Art. 33(4): there are never more working days than calendar days. -/
theorem workingDaysBetween_le (hol : List Date) (start stop : Date) :
    workingDaysBetween hol start stop ≤ stop.toDays - start.toDays := by
  unfold workingDaysBetween
  exact Nat.le_trans (List.length_filter_le _ _) (by simp)

/-- Art. 33(4): the cap grows with the duration of non-compliance. -/
theorem periodicCap_mono_days (t : Nat) (sme : Bool) {a b : Nat} (h : a ≤ b) :
    periodicPenaltyCapCents t sme a ≤ periodicPenaltyCapCents t sme b :=
  Nat.mul_le_mul h (Nat.le_refl _)

/-- Art. 33(4): the cap grows with turnover. -/
theorem dailyCap_mono_turnover {t u : Nat} (sme : Bool) (h : t ≤ u) :
    dailyPenaltyCapCents t sme ≤ dailyPenaltyCapCents u sme :=
  Nat.div_le_div_right (Nat.mul_le_mul h (Nat.le_refl _))

/-- Art. 33(4): an SME's cap is never above that of a larger undertaking. -/
theorem dailyCap_sme_le (t : Nat) : dailyPenaltyCapCents t true ≤ dailyPenaltyCapCents t false :=
  Nat.div_le_div_right (Nat.mul_le_mul (Nat.le_refl _) (by decide))

/-- Art. 33(6): the definitive amount may be lower than the original only if the undertaking
    complied. -/
def definitiveAmountAllowed (original definitive : Nat) (complied : Bool) : Bool :=
  definitive == original || (complied && decide (definitive ≤ original))

/-- Art. 34(1): limitation period in years for imposing a penalty. -/
def limitationYears : Infringement → Nat
  | .informationRequest => 2
  | .thirdCountryNotice => 2
  | .priorityOrder => 3

/-- Arts. 34(3), 35(3): the latest of a start date and the interruptions (each interruption
    starts time running afresh). -/
def latestOf (start : Date) (ds : List Date) : Date :=
  ds.foldl (fun acc d => if acc.toDays ≤ d.toDays then d else acc) start

/-- Helper for Arts. 34(5) and 35(4): interruptions never move the start back. -/
theorem le_latestOf (start : Date) (ds : List Date) :
    start.toDays ≤ (latestOf start ds).toDays := by
  unfold latestOf
  induction ds generalizing start with
  | nil => exact Nat.le_refl _
  | cons d ds ih =>
    simp only [List.foldl]
    split
    next h => exact Nat.le_trans h (ih d)
    next => exact ih start

/-- Art. 34: a case for the limitation of the power to impose penalties. -/
structure LimitationCase where
  /-- The ground of Art. 33(1). -/
  kind : Infringement
  /-- Art. 34(2): day of the infringement, or of the last one if continuous or repeated. -/
  lastInfringement : Date
  /-- Art. 34(3): dates of interrupting actions. -/
  interruptions : List Date := []
  /-- Art. 34(5): days during which the limitation was suspended by court proceedings. -/
  suspensionDays : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 34(3), (5): ordinary expiry, running afresh from the last interruption. -/
def LimitationCase.ordinaryExpiry (hol : List Date) (c : LimitationCase) : Nat :=
  periodEnd hol (latestOf c.lastInfringement c.interruptions) (.years (limitationYears c.kind))

/-- Art. 34(5): absolute expiry, twice the period, extended by the suspension. -/
def LimitationCase.absoluteExpiry (hol : List Date) (c : LimitationCase) : Nat :=
  periodEnd hol c.lastInfringement (.years (2 * limitationYears c.kind)) + c.suspensionDays

/-- Art. 34: last day on which the Commission may impose the penalty. -/
def LimitationCase.expiry (hol : List Date) (c : LimitationCase) : Nat :=
  min (c.ordinaryExpiry hol) (c.absoluteExpiry hol)

/-- Art. 34(5): interruptions never extend the limitation beyond the absolute limit. -/
theorem expiry_le_absolute (hol : List Date) (c : LimitationCase) :
    c.expiry hol ≤ c.absoluteExpiry hol :=
  Nat.min_le_right _ _

/-- Art. 34(3), (5): an interruption never shortens the ordinary period. -/
theorem ordinaryExpiry_interrupted (hol : List Date) (c : LimitationCase)
    (hv : c.lastInfringement.Valid) (hl : (latestOf c.lastInfringement c.interruptions).Valid) :
    periodEnd hol c.lastInfringement (.years (limitationYears c.kind)) ≤ c.ordinaryExpiry hol :=
  periodEnd_mono hv hl (le_latestOf _ _) hol _

/-- Art. 35: last day on which the Commission may enforce a penalty decision, three years after
    the decision becomes final, run afresh after interruptions and extended by suspensions. -/
def enforcementExpiry (hol : List Date) (final : Date) (interruptions : List Date)
    (suspensionDays : Nat) : Nat :=
  periodEnd hol (latestOf final interruptions) (.years 3) + suspensionDays

/-- Art. 36(2): the time limit for observations is at least 14 days. -/
def validObservationPeriod (days : Nat) : Bool := 14 ≤ days

/-- Art. 36(2): last day for observations on preliminary findings. -/
def observationDeadline (hol : List Date) (findings : Date) (days : Nat) : Nat :=
  periodEnd hol findings (.days days)

/-- Art. 36(2): a valid time limit ends at least 14 days after the preliminary findings. -/
theorem observationDeadline_ge (hol : List Date) (findings : Date) (days : Nat)
    (h : validObservationPeriod days = true) :
    findings.toDays + 14 ≤ observationDeadline hol findings days := by
  have h1 := days_le_periodEnd hol findings days
  have h2 : 14 ≤ days := by simpa [validObservationPeriod] using h
  unfold observationDeadline; omega

/-- Art. 36(3): the decision rests only on objections the undertaking could comment on. -/
def decisionBasisValid (used commentable : List Nat) : Bool := used.all (· ∈ commentable)

/-! ## Delegated and implementing acts (Arts. 37 and 38) -/

/-- Art. 37(6): end of the objection period to a delegated act, two months, extended by two
    months at the initiative of the Parliament or the Council. -/
def delegatedObjectionEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  periodEnd hol notified (.months (if extended then 4 else 2))

/-- Art. 38: the implementing acts of the Regulation. -/
inductive ImplementingAct where
  /-- Art. 7(5): recognising or rejecting an ECIC. -/
  | ecic
  /-- Art. 26(8): arrangements for priority-rated orders. -/
  | priorityOrders
  /-- Art. 32(6): treatment of confidential information. -/
  | confidentiality
  deriving DecidableEq, Repr

/-- Art. 38(2): the procedure for implementing acts. -/
inductive CommitteeProcedure where
  /-- Art. 5 of Regulation 182/2011. -/
  | examination
  /-- Art. 8 with Art. 5 of Regulation 182/2011. -/
  | immediatelyApplicable
  deriving DecidableEq, Repr

/-- Arts. 7(5), 26(8), 32(6) and 38(2): all implementing acts follow the examination
    procedure. -/
def procedureFor (_ : ImplementingAct) : CommitteeProcedure := .examination

end EuLaw.InternalMarket.ChipsAct
