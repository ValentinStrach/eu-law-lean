import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 594/98: procedures for applying a Europe Agreement

Source: Council Regulation (EC) No 594/98 of 9 March 1998 on certain procedures for applying a
Europe Agreement establishing an association, OJ L 79, 17.3.1998, p. 1, ELI
<http://data.europa.eu/eli/reg/1998/594/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31998R0594>) on 17 December 2026, 12 articles.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 12: entry into force on 18 March 1998, the day after the OJ of 17 March 1998, and
  application from 1 February 1998 - before the entry into force, so the Regulation is
  retroactive by 45 days.

## Provisions modelled

* Art. 6: the safeguard cascade - five working days for the Commission to inform and ten for a referral
  to the Council, the two periods proved ordered, each computed with `addWorkingDays` and
  bounded below.
* Art. 6: the Council's two months to adopt a different decision, as a Regulation 1182/71 period
  bounded below.
* Art. 6: the thirty-day consultations within the Association Council, deemed completed thirty
  days after notification, as a Regulation 1182/71 period bounded below.
* Art. 12: entry into force the day after publication, proved on 18 March 1998, and the
  application date of 1 February 1998 proved earlier (retroactivity), with the 45-day gap
  computed.

## Assumptions and readings

* Working days use `addWorkingDays` of `Institutions/AccessToDocuments` (holidays are a
  parameter).
* This act (Lithuania) belongs to the Europe Agreement procedures family (see also
  Regulations 3491/93, 3492/93 and 3296/94 for Hungary, Poland and the Czech Republic).
  Arts. 1 to 5 and 7 to 11 are modelled in the completion section as a routing from
  situation to procedure, with the Customs Code Committee procedure of Art. 2 and qualitative
  findings as Boolean inputs.
-/

namespace EuLaw.ExternalRelations.EuropeAgreementProcedures1998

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

/-! ## Month and day periods -/

/-- The Council's two months. -/
def councilMonths : Nat := 2

/-- The end of the Council's period. -/
def councilDeadline (hol : List Date) (referral : Date) : Nat :=
  Reg1182_71.periodEnd hol referral (.months councilMonths)

/-- It never falls before two months after the referral. -/
theorem lastDay_le_councilDeadline (hol : List Date) (d : Date) :
    (d.addMonths 2).toDays ≤ councilDeadline hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.months 2)

/-- The thirty-day consultations. -/
def consultationDeadline (hol : List Date) (notified : Date) : Nat :=
  Reg1182_71.periodEnd hol notified (.days 30)

/-- They never end before thirty days. -/
theorem thirty_days_le_consultationDeadline (hol : List Date) (d : Date) :
    d.toDays + 30 ≤ consultationDeadline hol d :=
  Reg1182_71.days_le_periodEnd hol d 30

/-! ## Art. 12: entry into force and retroactive application -/

/-- OJ L 79 of 17 March 1998. -/
def publication : Date := ⟨1998, 3, 17⟩

/-- Entry into force the next day. -/
def entryDate : Date := ⟨1998, 3, 18⟩

/-- Application from 1 February 1998. -/
def applicationDate : Date := ⟨1998, 2, 1⟩

/-- Entry after publication. -/
theorem entry_after_publication : publication < entryDate := by decide

/-- The application date is BEFORE the entry into force: the Regulation is retroactive. -/
theorem retroactive : applicationDate < entryDate := by decide

/-- Forty-five days of retroactivity. -/
theorem gap_days : entryDate.toDays - applicationDate.toDays = 45 := by decide

/-! ## Completion: Arts. 1 to 5 and 7 to 11 -/

/-- The situations the Regulation routes to a procedure. -/
inductive Situation where
  /-- Art. 1: rules for applying Arts. 19 and 20 of the Agreement (agriculture). -/
  | agriculturalRules
  /-- Art. 2: tariff quotas and ceilings of Annexes VI and XIV of the Agreement. -/
  | tariffQuotas
  /-- Art. 3: measures of Arts. 28 and 124(2) of the Agreement (Association Council). -/
  | associationCouncilReferral
  /-- Art. 4(1): practice justifying Community measures under Art. 64 of the Agreement. -/
  | practiceByLithuania
  /-- Art. 4(1): the same, for aid covered by Regulation 3284/94. -/
  | practiceAidUnderAntiSubsidyReg
  /-- Art. 4(2): practice that may trigger measures against the Community under Art. 64. -/
  | practiceByCommunity
  /-- Art. 5: dumping under Art. 29 of the Agreement. -/
  | dumping
  /-- Art. 9: agricultural safeguard under Arts. 21 and 30 of the Agreement. -/
  | agriculturalSafeguard
  /-- Arts. 6 and 7: safeguards under Arts. 30 and 31 of the Agreement. -/
  | otherSafeguard
  deriving DecidableEq, Repr

/-- The procedure used. -/
inductive Procedure where
  /-- Art. 23 of Regulation 1766/92, the other CMO regulations or Regulation 3448/93
  (Arts. 1 and 9). -/
  | cmoCommittee
  /-- Commission with the Customs Code Committee (Art. 2). -/
  | customsCodeCommittee
  /-- Council under Art. 113 of the Treaty (Arts. 3 and 4(1)). -/
  | councilArt113
  /-- Regulation 3284/94 (Art. 4(1)) or Regulation 384/96 (Art. 5). -/
  | tradeDefenceRegulation
  /-- Commission decision on the criteria of Arts. 85, 86 and 92 of the Treaty (Art. 4(2)). -/
  | commissionCompetitionCriteria
  /-- Arts. 6 and 7. -/
  | arts6and7
  deriving DecidableEq, Repr

/-- Arts. 1 to 5 and 9. Art. 1 also allows the Customs Code Committee route; the CMO route is
the default recorded here. -/
def procedure : Situation → Procedure
  | .agriculturalRules => .cmoCommittee
  | .tariffQuotas => .customsCodeCommittee
  | .associationCouncilReferral => .councilArt113
  | .practiceByLithuania => .councilArt113
  | .practiceAidUnderAntiSubsidyReg => .tradeDefenceRegulation
  | .practiceByCommunity => .commissionCompetitionCriteria
  | .dumping => .tradeDefenceRegulation
  | .agriculturalSafeguard => .cmoCommittee
  | .otherSafeguard => .arts6and7

/-- Art. 2(2): measures contrary to the Committee's opinion may be deferred for at most three
months from their communication to the Council, which may decide otherwise by qualified
majority within that period. -/
def deferralMonths : Nat := 3

def deferralLawful (monthsDeferred : Nat) : Bool := decide (monthsDeferred ≤ deferralMonths)

theorem deferral_three_months : deferralLawful 3 = true ∧ deferralLawful 4 = false := by decide

/-- Art. 2(2): measures consistent with the opinion apply immediately; otherwise they are
communicated to the Council. -/
def communicatedToCouncil (inAccordanceWithOpinion : Bool) : Bool := !inAccordanceWithOpinion

/-- Art. 2(4): once a tariff ceiling is reached, third-country duties may be re-established
until the end of the calendar year. -/
def mayReestablishDuties (ceilingReached : Bool) : Bool := ceilingReached

/-- Art. 3: the Commission may propose on its own initiative or at a Member State's request. -/
def commissionMayPropose (ownInitiative memberStateRequest : Bool) : Bool :=
  ownInitiative || memberStateRequest

/-- Art. 4(1) last sentence: measures only under the conditions of Art. 64(6). -/
def measureAllowed (art64_6ConditionsMet : Bool) : Bool := art64_6ConditionsMet

/-- Art. 5: anti-dumping under Regulation 384/96 with the consultation of Art. 33(2) and (3)(b)
or (d) of the Agreement. -/
def dumpingConsultation : String := "Agreement Art. 33(2) and (3)(b) or (d)"

/-- Art. 7(1): the Commission decides within five working days of a Member State request. -/
def immediateDecisionWorkingDays : Nat := 5

/-- Art. 7(3): referral to the Council of a decision, or of the absence of one after five
working days. -/
def mayReferImmediate (decisionTaken : Bool) (workingDaysElapsed : Nat) : Bool :=
  decisionTaken || immediateDecisionWorkingDays < workingDaysElapsed

theorem referral_after_silence : mayReferImmediate false 6 = true := by decide
theorem no_referral_too_early : mayReferImmediate false 5 = false := by decide

/-- Art. 8: Arts. 6 and 7 do not apply to Protocol 1 products. -/
def arts6and7Apply (protocol1Product : Bool) (s : Situation) : Bool :=
  !protocol1Product && procedure s == .arts6and7

theorem protocol1_excluded (s : Situation) : arts6and7Apply true s = false := by
  simp [arts6and7Apply]

/-- Art. 9 proviso: the conditions of Art. 21 or Art. 33(2) and (3) of the Agreement. -/
def agriculturalRouteOpen (art21Met art33Met : Bool) : Bool := art21Met || art33Met

/-- Art. 10: the Commission notifies the Association Council on behalf of the Community. -/
def associationCouncilNotifierIsCommission : Bool := true

/-- Art. 11: Treaty safeguards (Arts. 109h and 109i) remain available. -/
def treatySafeguardsAvailable : Bool := true

end EuLaw.ExternalRelations.EuropeAgreementProcedures1998
