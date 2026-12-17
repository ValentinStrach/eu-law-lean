import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 77/98: applying the EC-Macedonia Cooperation Agreement

Source: Council Regulation (EC) No 77/98 of 9 January 1998 on certain procedures for applying the
Cooperation Agreement between the European Community and the former Yugoslav Republic of
Macedonia, OJ L 8, 14.1.1998, p. 1, ELI <http://data.europa.eu/eli/reg/1998/77/oj>, text retrieved
from CELLAR (<http://publications.europa.eu/resource/celex/31998R0077>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 4: entry into force on the day following publication, 15 January 1998, but application
  only from the entry into force of the Cooperation Agreement, a later date published in the OJ.

## Provisions modelled

* Art. 2(2): the Commission-assisted Customs Code Committee, the deferral of application of at
  most one month and the Council's decision within that same window, proved to be exactly the
  deferral, with a two-month deferral proved to exceed the maximum.
* Art. 2(3): a question reaches the committee from its chairman or from a Member State, each
  proved sufficient.
* Art. 3(1): duties re-established until the end of the calendar year, the end-of-year date
  proved not before the event.
* Art. 3(2): the 80 % threshold in basis points, strictly below proved on both sides (7 999
  suspends, 8 000 does not), and the two consecutive years proved necessary.
* Art. 3(3): the 5 % annual increase postponed by a one-year extension, computed exactly and
  proved monotone in the volume.
* Art. 4: entry into force exactly one day after publication, and application from a separate
  Agreement date, proved not to follow from the Regulation's own entry into force.

## Assumptions and readings

* Art. 1 names the procedure of Art. 27 of Regulation (EEC) No 805/68 or of the corresponding
  provisions of other market organisations; it is a reference to another act's committee
  procedure and is not modelled.
* Art. 2(2)(a): "not more than one month from the date of such communication" is the deferral,
  computed with Regulation 1182/71 where a date is used.
* Art. 3(2): the share of the amount laid down is given in basis points, as elsewhere in this
  repository; "less than 80 %" is strict.
* Art. 3(3): the 5 % increase is `volume * 5 / 100`, integer division documented by its guards.
* The Agreement's entry into force date is a parameter, as Art. 4 says it is published later.
-/

namespace EuLaw.Trade.MacedoniaCooperation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 2(2): deferral and Council window -/

/-- Art. 2(2)(a): the Commission may defer application for at most one month. -/
def maxDeferralMonths : Nat := 1

/-- Art. 2(2)(b): the Council decides within the deferral period. -/
def councilWindowMonths : Nat := maxDeferralMonths

/-- The Council's window is exactly the one-month deferral. -/
theorem councilWindow_eq : councilWindowMonths = 1 := rfl

/-- Two months would exceed the maximum deferral. -/
theorem two_months_exceeds : maxDeferralMonths < 2 := by decide

/-- Art. 2(2)(a) as a date: the deferral ends no earlier than one month after the communication
    (a Regulation 1182/71 period, holidays are a parameter). -/
def deferralEnd (hol : List Date) (communication : Date) : Nat :=
  Reg1182_71.periodEnd hol communication (.months 1)

theorem lastDay_le_deferralEnd (hol : List Date) (d : Date) :
    (d.addMonths 1).toDays ≤ deferralEnd hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.months 1)

/-! ## Art. 2(3): questions for the committee -/

/-- Art. 2(3): a question is raised by the chairman or by a Member State. -/
def questionRaised (chairman memberState : Bool) : Bool :=
  chairman || memberState

theorem no_question_from_neither : questionRaised false false = false := rfl

theorem question_from_chairman : questionRaised true false = true := rfl

theorem question_from_member_state : questionRaised false true = true := rfl

/-! ## Art. 3(1): end of the calendar year -/

/-- Art. 3(1): the last day of the calendar year of a date. -/
def endOfYear (d : Date) : Date := ⟨d.year, 12, 31⟩

theorem endOfYear_june : endOfYear ⟨2026, 6, 15⟩ = ⟨2026, 12, 31⟩ := rfl

theorem endOfYear_december : endOfYear ⟨2026, 12, 1⟩ = ⟨2026, 12, 31⟩ := rfl

/-- The re-established duties run at least to the event date itself. -/
theorem event_within_year : (⟨2026, 6, 15⟩ : Date) ≤ endOfYear ⟨2026, 6, 15⟩ := by decide

/-- A year-end event is already at the end of the year. -/
theorem december_event : (⟨2026, 12, 31⟩ : Date) ≤ endOfYear ⟨2026, 12, 31⟩ := by decide

/-! ## Art. 3(2): the 80 % threshold -/

/-- Art. 3(2): imports below 80 % of the amount laid down, the share in basis points. -/
def belowEighty (shareBp : Nat) : Bool :=
  decide (shareBp < 8000)

/-- 79.99 % is below. -/
theorem seventy_nine_nine_nine : belowEighty 7999 = true := by decide

/-- Exactly 80 % is not. -/
theorem exactly_eighty : belowEighty 8000 = false := by decide

/-- Art. 3(2): suspension also needs two consecutive years below. -/
def suspensionAllowed (shareBp : Nat) (twoConsecutiveYears : Bool) : Bool :=
  belowEighty shareBp && twoConsecutiveYears

/-- One year is not enough. -/
theorem one_year_not_enough (s : Nat) : suspensionAllowed s false = false := by
  unfold suspensionAllowed
  cases belowEighty s <;> rfl

/-- Two years at exactly 80 % are not enough. -/
theorem two_years_at_eighty : suspensionAllowed 8000 true = false := by decide

/-- Two years below 80 % allow the suspension. -/
theorem two_years_below : suspensionAllowed 7999 true = true := by decide

/-! ## Art. 3(3): the postponed 5 % increase -/

/-- Art. 3(3): the annual increase of the ceiling volume, in percent. -/
def annualIncreasePct : Nat := 5

/-- The increased volume, in the same unit (integer division by 100, documented). -/
def increasedVolume (volume : Nat) : Nat :=
  volume + volume * annualIncreasePct / 100

/-- A volume of 1 000 becomes 1 050. -/
theorem increase_of_1000 : increasedVolume 1000 = 1050 := by decide

/-- A volume of 333 loses the fraction: 333 + 16 = 349. -/
theorem increase_of_333 : increasedVolume 333 = 349 := by decide

/-- A larger volume never gets a smaller increase. -/
theorem increasedVolume_mono {a b : Nat} (h : a ≤ b) : increasedVolume a ≤ increasedVolume b :=
  Nat.add_le_add h (Nat.div_le_div_right (Nat.mul_le_mul_right annualIncreasePct h))

/-! ## Art. 4: entry into force and application -/

/-- OJ L 8 of 14 January 1998. -/
def publication : Date := ⟨1998, 1, 14⟩

/-- Art. 4: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 4 is a one-day offset. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 15 January 1998. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1998, 1, 15⟩ := by decide

/-- Art. 4: the Regulation applies from the Agreement's entry into force, a separate date. -/
def applies (agreementEntry : Date) (d : Date) : Bool :=
  decide (agreementEntry ≤ d)

/-- After its own entry into force but before the Agreement's, the Regulation does not apply. -/
theorem not_applying_after_own_entry : applies ⟨1998, 11, 1⟩ ⟨1998, 2, 1⟩ = false := by decide

/-- From the Agreement's entry into force on, it does. -/
theorem applying_from_agreement : applies ⟨1998, 11, 1⟩ ⟨1998, 11, 1⟩ = true := by decide

/-! ## Art. 1: agricultural products of Art. 15(2) of the Agreement -/

/-- Art. 1: the products concerned: cattle, sheep and goats, beef, sheepmeat, goatmeat and
    sour cherries. -/
def article15Products : List String :=
  ["cattle", "sheep", "goats", "beef", "sheepmeat", "goatmeat", "sour cherries"]

theorem article15Products_count : article15Products.length = 7 := rfl

/-- Art. 1: the implementing provisions follow the Art. 27 procedure of Regulation 805/68
    (beef and veal) or the corresponding provision of the relevant market organisation. -/
def procedureFor (product : String) : String :=
  if ["cattle", "beef"].contains product then "Art. 27 of Regulation 805/68"
  else "corresponding provision of the relevant common market organisation"

theorem beef_procedure : procedureFor "beef" = "Art. 27 of Regulation 805/68" := by decide

theorem cherries_procedure :
    procedureFor "sour cherries" = "corresponding provision of the relevant common market organisation" := by
  decide

end EuLaw.Trade.MacedoniaCooperation
