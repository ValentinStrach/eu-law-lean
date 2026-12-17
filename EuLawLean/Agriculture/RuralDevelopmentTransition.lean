import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 1310/2013: transitional rural development rules

Source: Regulation (EU) No 1310/2013 of the European Parliament and of the Council of
17 December 2013 laying down certain transitional provisions on support for rural development
by the European Agricultural Fund for Rural Development (EAFRD), amending Regulation (EU) No
1305/2013 as regards resources and their distribution in respect of the year 2014, and amending
Council Regulation (EC) No 73/2009 and Regulations (EU) No 1307/2013, (EU) No 1306/2013 and
(EU) No 1308/2013, OJ L 347, 20.12.2013, p. 865, ELI
<http://data.europa.eu/eli/reg/2013/1310/oj>, consolidated version of 20 December 2013
(`02013R1310-20131220`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02013R1310-20131220>) on 17 December 2026.

## Legal status on 17 December 2026

* The 2014 transitional provisions have run their course; the text is the one in force at the
  date of the consolidated version used here (never amended after 20 December 2013).
* Art. 11: entry into force on the day of publication (20 December 2013), application from
  1 January 2014.

## Provisions modelled

* Art. 1(1): a new legal commitment in 2014 only if the application is submitted strictly
  before the adoption of the 2014-2020 programme, proved on both sides (the same day refused).
* Art. 2: the continued application of Articles 50a and 51 of Regulation 1698/2005 until
  31 December 2014, that day included and the next excluded.
* Art. 3(1): the eligibility windows, from 1 January 2014 to 31 December 2015 (2016 for
  Croatia) where the allocation is used up, and after that end otherwise, every boundary
  proved.
* Art. 5: the raised contribution caps, 95 % in convergence, outermost and small Aegean
  regions against 85 % elsewhere, proved strictly higher.
* Art. 6: advances from 16 October 2014, capped at 50 % of direct payments and 80 % for beef
  and veal, the caps proved ordered and the start date proved on both sides.
* Art. 11: entry into force on the publication day itself (shared `entryIntoForce` with
  `.dayOfPublication`), proved, and application from 1 January 2014, proved after it.

## Assumptions and readings

* Dates are compared as day numbers; the windows are closed at both ends as the text's
  "between ... and ..." says.
* The contribution caps and advance caps are whole percentages.
* Not modelled: Arts. 4, 6 (the amendments of other Regulations beyond the advance caps), 7,
  8, 9 and 10, which amend other acts' provisions, and Annex I.
-/

namespace EuLaw.Agriculture.RuralDevelopmentTransition

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1(1): new commitments in 2014 -/

/-- Art. 1(1): a new legal commitment in 2014 is allowed only if the application for support is
    submitted before the adoption of the 2014-2020 rural development programme. -/
def commitmentAllowed (application programmeAdoption : Date) : Bool :=
  decide (application < programmeAdoption)

/-- One day before: allowed. -/
theorem day_before_allowed : commitmentAllowed ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = true := by decide

/-- The same day: refused, the application must come first. -/
theorem same_day_refused : commitmentAllowed ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = false := by decide

/-- One day after: refused. -/
theorem day_after_refused : commitmentAllowed ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩ = false := by decide

/-! ## Art. 2: continued application until 31 December 2014 -/

/-- Art. 2: Articles 50a and 51 of Regulation 1698/2005 continue to apply until 31 December
    2014. -/
def continuesUntil : Date := ⟨2014, 12, 31⟩

/-- Art. 2: still applies on a date up to 31 December 2014. -/
def continues (d : Date) : Bool :=
  decide (d ≤ continuesUntil)

/-- The last day still counts. -/
theorem last_day_continues : continues ⟨2014, 12, 31⟩ = true := by decide

/-- The day after does not. -/
theorem day_after_stops : continues ⟨2015, 1, 1⟩ = false := by decide

/-! ## Art. 3(1): eligibility of expenditure -/

/-- Art. 3(1): the start of the window, 1 January 2014. -/
def windowStart : Date := ⟨2014, 1, 1⟩

/-- Art. 3(1): the end of the window, 31 December 2016 for Croatia and 31 December 2015
    otherwise. -/
def windowEnd (croatia : Bool) : Date :=
  if croatia then ⟨2016, 12, 31⟩ else ⟨2015, 12, 31⟩

/-- Art. 3(1): where the allocation is used up, payments up to the window end; otherwise only
    payments after it. -/
def eafrdEligible (croatia allocationUsedUp : Bool) (d : Date) : Bool :=
  if allocationUsedUp then decide (windowStart ≤ d ∧ d ≤ windowEnd croatia)
  else decide (windowEnd croatia < d)

/-- Used up: the last day is still eligible. -/
theorem last_day_used_up : eafrdEligible false true ⟨2015, 12, 31⟩ = true := by decide

/-- Used up: the day after is not. -/
theorem day_after_used_up : eafrdEligible false true ⟨2016, 1, 1⟩ = false := by decide

/-- Not used up: the day after the end is eligible. -/
theorem day_after_not_used_up : eafrdEligible false false ⟨2016, 1, 1⟩ = true := by decide

/-- Not used up: the last day itself is not. -/
theorem last_day_not_used_up : eafrdEligible false false ⟨2015, 12, 31⟩ = false := by decide

/-- Nothing before 1 January 2014. -/
theorem before_start : eafrdEligible false true ⟨2013, 12, 31⟩ = false := by decide

/-- Croatia has one more year: 31 December 2016 eligible. -/
theorem croatia_extra_year : eafrdEligible true true ⟨2016, 12, 31⟩ = true := by decide

/-- And it ends on 1 January 2017. -/
theorem croatia_ends : eafrdEligible true true ⟨2017, 1, 1⟩ = false := by decide

/-! ## Art. 5: raised contribution caps -/

/-- Art. 5: 95 % in convergence, outermost and small Aegean regions, 85 % elsewhere. -/
def contributionCapPct (convergenceOrOutermost : Bool) : Nat :=
  if convergenceOrOutermost then 95 else 85

/-- The convergence cap is strictly higher. -/
theorem convergence_higher : contributionCapPct false < contributionCapPct true := by decide

/-! ## Art. 6: advances -/

/-- Art. 6: advances may be paid from 16 October 2014. -/
def advanceFrom : Date := ⟨2014, 10, 16⟩

/-- Art. 6: an advance is allowed on a date from 16 October 2014. -/
def advanceAllowed (d : Date) : Bool :=
  decide (advanceFrom ≤ d)

/-- The first day is allowed. -/
theorem advance_on_start : advanceAllowed ⟨2014, 10, 16⟩ = true := by decide

/-- The day before is not. -/
theorem advance_before : advanceAllowed ⟨2014, 10, 15⟩ = false := by decide

/-- Art. 6: advances up to 50 % of direct payments, 80 % for beef and veal. -/
def advanceCapPct (beefVeal : Bool) : Nat :=
  if beefVeal then 80 else 50

/-- The beef and veal cap is higher. -/
theorem beef_veal_higher : advanceCapPct false < advanceCapPct true := by decide

/-! ## Art. 11: entry into force and application -/

/-- OJ L 347 of 20 December 2013. -/
def publication : Date := ⟨2013, 12, 20⟩

/-- Art. 11: entry into force on the day of publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- With the publication-day rule, entry into force is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- The Regulation entered into force on 20 December 2013. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2013, 12, 20⟩ := rfl

/-- Art. 11: application from 1 January 2014. -/
def applicationStart : Date := ⟨2014, 1, 1⟩

/-- Application starts after entry into force. -/
theorem application_after_entry : entryOn publication < applicationStart := by decide

/-! ## Art. 4: Regulation 73/2009 in 2014 -/

/-- Art. 4: for 2014, references of Regulation 1305/2013 are read as references to Regulation
    73/2009 (cross-compliance, active farmer, young farmers). -/
def readIn2014 (ref : String) : String :=
  if ref == "Chapter I of Title VI of Regulation 1306/2013" then "Arts. 5 and 6 and Annexes II and III of Regulation 73/2009"
  else if ref == "Art. 19 of Regulation 1307/2013" then "Art. 132 of Regulation 73/2009"
  else if ref == "Art. 17 of Regulation 1307/2013" then "Art. 121 of Regulation 73/2009"
  else ref

theorem crosscompliance_2014 :
    readIn2014 "Chapter I of Title VI of Regulation 1306/2013" =
      "Arts. 5 and 6 and Annexes II and III of Regulation 73/2009" := by decide

theorem art19_2014 : readIn2014 "Art. 19 of Regulation 1307/2013" = "Art. 132 of Regulation 73/2009" := by
  decide

/-! ## Arts. 7 to 10: amendments to the four CAP Regulations -/

/-- Arts. 7 to 10: the Regulations amended, one per article. -/
def amendedRegulations : List (Nat × String) :=
  [(7, "1307/2013"), (8, "1306/2013"), (9, "1308/2013"), (10, "1305/2013")]

theorem amended_count : amendedRegulations.length = 4 := rfl

/-- Art. 8(2), new Art. 119a of Regulation 1306/2013: for financial year 2014 the certification
    body need not opine on legality and regularity. -/
def legalityOpinionNeeded (financialYear : Nat) : Bool := financialYear != 2014

theorem not_in_2014 : legalityOpinionNeeded 2014 = false := rfl

theorem needed_in_2015 : legalityOpinionNeeded 2015 = true := rfl

/-- Art. 9(1), new Art. 214a of Regulation 1308/2013: Finland's national aids must be
    degressive and in 2020 at most 30 % of the 2013 amount. -/
def finnishAidOk (aid2013 aid2020 : Nat) : Bool := decide (aid2020 * 100 ≤ aid2013 * 30)

theorem thirty_percent_ok : finnishAidOk 1000 300 = true := by decide

theorem above_thirty : finnishAidOk 1000 301 = false := by decide

/-- Art. 10(1), new Art. 31(6) of Regulation 1305/2013: Croatia completes the fine-tuning by
    31 December 2014. -/
def croatianFineTuningBy : Date := ⟨2014, 12, 31⟩

theorem fineTuning_in_first_year : applicationStart < croatianFineTuningBy := by decide

end EuLaw.Agriculture.RuralDevelopmentTransition
