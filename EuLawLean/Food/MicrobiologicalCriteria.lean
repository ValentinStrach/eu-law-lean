import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Microbiological criteria for foodstuffs: Regulation (EC) No 2073/2005

Source: Commission Regulation (EC) No 2073/2005 of 15 November 2005 on microbiological
criteria for foodstuffs, OJ L 338, 22.12.2005, p. 1, CELEX 32005R2073, ELI
<https://eur-lex.europa.eu/eli/reg/2005/2073/oj>, consolidated version 02005R2073-20260701
(amended many times, the latest amendments in force on that date), retrieved from CELLAR on
16 December 2026.

Checked figures and rules:
* Art. 1: the microbiological criteria and implementing rules for food business operators
  under Art. 4 of Regulation 852/2004, with verification by the competent authority.
* Art. 2: micro-organisms (bacteria, viruses, yeasts, moulds, algae, parasitic protozoa,
  parasitic helminths and their toxins), microbiological criterion, food safety criterion,
  process hygiene criterion, batch, shelf-life, ready-to-eat food, and the other
  definitions (a) to (q).
* Art. 3: compliance with the Annex I criteria, process hygiene criteria met and food safety
  criteria throughout the shelf-life; shelf-life studies under Annex II, in particular for
  ready-to-eat foods supporting Listeria monocytogenes growth.
* Art. 4: testing against the criteria; the sampling frequency chosen by the operator, at
  least that of Annex I where it provides one, adaptable to the size of the business
  provided safety is not endangered.
* Art. 5: Annex I methods and sampling plans as reference; sampling of processing areas
  (ISO 18593); Listeria sampling and Cronobacter risk monitoring; reduction of sample units
  with historical documentation; minimum plans; other procedures with equivalent
  guarantees; alternative analytical methods validated under EN ISO 16140-2 for the food
  category or a broad range; proprietary methods certified by an independent body with
  reassessment at least every five years.
* Art. 6: minced meat, meat preparations and meat products intended to be eaten cooked,
  fulfilling the Salmonella requirements, labelled as needing thorough cooking; no longer
  required from 1 January 2010 for poultrymeat.
* Art. 7: on unsatisfactory results, corrective actions: for a food safety criterion,
  withdrawal or recall under Art. 19 of Regulation 178/2002, further processing only before
  retail, other use if risk-free and authorised, mechanically separated meat with Salmonella
  only for heat-treated products; process hygiene criteria, the Annex I Chapter 2 actions.
* Art. 8: a transitional derogation until 31 December 2009, with at most one positive out of
  five sample units.
* Art. 9: trend analysis and action on a trend towards unsatisfactory results.
* Art. 10: review in the light of science, technology, emerging pathogens and risk
  assessments, in particular on Salmonella in carcases.
* Art. 11: repeal of Decision 93/51/EEC.
* Art. 12: entry into force on the twentieth day after publication (OJ of 22 December 2005,
  so 11 January 2006) and application from 1 January 2006.

Assumptions:
* The Annex I criteria (limits, sample plans) are parameters: the model keeps the rules on
  how to use them, not their values.
* "Satisfactory" and "unsatisfactory" results are Booleans.
* Dates are calendar days; the derogation end is 31 December 2009.

Not modelled: Annexes I and II (the criteria tables and the shelf-life study guidelines).
-/

namespace EuLaw.Food.MicrobiologicalCriteria

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: subject matter -/

/-- Art. 1: the operator's duties and the authority's verification. -/
def controlEffective (operatorDuties authorityVerifies : Bool) : Bool :=
  operatorDuties && authorityVerifies

/-- Art. 1: both levels are needed. -/
theorem control_needs_verification : controlEffective true false = false := rfl

/-! ## Art. 2: definitions -/

/-- Art. 2(a): the kinds of micro-organisms, with their toxins and metabolites. -/
def microOrganismKinds : List String :=
  ["bacteria", "viruses", "yeasts", "moulds", "algae", "parasitic protozoa",
    "parasitic helminths"]

/-- Art. 2(a): seven kinds. -/
theorem micro_organism_count : microOrganismKinds.length = 7 := rfl

/-- Art. 2(c) and (d): a food safety criterion applies to products placed on the market, a
    process hygiene criterion does not. -/
def appliesToMarket (isProcessHygieneCriterion : Bool) : Bool := !isProcessHygieneCriterion

/-- Art. 2(d): the process hygiene criterion is not for products on the market. -/
theorem process_criterion_not_market : appliesToMarket true = false := rfl

/-- Art. 2(d): above the indicative value, corrective actions are required. -/
def correctiveActionRequired (aboveIndicativeValue : Bool) : Bool := aboveIndicativeValue

/-! ## Art. 3: general requirements -/

/-- Art. 3(2): a shelf-life study is required for ready-to-eat foods supporting Listeria
    growth. -/
def shelfLifeStudyRequired (readyToEat supportsGrowth : Bool) : Bool :=
  readyToEat && supportsGrowth

/-- Art. 3(2): a ready-to-eat food supporting growth needs the study. -/
theorem study_required : shelfLifeStudyRequired true true = true := rfl

/-- Art. 3(2): a food that does not support growth does not. -/
theorem no_study_without_growth : shelfLifeStudyRequired true false = false := rfl

/-! ## Art. 4: testing and sampling frequency -/

/-- Art. 4(2): the operator's sampling frequency is at least the Annex I one. -/
def samplingFrequencyOk (planned annexMinimum : Nat) : Bool := decide (annexMinimum ≤ planned)

/-- Art. 4(2): matching the Annex is enough. -/
theorem frequency_at_minimum : samplingFrequencyOk 10 10 = true := rfl

/-- Art. 4(2): below it is not. -/
theorem frequency_below : samplingFrequencyOk 9 10 = false := rfl

/-! ## Art. 5: methods -/

/-- Art. 5(5): an alternative analytical method is validated and certified. -/
def methodAcceptable (validated certified : Bool) : Bool := validated && certified

/-- Art. 5(5): both conditions are needed. -/
theorem method_needs_certification : methodAcceptable true false = false := rfl

/-- Art. 5(5): the certification is reassessed at least every five years. -/
def certificationValid (yearsSinceReassessment : Nat) : Bool :=
  decide (yearsSinceReassessment ≤ 5)

/-- Art. 5(5): at five years, still valid. -/
theorem cert_at_5 : certificationValid 5 = true := rfl

/-- Art. 5(5): at six, not. -/
theorem cert_at_6 : certificationValid 6 = false := rfl

/-! ## Art. 6: labelling -/

/-- Art. 6: from 1 January 2010 the cooking label is no longer required for poultrymeat. -/
def poultryLabellingEnd : Date := ⟨2010, 1, 1⟩

/-- Art. 6: the label is required for other meats, and for poultrymeat only before 2010. -/
def cookingLabelRequired (poultryMeat : Bool) (d : Date) : Bool :=
  !poultryMeat || decide (d.toDays < poultryLabellingEnd.toDays)

/-- Art. 6: for poultrymeat in 2009 the label is still required. -/
theorem poultry_2009 : cookingLabelRequired true ⟨2009, 12, 31⟩ = true := rfl

/-- Art. 6: from 2010 it is not. -/
theorem poultry_2010 : cookingLabelRequired true ⟨2010, 1, 1⟩ = false := rfl

/-! ## Art. 7: unsatisfactory results -/

/-- Art. 7(2): a failed food safety criterion leads to withdrawal or recall. -/
def withdrawOrRecall (foodSafetyCriterionFailed : Bool) : Bool := foodSafetyCriterionFailed

/-- Art. 7(2): further processing is possible only before retail. -/
def furtherProcessingAllowed (atRetail : Bool) : Bool := !atRetail

/-- Art. 7(2): at retail, no further processing. -/
theorem no_processing_at_retail : furtherProcessingAllowed true = false := rfl

/-- Art. 7(2): another use needs both the absence of risk and the authority's authorisation.
    -/
def otherUseAllowed (riskFree authorised : Bool) : Bool := riskFree && authorised

/-- Art. 7(2): both conditions are needed. -/
theorem other_use_needs_authorisation : otherUseAllowed true false = false := rfl

/-- Art. 7(3): mechanically separated meat with Salmonella only for heat-treated products. -/
def msmUse (salmonellaFailed : Bool) : Bool := salmonellaFailed

/-! ## Art. 8: transitional derogation -/

/-- Art. 8(1): the end of the transitional derogation. -/
def derogationEnd : Date := ⟨2009, 12, 31⟩

/-- Art. 8(2)(c): no more than one positive out of five sample units. -/
def sampleAcceptable (positives : Nat) : Bool := decide (positives ≤ 1)

/-- Art. 8(2)(c): one positive is acceptable. -/
theorem one_positive : sampleAcceptable 1 = true := rfl

/-- Art. 8(2)(c): two are not. -/
theorem two_positives : sampleAcceptable 2 = false := rfl

/-- Art. 8(2)(c): the sample has five units. -/
def sampleUnits : Nat := 5

/-! ## Art. 9: trend analysis -/

/-- Art. 9: a trend towards unsatisfactory results calls for action. -/
def actionNeeded (trendTowardsUnsatisfactory : Bool) : Bool := trendTowardsUnsatisfactory

/-- Art. 9: without such a trend, no action is compelled. -/
theorem no_action_without_trend : actionNeeded false = false := rfl

/-! ## Arts. 10 to 12: review, repeal, entry into force -/

/-- Art. 10: a review is due on scientific or technological progress. -/
def reviewNeeded (newScience : Bool) : Bool := newScience

/-- Art. 11: Decision 93/51/EEC is repealed. -/
def inForceAfterRepeal (oldAct : Bool) : Bool := !oldAct

/-- Art. 11: the Decision is no longer in force. -/
theorem decision_repealed : inForceAfterRepeal true = false := rfl

/-- Publication in the Official Journal (OJ L 338, 22.12.2005, p. 1). -/
def published : Date := ⟨2005, 12, 22⟩

/-- Art. 12: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 12: entry into force is 20 days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 12: entry into force on 11 January 2006. -/
theorem inForce_day : inForce.toDays = (⟨2006, 1, 11⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 12: the date of application. -/
def appliesFrom : Date := ⟨2006, 1, 1⟩

/-- Art. 12: application from 1 January 2006 precedes entry into force on 11 January 2006,
    so the Regulation applies retroactively. -/
theorem application_before_entry : appliesFrom.toDays < inForce.toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Food.MicrobiologicalCriteria
