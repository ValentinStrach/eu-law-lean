import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 2038/2006: multiannual funding for EMSA pollution response

Source: Regulation (EC) No 2038/2006 of the European Parliament and of the Council of
18 December 2006 on multiannual funding for the action of the European Maritime Safety Agency
in the field of response to pollution caused by ships, OJ L 394, 30.12.2006, p. 1, CELEX
32006R2038, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32006R2038>) on 17 December 2026.

## A numbering discrepancy, recorded not resolved

The OJ text served under CELEX 32006R2038 is headed "REGULATION (EC) No 1891/2006", and its
Art. 7 cites that same Regulation 1891/2006 (OJ L 394, 30.12.2006, p. 1) when amending
Regulation 1406/2002. The CELEX identifier and the coverage table of this repository call the
act 2038/2006. Both designations point to the same OJ document; this module records the
discrepancy for the maintainer rather than deciding which number is right.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 9: entry into force on the day following publication, 31 December 2006, the day before
  the funding period starts.

## Provisions modelled

* Art. 3: the three financed action groups (best practices and information, cooperation under
  regional agreements, operational assistance) as data, counted and proved distinct.
* Art. 4: the EUR 154 000 000 envelope for 1 January 2007 to 31 December 2013, proved to be
  exactly seven years, and proved to be seven times an annual 22 million, that average computed
  exactly.
* Art. 6: the penalty criteria, proved each necessary (effective, proportional, dissuasive).
* Art. 8: the mid-term report by 31 December 2010, proved to come after the evaluated
  2007-2009 period and before the end of the funding period.
* Art. 9: entry into force on 31 December 2006, proved to be the day before the funding period
  starts.

## Assumptions and readings

* Amounts are in euro, whole numbers; the annual average is the exact quotient of 154 million
  by seven, which the module proves to be 22 million without relying on the division.
* The action plan and the annual appropriations are data of the budgetary authority, not
  modelled.
* Not modelled: Arts. 1, 2 (objective and definitions), 5 (capabilities list), 7 (amendments to
  Regulation 1406/2002).
-/

namespace EuLaw.Transport.EMSAFunding

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3: the financed actions -/

/-- The three action groups of Art. 3. -/
inductive ActionGroup where
  | bestPractices
  | regionalCooperation
  | operationalAssistance
  deriving DecidableEq, Repr

/-- Art. 3(a) to (c), in the order of the text. -/
def actionGroups : List ActionGroup :=
  [.bestPractices, .regionalCooperation, .operationalAssistance]

theorem actionGroups_length : actionGroups.length = 3 := rfl

theorem actionGroups_nodup : actionGroups.Nodup := by decide

/-! ## Art. 4: the financial envelope -/

/-- Art. 4: EUR 154 000 000. -/
def envelopeEur : Nat := 154000000

/-- Art. 4: the funding period starts on 1 January 2007. -/
def fundingStart : Date := ⟨2007, 1, 1⟩

/-- And ends on 31 December 2013. -/
def fundingEnd : Date := ⟨2013, 12, 31⟩

/-- The period is exactly seven years: the day after it is the 84th month anniversary. -/
theorem funding_seven_years : fundingStart.addMonths 84 = fundingEnd.addDays 1 := by decide

/-- The period covers seven budget years, 2007 to 2013. -/
theorem funding_years : fundingEnd.year - fundingStart.year + 1 = 7 := by decide

/-- The envelope is seven times 22 million. -/
theorem envelope_is_seven_times : envelopeEur = 7 * 22000000 := by decide

/-- The annual average. -/
def annualAverageEur : Nat := envelopeEur / 7

/-- It is exactly 22 million. -/
theorem annualAverage_eq : annualAverageEur = 22000000 := by decide

/-! ## Art. 6: protection of the financial interests -/

/-- Art. 6(1): penalties must be effective, proportional and dissuasive. -/
def penaltyAdequate (effective proportional dissuasive : Bool) : Bool :=
  effective && proportional && dissuasive

theorem adequate_when_all_three : penaltyAdequate true true true = true := rfl

theorem ineffective_inadequate : penaltyAdequate false true true = false := rfl

theorem disproportionate_inadequate : penaltyAdequate true false true = false := rfl

theorem non_dissuasive_inadequate : penaltyAdequate true true false = false := rfl

/-! ## Art. 8: the mid-term evaluation -/

/-- Art. 8: the report is due by 31 December 2010. -/
def midTermReportBy : Date := ⟨2010, 12, 31⟩

/-- It evaluates the commitments and expenditure from 1 January 2007. -/
def evaluatedStart : Date := ⟨2007, 1, 1⟩

/-- To 31 December 2009. -/
def evaluatedEnd : Date := ⟨2009, 12, 31⟩

/-- The evaluated period ends before the report is due. -/
theorem evaluated_before_report : evaluatedEnd < midTermReportBy := by decide

/-- The report is due before the funding period ends, leaving room for an amendment proposal. -/
theorem report_within_funding : midTermReportBy < fundingEnd := by decide

/-- The evaluated period is a sub-period of the funding period. -/
theorem evaluated_within_funding : fundingStart ≤ evaluatedStart ∧ evaluatedEnd ≤ fundingEnd :=
  ⟨by decide, by decide⟩

/-! ## Art. 9: entry into force -/

/-- OJ L 394 of 30 December 2006. -/
def publication : Date := ⟨2006, 12, 30⟩

/-- Art. 9: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 9 is a one-day offset. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The act entered into force on 31 December 2006. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2006, 12, 31⟩ := by decide

/-- The day after entry into force is the first day of the funding period. -/
theorem next_day_funding : (⟨2006, 12, 31⟩ : Date).addDays 1 = fundingStart := by decide

/-- So the entry precedes the funding period. -/
theorem entry_before_funding : entryOn publication < fundingStart := by decide

/-! ## Art. 1: objective -/

/-- Art. 1: the Regulation sets the Community contribution to the Agency's budget for its
    pollution response tasks under Art. 2 of Regulation 1406/2002. -/
def legalBasisTasks : String := "Article 2 of Regulation (EC) No 1406/2002"

/-! ## Art. 2: definitions -/

/-- Art. 2: the two pollutant kinds, oil (OPRC 1990) and hazardous and noxious substances
    (OPRC-HNS Protocol 2000). -/
inductive Pollutant where
  | oil | hns
  deriving DecidableEq, Repr

/-- Art. 2(c) and (d): HNS means any substance other than oil, so the two kinds do not
    overlap. -/
def classify (isPetroleum : Bool) : Pollutant := if isPetroleum then .oil else .hns

theorem crude_is_oil : classify true = .oil := rfl

theorem chemical_is_hns : classify false = .hns := rfl

/-- Art. 2(b): regional agreements are between coastal States for mutual assistance. -/
def regionalAgreement (betweenCoastalStates mutualAssistance : Bool) : Bool :=
  betweenCoastalStates && mutualAssistance

/-! ## Art. 5: monitoring existing capabilities -/

/-- Art. 5: the Agency lists private and State response mechanisms per region, regularly. -/
def capabilityKinds : List String := ["private", "State"]

theorem capabilityKinds_count : capabilityKinds.length = 2 := rfl

/-! ## Art. 7: amendments to Regulation 1406/2002 -/

/-- Art. 7(b): the Executive Director reports by 31 January each year on the financial
    execution of the pollution plan. -/
def annualReportBy (year : Nat) : Date := ⟨year, 1, 31⟩

theorem report_2008 : annualReportBy 2008 = ⟨2008, 1, 31⟩ := rfl

/-- Art. 7: the two provisions added to Regulation 1406/2002. -/
def addedPoints : List String := ["Article 10(2)(l)", "Article 15(2)(g)"]

theorem addedPoints_count : addedPoints.length = 2 := rfl

end EuLaw.Transport.EMSAFunding
