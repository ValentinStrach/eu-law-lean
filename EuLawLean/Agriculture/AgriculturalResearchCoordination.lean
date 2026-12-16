import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Coordination of agricultural research: Council Regulation (EEC) No 1728/74

Source: Council Regulation (EEC) No 1728/74 of 27 June 1974 on the coordination of
agricultural research, OJ L 182, 5.7.1974, p. 1, ELI
<http://data.europa.eu/eli/reg/1974/1728/oj>, consolidated version
01974R1728-20030605, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: coordination and promotion at Community level of the agricultural research of
  the Member States, in line with the general scientific and technological policy.
* Art. 2: the information and consultation system between the Member States and the
  Commission.
* Art. 3: the Member States' scientific, economic and financial information and the
  Commission's permanent inventory of the research activities.
* Art. 4: the examination of trends and the four forms of exchange: seminars, exchanges
  of research workers, study trips and scientific expertise.
* Art. 5(1): the Council decides on (a) the coordination of certain national research
  activities and (b) joint projects, under the Art. 43 procedure.
* Art. 5(2): the detailed rules are adopted under the Art. 8 committee procedure.
* Art. 6: dissemination of the results.
* Art. 7: the Standing Committee on Agricultural Research (SCAR), representatives of the
  Member States, presided by the Commission.
* Art. 8: the committee procedure, with the period of Art. 4(3) of Decision 1999/468/EC
  set at one month; the committee adopts its rules of procedure.
* Art. 9: the committee may examine any question from its Chair or a Member State.
* Art. 10: the Council decides on the Community's financial contribution.
* Art. 11: the periodic report with four listed contents: national organization, overall
  picture, progress report, forward study.

Assumptions: none. Not modelled: the research topics themselves, which the Council
decides later.
-/

namespace EuLaw.Agriculture.AgriculturalResearchCoordination

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Exchanges and decisions (Arts. 4 and 5) -/

/-- Art. 4(2): the four forms of exchange. -/
def exchangeForms : List String :=
  ["seminars", "exchanges of research workers", "study trips", "scientific expertise"]

/-- Four forms. -/
theorem exchange_count : exchangeForms.length = 4 := rfl

/-- The forms are distinct. -/
theorem exchange_distinct : exchangeForms.eraseDups.length = 4 := by decide

/-- Art. 5(1): the two kinds of Council decisions, coordination and joint projects. -/
inductive CouncilMeasure where
  /-- Coordination of national research. -/
  | coordination
  /-- Joint projects.
      -/
  | jointProject
  deriving DecidableEq, Repr

/-- Two kinds. -/
def councilMeasures : List CouncilMeasure := [.coordination, .jointProject]

/-- Two. -/
theorem measure_count : councilMeasures.length = 2 := rfl

/-- Art. 5(1): the Council acts under the Art. 43 Treaty procedure.
    -/
def councilProcedure : String := "Art. 43 of the Treaty"

/-- Art. 5(1): not the committee procedure of Art. 8 for the measures themselves. -/
theorem not_committee : councilProcedure ≠ "Art. 8 committee" := by decide

/-- Art. 5(2): the detailed rules, however, follow the Art. 8 committee procedure. -/
def detailedRulesProcedure : String := "Art. 8 committee"

/-! ## The committee (Arts. 7 and 8) -/

/-- Art. 7: the committee is composed of the Member State representatives, chaired by the Commission. -/
def committeeComposition : List String := ["Member State representatives", "Commission (chair)"]

/-- Two components. -/
theorem committee_count : committeeComposition.length = 2 := rfl

/-- Art. 8(2): the period of Art. 4(3) of Decision 1999/468/EC, one month. -/
def committeePeriodMonths : Nat := 1

/-- The period as a date deadline. -/
def committeeDeadline (start : Date) : Date := start.addMonths committeePeriodMonths

/-- A committee starting on 1 March 2026 must act by 1 April 2026. -/
theorem deadline_example : committeeDeadline ⟨2026, 3, 1⟩ = ⟨2026, 4, 1⟩ := by decide

/-- The committee period is shorter than the Art. 2(2)(b) reference year of the LFA rules:
    a structural difference between the two procedures. -/
theorem one_month_short : committeePeriodMonths < 12 := by decide

/-! ## The report (Art. 11) -/

/-- The four contents of the Commission's periodic report. -/
def reportContents : List String :=
  ["national organization", "overall picture", "progress report", "forward study"]

/-- Four contents. -/
theorem report_count : reportContents.length = 4 := rfl

/-- The report goes to two addressees, the Parliament and the Council. -/
def reportAddressees : List String := ["European Parliament", "Council"]

/-- Two addressees. -/
theorem addressee_count : reportAddressees.length = 2 := rfl

/-! ## The financial contribution (Art. 10) -/

/-- Art. 10: the financial contribution is decided by the Council. -/
def financialDecider : String := "Council"

/-- Art. 10: not by the Commission, unlike the dissemination measures of Art. 6. -/
theorem not_commission : financialDecider ≠ "Commission" := by decide

end EuLaw.Agriculture.AgriculturalResearchCoordination
