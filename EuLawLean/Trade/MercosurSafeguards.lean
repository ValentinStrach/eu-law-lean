import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Safeguard clauses of the EU-Mercosur agreements: Regulation (EU) 2026/687

Source: Regulation (EU) 2026/687 of the European Parliament and of the Council of 11 March
2026 implementing the bilateral safeguard clauses of the EU-Mercosur Partnership Agreement and
the EU-Mercosur Interim Trade Agreement for agricultural products, OJ L, 2026/687, 19.3.2026,
CELEX 32026R0687, ELI <https://eur-lex.europa.eu/eli/reg/2026/687/oj>, retrieved from CELLAR
on 16 December 2026 (never consolidated; the CELEX text carries version 32026R0687).

Checked figures and rules:
* Art. 1: the implementation of the bilateral safeguard clauses of the EMPA and the ITA for
  agricultural products.
* Art. 2: the Agreement is the ITA and, after entry into force, the EMPA; the interested
  parties; the Union industry (more than 50 % of total production, or not less than 25 % in
  exceptional circumstances); serious injury and its threat (clearly imminent, based on facts
  and not on allegation, conjecture or remote possibility); the transition period (12 years
  from entry into force, or 18 for goods eliminated in 10 years or more).
* Art. 3: the three conditions (increased imports, serious injury or threat, effect of the
  Agreement's concessions); the two forms of measure (suspension of a further reduction, or
  an increase capped by the lesser of the MFN applied rate and the base rate).
* Art. 4: constant monitoring of the sensitive products, with the market observatories, and
  a report to the European Parliament and the Council at least every six months; the
  Commission extends the monitoring on a reasoned request.
* Art. 5: investigation initiated on request of a Member State, of the Union industry or of
  an association, with sufficient prima facie evidence, and at least 36 months of data in
  the request.
* Art. 6: investigation of sensitive products without delay; the 5 % volume increase and
  the 5 % price undercutting as prima facie rules; other indications may suffice.
* Art. 7: conclusion within six months, extended by three in exceptional circumstances, and
  a four-month aim for sensitive products; the economic indicators; the Hearing Officer.
* Art. 8: prior surveillance measures, valid for a limited period (the second six-month
  period after the first six months).
* Art. 9: provisional measures in critical circumstances, advisory procedure, 21 days at
  most for sensitive products, five working days for a decision after a Member State's
  request, at most 200 days; refund if the conditions are not met; Paraguay exempted unless
  the investigation shows injury from its imports too.
* Art. 10: termination without measures, with a report.
* Art. 11: definitive measures, not beyond the transition period; Paraguay exempted unless
  injury from its imports.
* Art. 12: a duration of at most two years, extended by at most two years if the measure is
  still needed and the industry is adjusting.
* Art. 14: the report on the measures, the European Parliament's two months to invite the
  Commission, publication within three months.
* Art. 15: safeguard measures limited to the outermost regions in case of serious
  deterioration of their economic situation.
* Art. 16: anti-circumvention, with strengthened customs cooperation.
* Art. 17: delegated acts amending the Annex of sensitive products.
* Art. 18: delegation for 18 years from the entry into force of the Agreement, two months
  of objection (extended by two).
* Art. 19: the committee of Regulation 2015/478; the advisory procedure (Art. 4 of
  Regulation 182/2011), the examination one (Art. 5), the urgency one (Art. 8 with Art. 4).
* Art. 20: application to the ITA from its entry into force until the EMPA's, then to the
  EMPA.
* Art. 21: entry into force on the twentieth day following publication (OJ of 19 March 2026,
  so 8 April 2026).

Assumptions:
* Shares and percentages are in basis points.
* The Agreement's transition period is compared in years.
* Dates are calendar days.

* Art. 13: confidential information, summaries, anonymous applicants.

Outside the model: the Annex of sensitive products.
-/

namespace EuLaw.Trade.MercosurSafeguards

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 2: definitions -/

/-- Art. 2(10): the transition period, in years from entry into force. -/
def transitionYears : Nat := 12

/-- Art. 2(10)(b): 18 years for goods eliminated over 10 years or more. -/
def longTransitionYears : Nat := 18

/-- Art. 2(10): the long schedule gets the longer period. -/
theorem long_schedule_longer : transitionYears < longTransitionYears := by decide

/-- Art. 2(4): the Union industry share in basis points, over 50 % normally and at least
    25 % exceptionally. -/
def industryShareOk (shareBp : Nat) (exceptional : Bool) : Bool :=
  if exceptional then decide (2500 ≤ shareBp) else decide (5000 < shareBp)

/-- Art. 2(4): exactly 50 % is not enough normally. -/
theorem half_not_enough : industryShareOk 5000 false = false := rfl

/-- Art. 2(4): above 50 % is. -/
theorem above_half : industryShareOk 5001 false = true := rfl

/-- Art. 2(4): exceptionally, exactly 25 % is enough. -/
theorem quarter_exceptional : industryShareOk 2500 true = true := rfl

/-- Art. 2(4): below 25 %, not even exceptionally. -/
theorem below_quarter : industryShareOk 2499 true = false := rfl

/-- Art. 2(6): the threat of injury must rest on facts. -/
def threatBasedOnFacts (facts : Bool) : Bool := facts

/-- Art. 2(6): an allegation is not enough. -/
theorem threat_needs_facts : threatBasedOnFacts false = false := rfl

/-! ## Art. 3: principles -/

/-- Art. 3(1): the three conditions. -/
def safeguardConditions : List String :=
  ["increased imports", "serious injury or threat", "effect of the Agreement's concessions"]

/-- Art. 3(1): three conditions. -/
theorem condition_count : safeguardConditions.length = 3 := rfl

/-- Art. 3(1): all three must hold. -/
def conditionsMet (increased injured fromAgreement : Bool) : Bool :=
  increased && injured && fromAgreement

/-- Art. 3(1): without the Agreement's effect, no measure. -/
theorem no_measure_without_agreement_effect : conditionsMet true true false = false := rfl

/-- Art. 3(2)(b): the increased duty is capped by the lower of the MFN applied and base
    rates. -/
def cappedRate (mfn base : Nat) : Nat := min mfn base

/-- Art. 3(2)(b): the cap is one of the two rates. -/
theorem cap_is_one (a b : Nat) : cappedRate a b = a ∨ cappedRate a b = b := by
  unfold cappedRate
  by_cases h : a ≤ b
  · exact Or.inl (Nat.min_eq_left h)
  · exact Or.inr (Nat.min_eq_right (Nat.le_of_lt (Nat.lt_of_not_le h)))

/-! ## Art. 4: monitoring -/

/-- Art. 4(6): the monitoring report at least every six months. -/
def reportMonths : Nat := 6

/-! ## Art. 5: request for an investigation -/

/-- Art. 5(2)(e): at least 36 months of data in the request. -/
def dataMonths : Nat := 36

/-- Art. 5(2)(e): 36 months are three years. -/
theorem three_years : dataMonths = 3 * 12 := rfl

/-! ## Art. 6: prima facie evidence -/

/-- Art. 6(3): a volume increase of more than 5 % (in basis points). -/
def volumeSurge (increaseBp : Nat) : Bool := decide (500 < increaseBp)

/-- Art. 6(3): exactly 5 % is not a surge. -/
theorem at_5 : volumeSurge 500 = false := rfl

/-- Art. 6(3): just above is. -/
theorem above_5 : volumeSurge 501 = true := rfl

/-- Art. 6(3): the import price is at least 5 % below the domestic price. -/
def priceBelow (importPrice domesticPrice : Nat) : Bool :=
  decide (importPrice * 100 ≤ domesticPrice * 95)

/-- Art. 6(3): exactly 5 % below qualifies. -/
theorem five_below : priceBelow 95 100 = true := rfl

/-- Art. 6(3): less than 5 % below does not. -/
theorem less_below : priceBelow 96 100 = false := rfl

/-- Art. 6(3): prima facie evidence needs both the volume and the price conditions. -/
def primaFacie (volume price : Bool) : Bool := volume && price

/-- Art. 6(3): one condition alone is not enough. -/
theorem needs_both : primaFacie true false = false := rfl

/-! ## Art. 7: conduct of the investigation -/

/-- Art. 7(3): the investigation lasts six months. -/
def investigationMonths : Nat := 6

/-- Art. 7(3): extended by three months. -/
def extensionMonths : Nat := 3

/-- Art. 7(3): the sensitive products aim at four months. -/
def sensitiveTargetMonths : Nat := 4

/-- Art. 7(3): the sensitive aim is shorter. -/
theorem sensitive_shorter : sensitiveTargetMonths < investigationMonths := by decide

/-- Art. 7(3): the extended investigation lasts nine months. -/
theorem extended_total : investigationMonths + extensionMonths = 9 := rfl

/-! ## Art. 8: prior surveillance -/

/-- Art. 8(2): the surveillance may last two six-month periods, twelve months. -/
def surveillanceMonths : Nat := 12

/-! ## Art. 9: provisional measures -/

/-- Art. 9(5): at most 200 days. -/
def provisionalDays : Nat := 200

/-- Art. 9(3): at most 21 days for sensitive products. -/
def sensitiveAdoptionDays : Nat := 21

/-- Art. 9(4): five working days for a decision after a request. -/
def decisionWorkingDays : Nat := 5

/-- Art. 9: the adoption periods are within the provisional duration. -/
theorem adoption_within : sensitiveAdoptionDays < provisionalDays := by decide

/-- Art. 9(8): Paraguay is exempted unless injury also comes from its imports. -/
def paraguayExempted (injuryFromParaguay : Bool) : Bool := !injuryFromParaguay

/-- Art. 9(8): without injury from Paraguay, it is exempted. -/
theorem paraguay_exempt : paraguayExempted false = true := rfl

/-- Art. 9(8): with injury from Paraguay, it is not. -/
theorem paraguay_not_exempt : paraguayExempted true = false := rfl

/-- Art. 9(6): duties are refunded when the conditions are not met. -/
def dutiesRefunded (conditionsMet : Bool) : Bool := !conditionsMet

/-- Art. 9(6): no conditions, refund. -/
theorem refund_when_not_met : dutiesRefunded false = true := rfl

/-! ## Arts. 10 to 12: definitive measures -/

/-- Art. 12(1): the initial duration, in years. -/
def initialYears : Nat := 2

/-- Art. 12(2): the maximum extension, in years. -/
def maxExtensionYears : Nat := 2

/-- Art. 12: the maximum total duration is four years. -/
theorem max_total : initialYears + maxExtensionYears = 4 := rfl

/-- Art. 11(3): a measure does not outlast the transition period. -/
def withinTransition (measureEnd transitionEnd : Nat) : Bool := decide (measureEnd ≤ transitionEnd)

/-- Art. 11(3): on the last day, allowed. -/
theorem at_transition_end : withinTransition 10 10 = true := rfl

/-- Art. 11(3): beyond it, not. -/
theorem beyond_transition_end : withinTransition 11 10 = false := rfl

/-- Art. 12(2): an extension needs the continued necessity and evidence of adjustment.
    -/
def extensionJustified (stillNeeded adjusting : Bool) : Bool := stillNeeded && adjusting

/-- Art. 12(2): both are needed. -/
theorem extension_needs_both : extensionJustified true false = false := rfl

/-! ## Arts. 14 to 16: report, outermost regions, circumvention -/

/-- Art. 14(4): the European Parliament may invite the Commission within two months. -/
def parliamentMonths : Nat := 2

/-- Art. 15(1): an outermost region safeguard needs an outermost region. -/
def outermostAllowed (inOutermostRegion : Bool) : Bool := inOutermostRegion

/-- Art. 15(1): outside them, not allowed. -/
theorem not_outside : outermostAllowed false = false := rfl

/-- Art. 16: circumvention triggers strengthened customs cooperation. -/
def customsCooperation (circumvention : Bool) : Bool := circumvention

/-! ## Arts. 17 to 19: delegation and committee -/

/-- Art. 18(2): the delegation lasts 18 years. -/
def delegationYears : Nat := 18

/-- Art. 18(6): the objection period. -/
def objectionMonths : Nat := 2

/-- Art. 18(6): extended by two months. -/
def extendedObjectionMonths : Nat := 4

/-- Art. 18(6): the extended period is twice the ordinary one. -/
theorem extended_twice : extendedObjectionMonths = 2 * objectionMonths := rfl

/-- The kinds of decision under the Regulation. -/
inductive MeasureKind where
  | priorSurveillance
  | provisional
  | sensitiveProvisional
  | termination
  | definitive
  deriving DecidableEq, Repr

/-- The committee procedure. -/
inductive Procedure where
  | advisory
  | examination
  | urgency
  deriving DecidableEq, Repr

/-- Art. 19: the procedure of each kind of decision. -/
def procedureFor : MeasureKind → Procedure
  | .priorSurveillance => .advisory
  | .provisional => .advisory
  | .sensitiveProvisional => .urgency
  | .termination => .examination
  | .definitive => .examination

/-- Art. 19: a provisional measure and a sensitive one follow different procedures. -/
theorem procedures_differ : procedureFor .provisional ≠ procedureFor .sensitiveProvisional := by
  decide

/-! ## Arts. 20 and 21: the two Agreements and entry into force -/

/-- Art. 20(1): the Regulation applies to the EMPA once it is in force (the ITA before).
    (The Boolean is true for the EMPA, false for the ITA.) -/
def appliesToEmpa (empaInForce : Bool) : Bool := empaInForce

/-- Publication in the Official Journal (OJ L, 2026/687, 19.3.2026). -/
def published : Date := ⟨2026, 3, 19⟩

/-- Art. 21: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 21: entry into force is 20 days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 21: entry into force on 8 April 2026. -/
theorem inForce_day : inForce.toDays = (⟨2026, 4, 8⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-! ## Confidentiality (Art. 13) -/

/-- Art. 13(1): information received is used only for the purpose for which it was requested. -/
def useAllowed (purposeOfRequest purposeOfUse : String) : Bool := purposeOfRequest == purposeOfUse

/-- Art. 13(2) to (6): a piece of information supplied to the Commission. -/
structure SuppliedInformation where
  /-- Art. 13(3): confidentiality was requested, with reasons. -/
  requested : Bool
  reasoned : Bool := true
  /-- Art. 13(6): disclosure would have a significantly adverse effect on the supplier or the
      source. -/
  adverseEffect : Bool := false
  /-- Art. 13(5): basic technical and quality standards or uses of the product. -/
  basicStandards : Bool := false
  /-- Art. 13(3): a non-confidential summary was provided. -/
  summary : Bool := false
  /-- Art. 13(3): exceptionally, a statement of the reasons why no summary is possible. -/
  summaryImpossibleStated : Bool := false
  /-- Art. 13(2): the supplier expressly consents to disclosure. -/
  consent : Bool := false
  deriving DecidableEq, Repr

/-- Art. 13(3), (5) and (6): the information is confidential: a reasoned request not bearing on
    basic standards, or in any case an adverse effect. -/
def SuppliedInformation.confidential (i : SuppliedInformation) : Bool :=
  i.adverseEffect || (i.requested && i.reasoned && !i.basicStandards)

/-- Art. 13(2): confidential information is disclosed only with the express consent of its
    supplier. -/
def SuppliedInformation.mayDisclose (i : SuppliedInformation) : Bool :=
  !i.confidential || i.consent

/-- Art. 13(2): without consent confidential information stays undisclosed. -/
theorem confidential_not_disclosed (i : SuppliedInformation) (h : i.confidential = true)
    (hc : i.consent = false) : i.mayDisclose = false := by
  simp [SuppliedInformation.mayDisclose, h, hc]

/-- Art. 13(6): an adverse effect makes the information confidential without any request. -/
theorem adverse_effect_suffices (i : SuppliedInformation) (h : i.adverseEffect = true) :
    i.confidential = true := by
  simp [SuppliedInformation.confidential, h]

/-- Art. 13(5): a request on basic technical standards alone is not warranted. -/
theorem basic_standards_not_confidential (i : SuppliedInformation) (h : i.basicStandards = true)
    (ha : i.adverseEffect = false) : i.confidential = false := by
  simp [SuppliedInformation.confidential, h, ha]

/-- Art. 13(3): the supplier gives a summary or, exceptionally, says why there is none. -/
def SuppliedInformation.summaryDutyMet (i : SuppliedInformation) : Bool :=
  !i.confidential || i.summary || i.summaryImpossibleStated

/-- Art. 13(3), last sentence: an unjustified request whose supplier refuses both publication
    and a summary lets the Commission disregard the information. -/
def mayBeDisregarded (requestJustified willingToDisclose : Bool) : Bool :=
  !requestJustified && !willingToDisclose

/-- Art. 13(4): what the summary of confidential production, employment or price data shows. -/
inductive SummaryForm where
  | aggregated
  /-- Indexes for each period of 12 months under investigation. -/
  | twelveMonthIndexes
  deriving DecidableEq, Repr

/-- Art. 13(4): indexes replace aggregated data when even those would reveal a company's
    figures. -/
def summaryForm (aggregateEndangersConfidentiality : Bool) : SummaryForm :=
  if aggregateEndangersConfidentiality then .twelveMonthIndexes else .aggregated

/-- Art. 13(5): the identity of the applicants is kept confidential only in exceptional and
    justified circumstances, never on mere allegations. -/
def identityConfidential (exceptional justified : Bool) : Bool := exceptional && justified

/-- Art. 13(5): when the identities are withheld, the number of producers and the share of the
    Union production the applicants represent are disclosed (basis points). -/
def disclosedInstead (producers applicantsOutput unionOutput : Nat) : Nat × Nat :=
  (producers, applicantsOutput * 10000 / unionOutput)

/-- Art. 13(5): applicants producing 60 of 200 units among 12 producers: "12" and 30 %. -/
theorem disclosed_example : disclosedInstead 12 60 200 = (12, 3000) := by decide

/-- Art. 13(7): general information and the reasons of decisions may always be referred to, with
    regard for business secrets. -/
def referenceAllowed (generalOrReasons revealsBusinessSecret : Bool) : Bool :=
  generalOrReasons && !revealsBusinessSecret

end EuLaw.Trade.MercosurSafeguards
