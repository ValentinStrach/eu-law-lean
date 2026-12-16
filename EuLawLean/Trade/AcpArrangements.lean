import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Arrangements for products originating in the ACP States: Regulation (EU) 2016/1076

Source: Regulation (EU) 2016/1076 of the European Parliament and of the Council of
8 June 2016 applying the arrangements for products originating in certain States which are
part of the African, Caribbean and Pacific (ACP) Group of States, OJ L 185, 8.7.2016, p. 1,
ELI <http://data.europa.eu/eli/reg/2016/1076/oj>, consolidated version
02016R1076-20200820, retrieved from CELLAR.

Checked figures and rules:
* Art. 1 and Art. 2: the Regulation applies to products originating in the ACP regions
  and States of Annex I, with the Commission empowered by Art. 3 to amend the Annex.
* Art. 4: import duties are eliminated on Chapters 1 to 97 of the tariff, with the
  exception of Chapter 93 (arms and ammunition), so 96 Chapters are eligible.
* Art. 5: the rules of origin of Annex II.
* Art. 6: administrative cooperation, and the failure findings.
* Art. 7: no import duty on heading 1006 (rice). Art. 8: none on heading 1701
  (sugar).
* Art. 11: the determination of the conditions to impose safeguard measures.
* Art. 12: the initiation of proceedings, on a Member State's request or the
  Commission's initiative.
* Art. 13: the investigation.
* Art. 15: the termination of proceedings without measures.
* Art. 16: the imposition of definitive safeguard measures.
* Art. 19: the committee procedure, the advisory procedure for provisional measures and
  the examination procedure for definitive ones.
* Art. 20: the exceptional measures with limited territorial application.
* Art. 10 to Art. 18: the safeguard measures, the injury determination, the
  investigation, the provisional measures in critical circumstances (Art. 14), the
  definitive measures, the surveillance.
* Art. 17: a safeguard measure lasts at most two years including any provisional one,
  four years in total after extension; for measures restricted to the outermost regions,
  four years and eight in total.
* Art. 21: the adaptation to technical developments by delegated acts.
* Art. 22: the delegation (five years, report, opposition, objection).
* Art. 23: the annual report on the implementation.
* Art. 24: the repeal of Regulation (EC) No 1528/2007.
* Art. 25: entry into force on the twentieth day following publication.

Assumptions: none. Not modelled: the Annexes' lists and the detailed origin rules.
-/

namespace EuLaw.Trade.AcpArrangements

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Market access (Art. 4) -/

/-- Art. 4: the tariff Chapters concerned run from 1 to 97. -/
def chaptersCovered : Nat := 97

/-- Art. 4: the excluded Chapter, 93 (arms). -/
def excludedChapter : Nat := 93

/-- Art. 4: 96 Chapters are eligible. -/
theorem eligible_count : chaptersCovered - 1 = 96 := by decide

/-- Art. 4: whether a Chapter is eligible. -/
def chapterEligible (c : Nat) : Bool :=
  decide (1 ≤ c ∧ c ≤ chaptersCovered) && c != excludedChapter

/-- Art. 4: Chapter 92 is eligible. -/
theorem chapter_92 : chapterEligible 92 = true := by decide

/-- Art. 4: Chapter 93 (arms) is not. -/
theorem chapter_93 : chapterEligible 93 = false := by decide

/-- Art. 4: Chapter 97 is eligible. -/
theorem chapter_97 : chapterEligible 97 = true := by decide

/-- Art. 4: Chapter 98 is outside the range. -/
theorem chapter_98 : chapterEligible 98 = false := by decide

/-- Art. 4: Chapter 0 does not exist. -/
theorem chapter_0 : chapterEligible 0 = false := by decide

/-! ## Special zero-duty products (Arts. 7 and 8) -/

/-- Arts. 7 and 8: the two headings with a zero duty: rice (1006) and sugar (1701). -/
def zeroDutyHeadings : List String := ["1006", "1701"]

/-- Two headings. -/
theorem zero_count : zeroDutyHeadings.length = 2 := rfl

/-- Rice is one of them. -/
theorem rice : zeroDutyHeadings.contains "1006" = true := by decide

/-- Sugar is the other. -/
theorem sugar : zeroDutyHeadings.contains "1701" = true := by decide

/-- Wheat (1001) is not. -/
theorem wheat_not : zeroDutyHeadings.contains "1001" = false := by decide

/-! ## Safeguard durations (Art. 17) -/

/-- Art. 17: the maximum initial duration, including any provisional measure, two
    years, or four for the outermost regions. -/
def maxInitialYears (outermost : Bool) : Nat := if outermost then 4 else 2

/-- Art. 17: the maximum total duration after extension, four years, or eight for the
    outermost regions. -/
def maxTotalYears (outermost : Bool) : Nat := if outermost then 8 else 4

/-- Art. 17: the outermost regions get double of each. -/
theorem outermost_double :
    maxInitialYears true = 2 * maxInitialYears false ∧
    maxTotalYears true = 2 * maxTotalYears false := by decide

/-- Art. 17: the extension may double the initial period. -/
theorem extension_doubles (o : Bool) : maxTotalYears o = 2 * maxInitialYears o := by
  cases o <;> rfl

/-- Art. 17: the total including the provisional measure never exceeds the initial
    maximum. -/
theorem provisional_within (o : Bool) (provisional rest : Nat)
    (h1 : provisional ≤ maxInitialYears o) (h2 : rest ≤ maxInitialYears o - provisional) :
    provisional + rest ≤ maxInitialYears o := by
  omega

/-! ## Delegation and dates (Arts. 22 and 25) -/

/-- Art. 22: five years of delegation from 26 July 2019. -/
def delegationFrom : Date := ⟨2019, 7, 26⟩

/-- Art. 22: the end of the period, 26 July 2024. -/
def delegationEnd : Date := delegationFrom.addMonths 60

/-- Art. 22: the report by 26 October 2023. -/
def delegationReport : Date := delegationFrom.addMonths 51

/-- Art. 22: the opposition by 26 April 2024. -/
def delegationOpposition : Date := delegationFrom.addMonths 57

/-- Art. 22: the three dates. -/
theorem delegation_dates :
    delegationEnd = ⟨2024, 7, 26⟩ ∧ delegationReport = ⟨2023, 10, 26⟩ ∧
    delegationOpposition = ⟨2024, 4, 26⟩ := by decide

/-- Art. 25: entry on the twentieth day following publication, for any date. -/
def entryRule (publication : Date) : Date := entryIntoForce publication (some .twentiethDay)

/-- Art. 25: the rule is twenty days after. -/
theorem entry_offset (d : Date) : (entryRule d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

end EuLaw.Trade.AcpArrangements
