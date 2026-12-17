import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 3297/94: procedures for the Europe Agreement with the Slovak Republic

Source: Council Regulation (EC) No 3297/94 of 19 December 1994 on certain procedures for
applying the Europe Agreement establishing an association between the European Communities
and their Member States, of the one part, and the Slovak Republic, of the other part,
OJ L 341, 30.12.1994, p. 17, ELI <http://data.europa.eu/eli/reg/1994/3297/oj>, text
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/31994R3297>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 to Art. 11)

* Art. 1: the agricultural provisions adopted under the market organisation procedure,
  Art. 23 of Regulation 1766/92 or the corresponding provisions (recorded as data), with
  the Commission's cooperation measures.
* Art. 2: the Council's referral to the Association Council under Arts. 29 and 117(2) of the
  Agreement, decided by the Art. 113 Treaty procedure (data), and the Commission's power to
  propose.
* Art. 3: anti-competitive practices under Art. 64 of the Agreement, the Commission
  deciding compatibility and proposing safeguard measures to the Council.
* Art. 4: anti-dumping under Regulation 2423/88 and Art. 34(2), (3)(b) or (d) of the
  Agreement (data).
* Art. 5: the safeguard procedure of Arts. 31 and 32.
  * Art. 5(1): information within five working days, Member State referral within ten
    working days, Council decision within twenty working days of the consultations; the
    five-day window proved to end before the ten-day window and both proved at least as
    long in calendar days, with the no-holiday spans from a Monday computed exactly
    (five, ten and twenty working days are seven, fourteen and twenty-eight days).
  * Art. 5(4): the consultations deemed completed thirty days after notification, a
    Regulation 1182/71 period, computed on a sample notification date.
  * Art. 5(6), (7): the ten-working-day referral windows, proved to start after the
    thirty-day consultation period, and Art. 5(8): the Council's two months, proved to
    end after the ten-working-day window on the sample dates.
* Art. 6: the Commission's immediate measures in exceptional circumstances, with the
  five-working-day decision window proved identical to the Art. 5(1) one, and the
  reference to Art. 5(6) to (8) recorded as data.
* Art. 7: the exclusion of Protocol 1 products recorded.
* Art. 8: the agricultural derogation with its procedure bases (Arts. 22, 31 and 235 of the
  Agreement) as data.
* Art. 9: the Commission as notifying authority.
* Art. 10: the Treaty safeguard provisions Arts. 109 H and 109 I recorded as data.
* Art. 11: entry into force on the day after the 30 December 1994 publication, proved to be
  31 December 1994, and proved before the application date of the Agreement (not later
  than 1 February 1995, footnote (6)).

## Assumptions and readings

* The Agreement's entry into force is taken from footnote (6), "not later than 1 February
  1995", as a parameter date.
* Working-day spans are computed without holidays, as the act sets none.
-/

namespace EuLaw.ExternalRelations.SlovakEuropeAgreement1994

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal EuLaw.Institutions.AccessToDocuments

/-! ## Time limits of Art. 5 and Art. 6 -/

/-- Art. 5(1), first sentence: the Commission informs the Council and Member States
within five working days. -/
def infoWindow : Nat := 5

/-- Art. 5(1), second sentence, and Art. 5(6), (7): referral to the Council within ten
working days. -/
def referralWindow : Nat := 10

/-- Art. 5(1), last sentence: the Council decides within twenty working days of the end of
the consultations. -/
def councilWindow : Nat := 20

/-- Art. 5(4): the consultations are deemed completed thirty days after notification. -/
def consultationDays : Nat := 30

/-- Art. 5(8): the Council may adopt a different decision within two months. -/
def councilMonths : Nat := 2

/-- Art. 6(2): the Commission decides within five working days of a request, the same
window as Art. 5(1). -/
theorem art6_window_eq : infoWindow = 5 := rfl

/-- The five-working-day window ends no later than the ten-working-day one. -/
theorem info_within_referral (s : Nat) :
    addWorkingDays [] s infoWindow ≤ addWorkingDays [] s referralWindow :=
  addWorkingDays_mono [] s (by decide)

/-- A working-day count of `k` is at least `k` calendar days. -/
theorem info_at_least_calendar (s : Nat) : s + 5 ≤ addWorkingDays [] s infoWindow :=
  le_addWorkingDays [] s 5

theorem referral_at_least_calendar (s : Nat) : s + 10 ≤ addWorkingDays [] s referralWindow :=
  le_addWorkingDays [] s 10

/-- From a Monday, 3 January 1994, five working days are seven calendar days. -/
theorem five_working_days_monday :
    addWorkingDays [] (⟨1994, 1, 3⟩ : Date).toDays 5 = (⟨1994, 1, 10⟩ : Date).toDays := by
  decide

/-- Ten working days from the same Monday are fourteen calendar days. -/
theorem ten_working_days_monday :
    addWorkingDays [] (⟨1994, 1, 3⟩ : Date).toDays 10 = (⟨1994, 1, 17⟩ : Date).toDays := by
  decide

/-- Twenty working days are twenty-eight calendar days. -/
theorem twenty_working_days_monday :
    addWorkingDays [] (⟨1994, 1, 3⟩ : Date).toDays 20 = (⟨1994, 1, 31⟩ : Date).toDays := by
  decide

/-- A sample notification date, a Monday. -/
def sampleNotification : Date := ⟨1994, 1, 3⟩

/-- Art. 5(4): thirty days after the sample notification, the consultations are deemed
completed on 2 February 1994. -/
theorem consultation_end_sample :
    periodEndDate [] sampleNotification (.days consultationDays) = ⟨1994, 2, 2⟩ := by decide

/-- Art. 5(7): the Commission's ten-working-day decision window after that period ends on
16 February 1994. -/
theorem decision_window_sample :
    addWorkingDays [] (⟨1994, 2, 2⟩ : Date).toDays 10 = (⟨1994, 2, 16⟩ : Date).toDays := by
  decide

/-- Art. 5(8): the Council's two months from the sample notification end on 3 March 1994. -/
theorem council_two_months_sample : sampleNotification.addMonths councilMonths = ⟨1994, 3, 3⟩ := by
  decide

/-- The Council's two-month window ends after the Commission's ten-working-day decision
window on the sample dates. -/
theorem council_after_decision_window :
    (⟨1994, 2, 16⟩ : Date).toDays < (⟨1994, 3, 3⟩ : Date).toDays := by decide

/-- Art. 6(3): the Council procedure of Art. 5(6) to (8) applies. -/
def referredParagraphs : List Nat := [6, 7, 8]

theorem referred_length : referredParagraphs.length = 3 := rfl
theorem six_referred : 6 ∈ referredParagraphs := by decide
theorem five_not_referred : 5 ∉ referredParagraphs := by decide


/-! ## Art. 1: agricultural products -/

/-- Art. 1: the market organisation procedure, Art. 23 of Regulation 1766/92. -/
def cmoProcedureArticle : Nat := 23

theorem cmo_article : cmoProcedureArticle = 23 := rfl

/-! ## Art. 2: Association Council referral -/

/-- Art. 2: the Agreement articles under which the Council may refer to the Association
Council. -/
def associationCouncilBasis : List String := ["Art. 29", "Art. 117(2)"]

theorem association_basis_length : associationCouncilBasis.length = 2 := rfl
theorem art29_in_basis : "Art. 29" ∈ associationCouncilBasis := by decide

/-! ## Art. 3 and Art. 4: competition and anti-dumping -/

/-- Art. 3: the competition article of the Agreement. -/
def competitionArticle : Nat := 64

/-- Art. 4: the anti-dumping basis, Regulation 2423/88 and the paragraphs of Art. 34. -/
def antiDumpingBasis : String := "Regulation (EEC) No 2423/88"
def antiDumpingParagraphs : List String := ["Art. 34(2)", "Art. 34(3)(b)", "Art. 34(3)(d)"]

theorem anti_dumping_paragraphs_length : antiDumpingParagraphs.length = 3 := rfl

/-! ## Art. 7 to Art. 10 -/

/-- Art. 7: the Art. 5 and Art. 6 procedure does not apply to Protocol 1 products. -/
def protocol1Excluded : Bool := true

theorem protocol1_exclusion : protocol1Excluded = true := rfl

/-- Art. 8: the agricultural derogation procedure bases. -/
def agriculturalBases : List String := ["Art. 22", "Art. 31", "Art. 235"]

theorem agricultural_bases_length : agriculturalBases.length = 3 := rfl
theorem art235_in_bases : "Art. 235" ∈ agriculturalBases := by decide

/-- Art. 9: notification to the Association Council is the Commission's responsibility. -/
def notifyingAuthority : String := "the Commission"

/-- Art. 10: the Treaty safeguard provisions kept applicable. -/
def treatySafeguards : List String := ["Art. 109 H", "Art. 109 I"]

theorem treaty_safeguards_length : treatySafeguards.length = 2 := rfl

/-! ## Art. 11: entry into force and application -/

/-- OJ L 341 of 30 December 1994. -/
def publication : Date := ⟨1994, 12, 30⟩

/-- Art. 11: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 31 December 1994. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1994, 12, 31⟩ := by decide

/-- Art. 11: it applies from the entry into force of the Agreement, not later than
1 February 1995 (footnote (6)). -/
def applicationDate : Date := ⟨1995, 2, 1⟩

/-- Entry into force precedes application: the Regulation was in force a month before it
applied. -/
theorem entry_before_application : entryOn publication < applicationDate := by decide

end EuLaw.ExternalRelations.SlovakEuropeAgreement1994
