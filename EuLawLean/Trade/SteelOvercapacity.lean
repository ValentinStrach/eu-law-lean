import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Global overcapacity and the Union steel market: Regulation (EU) 2026/1384

Source: Regulation (EU) 2026/1384 of the European Parliament and of the Council of 17 June 2026
addressing the negative trade-related effects of global overcapacity on the Union steel market
and amending Regulation (EU) 2020/2170, OJ L, 2026/1384, 24.6.2026, CELEX 32026R1384, ELI
<https://eur-lex.europa.eu/eli/reg/2026/1384/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32026R1384).

Checked figures and rules:
* Art. 1: the objective (tariff quotas, an out-of-quota duty, possible bilateral safeguards)
  and the least-restrictive rule.
* Art. 2: annual tariff quotas per product category of Annex I, with the volumes of Annex II
  for yearly periods from 1 July to 30 June; the out-of-quota duty of 50 % ad valorem; the
  duty applies to all imports, including those under tariff preferences or autonomous
  preferences, except products from Iceland, Liechtenstein or Norway and from countries under
  bilateral safeguard measures.
* Art. 3: management under Arts. 49 to 54 of Implementing Regulation 2015/2447, quarterly
  administration, allocation stopped on the twentieth working day after the quarter, carry-
  over of unused volumes from 1 July 2026 to 30 June 2027, then by implementing act from
  1 July 2027, considering in particular an average use above 80 %.
* Art. 4: the importers' evidence of the country of "melt and pour" (e.g. a mill test
  certificate), with the first implementing act by 31 August 2026.
* Art. 5: the ten elements for the country distribution of the quotas, with the first
  implementing act applying from 1 July 2026 and an urgency procedure for that date.
* Art. 6: bilateral safeguard measures, by derogation from Regulation 2019/287.
* Art. 7: the Trade Barriers Committee of Regulation 2015/1843, with Art. 5 of Regulation
  182/2011 (examination) or Art. 8 with Art. 5 (urgency).
* Art. 8: the delegated amendment of the Annex II volumes, with a total between 14 400 000
  and 22 200 000 tonnes, and eight considerations (a) to (h).
* Art. 9: delegation for five years from 25 June 2026, report nine months before its end,
  tacit extension unless opposed three months before, two months of objection extended by
  two.
* Art. 10: urgency procedure for delegated acts.
* Art. 11: an online contact point.
* Art. 12: assessments by 31 December 2026 (product scope), by 30 June 2027 (further scope),
  by 30 June 2029 and every two years (scope), by 30 June 2028 (melt and pour as the quota
  basis), evaluations by 30 June 2029 and every three years, reports by 30 June 2028 and
  every two years.
* Art. 13: amendment of Regulation 2020/2170 for the United Kingdom goods entering Northern
  Ireland.
* Art. 14: entry into force on the day following publication (OJ of 24 June 2026, so 25 June
  2026); application from 1 July 2026; Arts. 4(2), 5(1)(a) to (i), 5(2) to (5), 6 and 7 from
  25 June 2026; Art. 4(1) from 1 October 2026; Art. 5(1)(j) from 1 October 2027.

Assumptions:
* The product categories and quota volumes of Annexes I and II are not reproduced: the
  50 % duty and the quota total are numbers.
* Origin kinds are an enumeration.
* Dates are calendar days.

Not modelled: the Annexes and the product categories.
-/

namespace EuLaw.Trade.SteelOvercapacity

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Arts. 1 and 2: quotas, duty, origin -/

/-- Art. 1(2): the least-restrictive rule.
    (The same predicate holds for any measure adopted.) -/
def proportionate (noMoreThanNecessary : Bool) : Bool := noMoreThanNecessary

/-- Art. 2(1): the first yearly quota period starts on 1 July 2026. -/
def yearlyPeriodStart : Date := ⟨2026, 7, 1⟩

/-- Art. 2(2): a yearly period lasts twelve months, to 30 June.
    (The model gives the start of the first period; later ones start on each 1 July.) -/
def yearlyPeriodMonths : Nat := 12

/-- Art. 2(3): the out-of-quota duty, in per cent ad valorem. -/
def outOfQuotaDuty : Nat := 50

/-- Art. 2(3): within the quota, no out-of-quota duty. -/
def withinQuota (quotaExhausted : Bool) : Bool := !quotaExhausted

/-- Art. 2(3): once exhausted, the duty applies. -/
theorem exhausted_pays : withinQuota true = false := rfl

/-- Art. 2(5): the EFTA countries excepted. -/
def exceptedEfta : List String := ["Iceland", "Liechtenstein", "Norway"]

/-- Art. 2(5): three countries. -/
theorem efta_count : exceptedEfta.length = 3 := rfl

/-- The origin of an import for Art. 2. -/
inductive OriginKind where
  | mfn
  | fta
  | autonomousPreference
  | norwayIcelandLiechtenstein
  | bilateralSafeguard
  deriving DecidableEq, Repr

/-- Art. 2(4) and (5): the duty applies to all origins except the two exceptions. -/
def dutyApplies : OriginKind → Bool
  | .mfn => true
  | .fta => true
  | .autonomousPreference => true
  | .norwayIcelandLiechtenstein => false
  | .bilateralSafeguard => false

/-- Art. 2(4): a free-trade-agreement origin is still caught. -/
theorem fta_caught : dutyApplies .fta = true := rfl

/-- Art. 2(4): an autonomous preference too. -/
theorem gsp_caught : dutyApplies .autonomousPreference = true := rfl

/-- Art. 2(5)(a): Norway, Iceland and Liechtenstein are excepted. -/
theorem efta_excepted : dutyApplies .norwayIcelandLiechtenstein = false := rfl

/-- Art. 2(5)(b): so are countries under bilateral safeguards. -/
theorem safeguard_excepted : dutyApplies .bilateralSafeguard = false := rfl

/-! ## Art. 3: administration of the quotas -/

/-- Art. 3(2): the quotas are administered quarterly. -/
def quarterly : Bool := true

/-- Art. 3(3): the allocation is stopped on the twentieth working day after the quarter. -/
def allocationStopWorkingDays : Nat := 20

/-- Art. 3(5)(b): the average-use threshold for carry-over, in basis points (80 %). -/
def averageUseThreshold : Nat := 8000

/-- Art. 3(5)(b): an average use above 80 %. -/
def aboveAverageThreshold (useBp : Nat) : Bool := decide (averageUseThreshold < useBp)

/-- Art. 3(5)(b): 80 % exactly is not above. -/
theorem at_threshold : aboveAverageThreshold 8000 = false := rfl

/-- Art. 3(5)(b): 80,01 % is. -/
theorem above_threshold : aboveAverageThreshold 8001 = true := rfl

/-- Art. 3(4): the carry-over of unused volumes is provided from 1 July 2026.
    (Later carry-overs need an implementing act, Art. 3(5).) -/
def carryOverPeriodStart : Date := ⟨2026, 7, 1⟩

/-- Art. 3(5): the first implementing act on carry-over applies from 1 July 2027. -/
def carryOverActStart : Date := ⟨2027, 7, 1⟩

/-- Art. 3: the act comes after the fixed carry-over period. -/
theorem carryOverOrder : carryOverPeriodStart.toDays < carryOverActStart.toDays := by decide

/-! ## Art. 4: melt and pour -/

/-- Art. 4(1): the importer provides evidence of the country of melt and pour. -/
def evidenceRequired (atImport : Bool) : Bool := atImport

/-- Art. 4(1): the evidence is required at import. -/
theorem evidence_at_import : evidenceRequired true = true := rfl

/-- Art. 4(2): the first implementing act on the evidence deadline. -/
def evidenceActDeadline : Date := ⟨2026, 8, 31⟩

/-! ## Art. 5: distribution criteria -/

/-- Art. 5(1): the ten elements for the country distribution. -/
def distributionCriteria : List String :=
  ["2013 market share", "product share 2022-2024", "free trade agreements",
    "third-country distortions", "ILO and environmental breaches", "GATT XXVIII agreements",
    "overcapacity understandings", "supply diversification", "candidate country security",
    "melt and pour information"]

/-- Art. 5(1): ten elements. -/
theorem criterion_count : distributionCriteria.length = 10 := rfl

/-! ## Arts. 6 and 7: safeguards and committee -/

/-- Art. 6(1): bilateral safeguard measures must comply with the free trade agreement. -/
def safeguardAllowed (ftaCompliant : Bool) : Bool := ftaCompliant

/-- Art. 6(1): a non-compliant measure is not allowed. -/
theorem safeguard_needs_compliance : safeguardAllowed false = false := rfl

/-- Art. 7(2): the examination procedure. -/
def examination (procedure : Bool) : Bool := procedure

/-- Art. 7(3): the urgency procedure. -/
def urgency (procedure : Bool) : Bool := procedure

/-! ## Art. 8: bounds of the quota total -/

/-- Art. 8(1): the total of the tariff quotas stays between 14,4 and 22,2 million tonnes. -/
def quotaTotalOk (total : Nat) : Bool :=
  decide (14400000 ≤ total) && decide (total ≤ 22200000)

/-- Art. 8(1): just below the floor is refused. -/
theorem below_floor : quotaTotalOk 14399999 = false := rfl

/-- Art. 8(1): the floor is accepted. -/
theorem at_floor : quotaTotalOk 14400000 = true := rfl

/-- Art. 8(1): the ceiling is accepted. -/
theorem at_ceiling : quotaTotalOk 22200000 = true := rfl

/-- Art. 8(1): just above it is refused. -/
theorem above_ceiling : quotaTotalOk 22200001 = false := rfl

/-! ## Art. 9: delegation -/

/-- Art. 9(2): the report is due nine months before the end of the five-year period. -/
def reportMonthsBefore : Nat := 9

/-- Art. 9(2): opposition three months before the end. -/
def oppositionMonths : Nat := 3

/-- Art. 9(6): the objection period is two months. -/
def objectionMonths : Nat := 2

/-- Art. 9(6): extended by two months. -/
def extendedObjectionMonths : Nat := 4

/-- Art. 9(6): the extended period is twice the ordinary one. -/
theorem extended_twice : extendedObjectionMonths = 2 * objectionMonths := rfl

/-- Art. 9(2): the report precedes the opposition window. -/
theorem report_before_opposition : oppositionMonths < reportMonthsBefore := by decide

/-! ## Art. 12: assessment, evaluation and report dates -/

/-- Art. 12(1): the product scope assessment. -/
def scopeAssessment : Date := ⟨2026, 12, 31⟩

/-- Art. 12(2): the further scope assessment. -/
def furtherScopeAssessment : Date := ⟨2027, 6, 30⟩

/-- Art. 12(5): the melt-and-pour assessment. -/
def meltPourAssessment : Date := ⟨2028, 6, 30⟩

/-- Art. 12(7): the first implementation report. -/
def firstReport : Date := ⟨2028, 6, 30⟩

/-- Art. 12(6): the first evaluation. -/
def firstEvaluation : Date := ⟨2029, 6, 30⟩

/-- Art. 12(3): the periodic scope assessment. -/
def periodicScopeAssessment : Date := ⟨2029, 6, 30⟩

/-- Art. 12: the assessment dates are ordered.
    -/
theorem assessments_ordered :
    scopeAssessment.toDays < furtherScopeAssessment.toDays ∧
      furtherScopeAssessment.toDays ≤ meltPourAssessment.toDays ∧
      meltPourAssessment.toDays ≤ firstEvaluation.toDays := by
  decide

/-! ## Art. 14: entry into force and application -/

/-- Publication in the Official Journal (OJ L, 2026/1384, 24.6.2026). -/
def published : Date := ⟨2026, 6, 24⟩

/-- Art. 14: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 14: entry into force is one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 14: entry into force on 25 June 2026. -/
theorem inForce_day : inForce.toDays = (⟨2026, 6, 25⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 14: the general date of application. -/
def appliesFrom : Date := ⟨2026, 7, 1⟩

/-- Art. 14: application follows entry into force. -/
theorem application_after_entry : inForce.toDays < appliesFrom.toDays := by
  rw [inForce_offset]
  decide

/-- Art. 14(a): the early provisions apply from 25 June 2026, the entry day. -/
theorem early_provisions : (⟨2026, 6, 25⟩ : Date).toDays = inForce.toDays := by
  rw [inForce_offset]
  decide

/-- Art. 14(b): the melt-and-pour evidence applies from 1 October 2026. -/
def meltPourEvidenceFrom : Date := ⟨2026, 10, 1⟩

/-- Art. 14(c): the last criterion applies from 1 October 2027. -/
def meltPourCriterionFrom : Date := ⟨2027, 10, 1⟩

/-- Art. 14: the three application dates are ordered. -/
theorem application_dates :
    appliesFrom.toDays < meltPourEvidenceFrom.toDays ∧
      meltPourEvidenceFrom.toDays < meltPourCriterionFrom.toDays := by
  decide

end EuLaw.Trade.SteelOvercapacity
