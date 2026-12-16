import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Adjustment of customs duties for United States goods: Regulation (EU) 2026/1455

Source: Regulation (EU) 2026/1455 of the European Parliament and of the Council of 25 June 2026
on the adjustment of customs duties on imports of certain goods originating in the United
States of America and opening of tariff quotas for imports of certain goods originating in the
United States of America, OJ L, 2026/1455, 30.6.2026, CELEX 32026R1455, ELI
<https://eur-lex.europa.eu/eli/reg/2026/1455/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32026R1455).

Checked figures and rules:
* Art. 1: the customs duties on the Annex I goods originating in the United States are 0 %;
  for the Annex II goods the ad valorem component is not applied but the specific duty
  (where the import price falls below the entry price) is maintained.
* Art. 2: tariff quotas for the Annex III goods, with the preferential in-quota rates and
  volumes of Annex III applied for consecutive 12-month periods, the first starting on
  1 July 2026, and managed under Arts. 49 to 54 of Implementing Regulation 2015/2447.
* Art. 3: the suspension of Arts. 1 and 2 after an examination, in four circumstances: (a)
  failure by the United States to implement the Joint Statement of 21 August 2025, (b)
  undermining its objectives, market access, discriminatory targeting or disruption, (c)
  sufficient indication of such future action, (d) change of objective circumstances; and a
  suspension of Art. 1 for the steel and aluminium goods of CN chapters 72, 73 and 76 where,
  on 31 December 2026, the United States continues to apply a tariff above 15 % on steel and
  aluminium derivatives, with a Commission report by 1 December 2026; both suspensions last
  while the circumstances persist and follow the examination procedure of Art. 5(2).
* Art. 4: safeguard measures on serious injury or its threat, on a request of three or more
  Member States, of the Union industry or of a representative, or at the Commission's own
  initiative; the Union industry is the producers as a whole, or those whose output is over
  50 % and, in exceptional circumstances, not less than 25 % of total Union production.
* Art. 5: the Trade Barriers Committee of Regulation 2015/1843, with the examination
  procedure (Art. 5 of Regulation 182/2011).
* Art. 6: non-preferential origin under the Union Customs Code until the preferential rules
  are adopted.
* Art. 7: monitoring, information every three months from 2 January 2027, and a
  comprehensive assessment by 30 June 2029 covering five listed topics, with a possible
  extension proposal.
* Art. 8: entry into force on the day following publication (OJ of 30 June 2026, so 1 July
  2026) and application from 1 July 2026 until 31 December 2029.

Assumptions:
* The Annexes are not reproduced: a good is classified in one of the three Annex groups.
* Duty components are natural numbers; the share of the Union industry is in basis points.
* Dates are calendar days.

Not modelled: the goods lists of Annexes I, II and III and their quota volumes.
-/

namespace EuLaw.Trade.USDutyAdjustment

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: adjustment of duties -/

/-- The Annex a good is listed in. -/
inductive GoodsAnnex where
  | annexI
  | annexII
  | unlisted
  deriving DecidableEq, Repr

/-- Art. 1: the ad valorem duty after the adjustment. -/
def adValoremDuty : GoodsAnnex → Nat → Nat
  | .annexI, _ => 0
  | .annexII, _ => 0
  | .unlisted, tariff => tariff

/-- Art. 1: the specific duty after the adjustment. -/
def specificDuty : GoodsAnnex → Nat → Nat
  | .annexI, _ => 0
  | .annexII, specific => specific
  | .unlisted, specific => specific

/-- Art. 1(1): Annex I goods pay nothing at all. -/
theorem annexI_zero (t s : Nat) : adValoremDuty .annexI t = 0 ∧ specificDuty .annexI s = 0 :=
  ⟨rfl, rfl⟩

/-- Art. 1(2): Annex II goods pay no ad valorem duty. -/
theorem annexII_no_advalorem (t : Nat) : adValoremDuty .annexII t = 0 := rfl

/-- Art. 1(2): but keep the specific duty. -/
theorem annexII_keeps_specific (s : Nat) : specificDuty .annexII s = s := rfl

/-- Art. 1: unlisted goods keep both components. -/
theorem unlisted_unchanged (t s : Nat) :
    adValoremDuty .unlisted t = t ∧ specificDuty .unlisted s = s := ⟨rfl, rfl⟩

/-! ## Art. 2: tariff quotas -/

/-- Art. 2(2): the first 12-month quota period starts on 1 July 2026. -/
def quotaPeriodStart : Date := ⟨2026, 7, 1⟩

/-- Art. 2(2): the length of a quota period, in months. -/
def quotaPeriodMonths : Nat := 12

/-- Art. 2(2): the start of the nth period. -/
def quotaPeriod (n : Nat) : Date := quotaPeriodStart.addMonths (quotaPeriodMonths * n)

/-- Art. 2(2): the first period starts on 1 July 2026. -/
theorem first_period : quotaPeriod 0 = quotaPeriodStart := rfl

/-- Art. 2(2): the second period starts twelve months later. -/
theorem second_period : quotaPeriod 1 = quotaPeriodStart.addMonths 12 := rfl

/-- Art. 2(3): the quotas are managed by the Commission and the Member States. -/
def quotaManaged (jointly : Bool) : Bool := jointly

/-! ## Art. 3: suspension -/

/-- Art. 3(1): the four circumstances of suspension. -/
def suspensionGrounds : List String :=
  ["Joint Statement not implemented", "objectives undermined or market access impaired",
    "indication of future action", "change of objective circumstances"]

/-- Art. 3(1): four grounds. -/
theorem suspension_ground_count : suspensionGrounds.length = 4 := rfl

/-- Art. 3(2): the 15 % steel and aluminium tariff ceiling, in basis points. -/
def steelTariffCeilingBp : Nat := 1500

/-- Art. 3(2): a United States rate is above the ceiling. -/
def aboveCeiling (rateBp : Nat) : Bool := decide (steelTariffCeilingBp < rateBp)

/-- Art. 3(2): at 15 % it is not above. -/
theorem at_ceiling : aboveCeiling 1500 = false := rfl

/-- Art. 3(2): above 15 % it is. -/
theorem above_ceiling : aboveCeiling 1501 = true := rfl

/-- Art. 3(2): the report date. -/
def reportDeadline : Date := ⟨2026, 12, 1⟩

/-- Art. 3(2): the assessment date. -/
def assessmentDate : Date := ⟨2026, 12, 31⟩

/-- Art. 3(2): the report comes before the assessment. -/
theorem report_before_assessment : reportDeadline.toDays < assessmentDate.toDays := by decide

/-- Art. 3(3): the suspension lasts while the circumstances persist. -/
def suspensionEnds (circumstancesPersist : Bool) : Bool := !circumstancesPersist

/-! ## Art. 4: safeguards -/

/-- Art. 4(2): three or more Member States may request an investigation. -/
def memberStatesNeeded : Nat := 3

/-- Art. 4(2): the request is sufficient from three Member States. -/
def requestSufficient (n : Nat) : Bool := decide (memberStatesNeeded ≤ n)

/-- Art. 4(2): two are not enough. -/
theorem two_not_enough : requestSufficient 2 = false := rfl

/-- Art. 4(2): three are. -/
theorem three_enough : requestSufficient 3 = true := rfl

/-- Art. 4(5)(a): the Union industry share in basis points, over 50 % normally and at least
    25 % in exceptional circumstances. -/
def industryShareOk (shareBp : Nat) (exceptional : Bool) : Bool :=
  if exceptional then decide (2500 ≤ shareBp) else decide (5000 < shareBp)

/-- Art. 4(5)(a): exactly 50 % is not enough normally. -/
theorem half_not_enough : industryShareOk 5000 false = false := rfl

/-- Art. 4(5)(a): above 50 % is. -/
theorem above_half : industryShareOk 5001 false = true := rfl

/-- Art. 4(5)(a): exceptionally, exactly 25 % is enough. -/
theorem quarter_exceptional : industryShareOk 2500 true = true := rfl

/-- Art. 4(5)(a): below 25 %, not even exceptionally. -/
theorem below_quarter : industryShareOk 2499 true = false := rfl

/-! ## Art. 5: committee -/

/-- Art. 5(2): the examination procedure. -/
def examination (examinationProcedure : Bool) : Bool := examinationProcedure

/-- Art. 5(2): it applies. -/
theorem examination_applies : examination true = true := rfl

/-! ## Art. 6: rules of origin -/

/-- Art. 6: non-preferential origin until the preferential rules are adopted. -/
def nonPreferential (preferentialAdopted : Bool) : Bool := !preferentialAdopted

/-- Art. 6: by default the non-preferential rules apply. -/
theorem non_preferential_default : nonPreferential false = true := rfl

/-- Art. 6: once the preferential rules exist, they replace them. -/
theorem preferential_once_adopted : nonPreferential true = false := rfl

/-! ## Art. 7: monitoring and assessment -/

/-- Art. 7(1): the first quarterly information date. -/
def quarterlyStart : Date := ⟨2027, 1, 2⟩

/-- Art. 7(2): the five topics of the comprehensive assessment. -/
def assessmentTopics : List String :=
  ["imports and exports", "trade flows by Member State and sector",
    "trade with third countries", "customs revenue", "SMEs"]

/-- Art. 7(2): five topics. -/
theorem assessment_topic_count : assessmentTopics.length = 5 := rfl

/-- Art. 7(2): the comprehensive assessment date. -/
def comprehensiveAssessment : Date := ⟨2029, 6, 30⟩

/-- Art. 8: the end of application. -/
def applicationEnd : Date := ⟨2029, 12, 31⟩

/-- Art. 7(2): the assessment is due before the end of application. -/
theorem assessment_before_end : comprehensiveAssessment.toDays < applicationEnd.toDays := by
  decide

/-! ## Art. 8: entry into force and application -/

/-- Publication in the Official Journal (OJ L, 2026/1455, 30.6.2026). -/
def published : Date := ⟨2026, 6, 30⟩

/-- Art. 8: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 8: entry into force is one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 8: entry into force on 1 July 2026. -/
theorem inForce_day : inForce.toDays = (⟨2026, 7, 1⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 8: the start of application, 1 July 2026. -/
def appliesFrom : Date := ⟨2026, 7, 1⟩

/-- Art. 8: entry into force coincides with the start of application. -/
theorem entry_is_application : inForce.toDays = appliesFrom.toDays := by
  rw [inForce_offset]
  decide

/-- Art. 2(2): the first quota period also starts on that day. -/
theorem quota_starts_with_application : quotaPeriodStart.toDays = appliesFrom.toDays := rfl

/-- Art. 8: application ends after it starts. -/
theorem application_ordered : appliesFrom.toDays < applicationEnd.toDays := by decide

end EuLaw.Trade.USDutyAdjustment
