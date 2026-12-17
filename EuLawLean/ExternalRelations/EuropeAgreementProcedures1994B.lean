import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 3383/94: procedures for applying a Europe Agreement

Source: Council Regulation (EC) No 3383/94 of 19 December 1994 on certain procedures for
applying a Europe Agreement establishing an association, OJ L 368, 31.12.1994, p. 6, ELI
<http://data.europa.eu/eli/reg/1994/3383/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31994R3383>) on 17 December 2026, 11 articles.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 11: entry into force on 1 January 1995, the day after the OJ of 31 December 1994, with
  application from the entry into force of the Europe Agreement.

## Provisions modelled

* The safeguard cascade: five working days for the Commission to inform and ten for a referral
  to the Council, the two periods proved ordered, each computed with `addWorkingDays`, bounded
  below and monotone in the request date.
* The Council's two months and the thirty-day consultations, both as Regulation 1182/71
  periods bounded below.
* Art. 11: entry into force the day after publication, proved to fall on 1 January 1995, the
  first day of the year, and application from the Europe Agreement's entry into force modelled
  as a separate date, proved not to apply on the entry day when the Agreement comes later.

## Assumptions and readings

* Working days use `addWorkingDays` of `Institutions/AccessToDocuments` (holidays are a
  parameter).
* Arts. 1 to 10 are modelled in the completion section: a routing from situation to
  procedure (agricultural procedures, Association Council referral, compatibility, anti-dumping
  under Regulation 521/94, immediate measures, Protocol 1, notification, Treaty safeguards) and
  the Art. 5 safeguard procedure (20 working days, 30 days of consultations, 10 working days of
  referral, two months for the Council), with qualitative findings as Boolean inputs.
-/

namespace EuLaw.ExternalRelations.EuropeAgreementProcedures1994B

open EuLaw.Time EuLaw.Institutions

/-! ## Working-day steps -/

/-- Five working days for the Commission to inform. -/
def informationWorkingDays : Nat := 5

/-- Ten working days for a referral to the Council. -/
def referralWorkingDays : Nat := 10

/-- The first step is shorter than the second. -/
theorem working_days_ordered : informationWorkingDays < referralWorkingDays := by decide

/-- The five-working-day deadline from a request date. -/
def informationDeadline (hol : List Date) (request : Date) : Nat :=
  AccessToDocuments.addWorkingDays hol request.toDays informationWorkingDays

/-- It is at least five calendar days after the request. -/
theorem five_days_le_informationDeadline (hol : List Date) (d : Date) :
    d.toDays + 5 ≤ informationDeadline hol d :=
  AccessToDocuments.le_addWorkingDays hol d.toDays 5

/-- A later request never shortens the deadline. -/
theorem informationDeadline_mono (hol : List Date) {a b : Date} (h : a.toDays ≤ b.toDays) :
    informationDeadline hol a ≤ informationDeadline hol b :=
  AccessToDocuments.addWorkingDays_mono_start hol h 5

/-! ## Month and day periods -/

/-- The end of the Council's two-month period. -/
def councilDeadline (hol : List Date) (referral : Date) : Nat :=
  Reg1182_71.periodEnd hol referral (.months 2)

/-- It never falls before two months after the referral. -/
theorem lastDay_le_councilDeadline (hol : List Date) (d : Date) :
    (d.addMonths 2).toDays ≤ councilDeadline hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.months 2)

/-- The end of the thirty-day consultation period. -/
def consultationDeadline (hol : List Date) (notified : Date) : Nat :=
  Reg1182_71.periodEnd hol notified (.days 30)

/-- It never falls before thirty days. -/
theorem thirty_days_le_consultationDeadline (hol : List Date) (d : Date) :
    d.toDays + 30 ≤ consultationDeadline hol d :=
  Reg1182_71.days_le_periodEnd hol d 30

/-! ## Art. 11: entry into force and application -/

/-- OJ L 368 of 31 December 1994. -/
def publication : Date := ⟨1994, 12, 31⟩

/-- Entry into force the next day. -/
def entryOn (d : Date) : Date := d.addDays 1

/-- 1 January 1995. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1995, 1, 1⟩ := by decide

/-- The first day of 1995. -/
theorem first_day : (entryOn publication).year = 1995 := rfl

/-- Application from the Europe Agreement's entry into force. -/
def applies (agreementEntry : Date) (d : Date) : Bool :=
  decide (agreementEntry ≤ d)

/-- With the Agreement entering into force on 1 February 1995, nothing applies on 1 January. -/
theorem not_applying_at_entry : applies ⟨1995, 2, 1⟩ ⟨1995, 1, 1⟩ = false := by decide

/-- It applies from the Agreement's entry into force. -/
theorem applying_later : applies ⟨1995, 2, 1⟩ ⟨1995, 2, 1⟩ = true := by decide

/-! ## Arts. 1 to 4 and 6 to 10: which procedure applies -/

/-- Situations the Regulation routes to a procedure. -/
inductive Situation where
  /-- Art. 1: levy products and CN 0711 90 50, 2003 10 10 under Art. 21(2) and (4) of the Agreement. -/
  | levyAgriculture
  /-- Art. 2: measures of Arts. 28 and 119(2) of the Agreement (referral to the Association Council). -/
  | associationCouncilReferral
  /-- Art. 3(1): practice justifying Community measures under Art. 64. -/
  | practiceByBulgaria
  /-- Art. 3(1): the same, for aid covered by Regulation 521/94. -/
  | practiceAidUnderAntiDumpingReg
  /-- Art. 3(2): practice that may trigger measures against the Community under Art. 64. -/
  | practiceByCommunity
  /-- Art. 4: dumping under Art. 30 of the Agreement. -/
  | dumping
  /-- Art. 8: agricultural safeguard under Arts. 22 or 31. -/
  | agriculturalSafeguard
  /-- Arts. 5 and 6: safeguards under Arts. 31 and 32. -/
  | otherSafeguard
  deriving DecidableEq, Repr

/-- The procedure used. -/
inductive Procedure where
  /-- Art. 23 of Regulation 1766/92 or the corresponding CMO provision (Arts. 1 and 8). -/
  | cmoCommittee
  /-- Council under Art. 113 of the Treaty (Arts. 2 and 3(1)). -/
  | councilArt113
  /-- Regulation 521/94 (Arts. 3(1) and 4). -/
  | antiDumpingRegulation
  /-- Commission decision on the criteria of Arts. 85, 86 and 92 of the Treaty (Art. 3(2)). -/
  | commissionCompetitionCriteria
  /-- Arts. 5 and 6. -/
  | arts5and6
  deriving DecidableEq, Repr

/-- Arts. 1 to 4 and 8. -/
def procedure : Situation → Procedure
  | .levyAgriculture => .cmoCommittee
  | .associationCouncilReferral => .councilArt113
  | .practiceByBulgaria => .councilArt113
  | .practiceAidUnderAntiDumpingReg => .antiDumpingRegulation
  | .practiceByCommunity => .commissionCompetitionCriteria
  | .dumping => .antiDumpingRegulation
  | .agriculturalSafeguard => .cmoCommittee
  | .otherSafeguard => .arts5and6

/-- Art. 4: anti-dumping follows the consultation of Art. 34(2) and (3)(b) or (d) of the Agreement. -/
def dumpingConsultation : String := "Agreement Art. 34(2) and (3)(b) or (d)"

/-- Art. 2: the Commission may propose on its own initiative or at a Member State's request. -/
def commissionMayPropose (ownInitiative memberStateRequest : Bool) : Bool :=
  ownInitiative || memberStateRequest

/-- Art. 3(1) last sentence: measures only under the Agreement's conditions. -/
def measureAllowed (agreementConditionsMet : Bool) : Bool := agreementConditionsMet

/-- Art. 6(1): immediate measures in exceptional circumstances. -/
def mayTakeImmediateMeasures (exceptional : Bool) (s : Situation) : Bool :=
  exceptional && procedure s == .arts5and6

/-- Art. 6(2): the Commission decides within five working days of a Member State request. -/
def decisionWorkingDays : Nat := 5

/-- Art. 6(3): a Member State may refer a decision, or the absence of one after the five working days, to the Council. -/
def mayReferToCouncil (decisionTaken : Bool) (workingDaysElapsed : Nat) : Bool :=
  decisionTaken || decisionWorkingDays < workingDaysElapsed

theorem referral_after_silence : mayReferToCouncil false 6 = true := by decide
theorem no_referral_too_early : mayReferToCouncil false 5 = false := by decide

/-- Art. 7: Arts. 5 and 6 do not apply to Protocol 1 products. -/
def arts5and6Apply (protocol1Product : Bool) (s : Situation) : Bool :=
  !protocol1Product && procedure s == .arts5and6

theorem protocol1_excluded (s : Situation) : arts5and6Apply true s = false := by
  simp [arts5and6Apply]

/-- Art. 8 proviso: the CMO route needs the conditions of Art. 22 or 34(2) and (3) of the Agreement. -/
def agriculturalRouteOpen (agriConditionMet consultationConditionMet : Bool) : Bool :=
  agriConditionMet || consultationConditionMet

/-- Art. 9: the Commission notifies the Association Council on behalf of the Community. -/
def associationCouncilNotifierIsCommission : Bool := true

/-- Art. 10: Treaty protective measures (Arts. 109h and 109i) remain available. -/
def treatySafeguardsAvailable : Bool := true

theorem agriculture_cmo :
    procedure .levyAgriculture = .cmoCommittee ∧
      procedure .agriculturalSafeguard = .cmoCommittee := ⟨rfl, rfl⟩

theorem aid_route : procedure .practiceAidUnderAntiDumpingReg ≠ procedure .practiceByBulgaria := by decide


/-! ## Completion: Art. 5 (safeguard procedure under Arts. 31 and 32 of the Agreement) -/

/-- Art. 5(1), third and fourth subparagraphs: the Council may take a different decision, by
qualified majority, within 20 working days of the end of the Association Council
consultations. -/
def art5CouncilDifferentDecisionWorkingDays : Nat := 20

/-- Art. 5(4): the consultations are deemed completed 30 days after the notification. -/
def art5ConsultationDays : Nat := 30

/-- Art. 5(4): the Commission may act at the end of the consultations or after 30 days, if no
other arrangement proves possible, after consulting the Committee of Art. 5(2). -/
def art5CommissionMayAct (consultationsEnded : Bool) (daysSinceNotification : Nat)
    (otherArrangement committeeConsulted : Bool) : Bool :=
  (consultationsEnded || art5ConsultationDays ≤ daysSinceNotification) &&
    !otherArrangement && committeeConsulted

theorem art5_waits_thirty_days : art5CommissionMayAct false 29 false true = false := by decide
theorem art5_after_thirty_days : art5CommissionMayAct false 30 false true = true := by decide

/-- Art. 5(5): the decision applies immediately. -/
def art5AppliesImmediately : Bool := true

/-- Art. 5(6): a Member State may refer the decision to the Council within 10 working days of
notification. Art. 5(7): referral also open when the Commission has not decided within 10
working days of the end of the consultations. -/
def art5ReferralWorkingDays : Nat := 10

def art5MayRefer (commissionDecided : Bool) (workingDaysSince : Nat) : Bool :=
  if commissionDecided then decide (workingDaysSince ≤ art5ReferralWorkingDays)
  else decide (art5ReferralWorkingDays < workingDaysSince)

theorem art5_referral_window : art5MayRefer true 10 = true ∧ art5MayRefer true 11 = false := by
  decide
theorem art5_inaction : art5MayRefer false 11 = true ∧ art5MayRefer false 10 = false := by decide

/-- Art. 5(8): in the cases of paragraphs 6 and 7 the Council, by qualified majority, may adopt a
different decision within two months. -/
def art5CouncilMonths : Nat := 2

/-- Art. 5(2): the Commission is assisted by the committee set up by Regulation 3491/93. -/
def art5Committee : String := "Regulation (EC) No 3491/93"

end EuLaw.ExternalRelations.EuropeAgreementProcedures1994B
