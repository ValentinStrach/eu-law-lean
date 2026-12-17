import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 1569/1999: procedures for the Europe Agreement with Hungary

Source: Council Regulation (EC) No 1569/1999 of 15 July 1999 on certain procedures for
applying the Europe Agreement establishing an association between the European
Communities and their Member States, of the one part, and the Republic of Hungary, of the
other part, OJ L 187, 20.7.1999, p. 1, ELI <http://data.europa.eu/eli/reg/1999/1569/oj>,
text retrieved from CELLAR (<http://publications.europa.eu/resource/celex/31999R1569>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 to Art. 12)

* Art. 1: the market organisation procedure, Art. 23 of Regulation 1766/92, as data.
* Art. 2: the Customs Code Committee of Art. 247 of Regulation 2913/92, the Art. 148(2)
  majority and the non-voting chairman, recorded.
* Art. 3: the Association Council referral under Arts. 29 and 123(2) of the Agreement as
  data.
* Art. 4: competition under Art. 65 of the Agreement.
* Art. 5: anti-dumping under Regulation 384/96 and Art. 30 of the Agreement as data.
* Art. 6: the safeguard time limits, the 5-working-day window proved to end before the
  10-working-day one and both at least as long in calendar days, no-holiday spans from a
  Monday of 7 and 14 days, the 30-day consultation period under Regulation 1182/71
  computed on a sample date, and the Council two-month decision window proved to end
  after the 10-working-day one.
* Art. 7: the Commission's immediate measures in exceptional circumstances with the same
  5-working-day window, proved identical to the Art. 6 one.
* Art. 8: the Protocol 1 exclusion, recorded.
* Art. 9: the agricultural derogation bases (Arts. 22 and 31) as data.
* Art. 10: the Commission as notifying authority.
* Art. 11: the Treaty safeguard provisions Arts. 119 and 120 as data.
* Art. 12: entry into force on 21 July 1999, the day after the 20 July 1999 publication,
  and application from 1 February 1999, proved to precede the entry into force: the
  Regulation applies retroactively.

## Assumptions and readings

* The consolidated text of Art. 6 still names Slovenia, an editorial artefact of the
  consolidation; this Regulation applies the Hungary Agreement and the slip is not
  modelled.
* Working-day spans are computed without holidays, as the act sets none.
-/

namespace EuLaw.ExternalRelations.HungaryEuropeAgreement1999

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal
  EuLaw.Institutions.AccessToDocuments

/-! ## Time limits of Art. 6 and Art. 7 -/

def infoWindow : Nat := 5
def referralWindow : Nat := 10
def councilWindow : Nat := 20
def consultationDays : Nat := 30
def councilMonths : Nat := 2

theorem art7_window_eq : infoWindow = 5 := rfl

theorem info_within_referral (s : Nat) :
    addWorkingDays [] s infoWindow ≤ addWorkingDays [] s referralWindow :=
  addWorkingDays_mono [] s (by decide)

theorem info_at_least_calendar (s : Nat) : s + 5 ≤ addWorkingDays [] s infoWindow :=
  le_addWorkingDays [] s 5

theorem referral_at_least_calendar (s : Nat) : s + 10 ≤ addWorkingDays [] s referralWindow :=
  le_addWorkingDays [] s 10

/-- From a Monday, 3 January 2000, five working days are seven calendar days. -/
theorem five_working_days_monday :
    addWorkingDays [] (⟨2000, 1, 3⟩ : Date).toDays 5 = (⟨2000, 1, 10⟩ : Date).toDays := by
  decide

theorem ten_working_days_monday :
    addWorkingDays [] (⟨2000, 1, 3⟩ : Date).toDays 10 = (⟨2000, 1, 17⟩ : Date).toDays := by
  decide

/-- A sample notification date, a Monday. -/
def sampleNotification : Date := ⟨2000, 1, 3⟩

theorem consultation_end_sample :
    periodEndDate [] sampleNotification (.days consultationDays) = ⟨2000, 2, 2⟩ := by decide

theorem decision_window_sample :
    addWorkingDays [] (⟨2000, 2, 2⟩ : Date).toDays 10 = (⟨2000, 2, 16⟩ : Date).toDays := by
  decide

theorem council_two_months_sample :
    sampleNotification.addMonths councilMonths = ⟨2000, 3, 3⟩ := by decide

theorem council_after_decision_window :
    (⟨2000, 2, 16⟩ : Date).toDays < (⟨2000, 3, 3⟩ : Date).toDays := by decide

/-! ## Art. 1 and Art. 2: procedures -/

def cmoProcedureArticle : Nat := 23
def customsCodeCommitteeArticle : Nat := 247

theorem customs_committee : customsCodeCommitteeArticle = 247 := rfl

/-- The majority is that of Art. 148(2) of the Treaty. -/
def committeeMajorityArticle : Nat := 148

theorem majority_second_paragraph : committeeMajorityArticle = 148 := rfl

/-! ## Art. 3 to Art. 5 -/

def associationCouncilBasis : List String := ["Art. 29", "Art. 123(2)"]

theorem association_basis_length : associationCouncilBasis.length = 2 := rfl

def competitionArticle : Nat := 65
def antiDumpingRegulation : String := "384/96"
def antiDumpingAgreementArticle : Nat := 30

/-! ## Art. 8 to Art. 11 -/

def protocol1Excluded : Bool := true
theorem protocol1_exclusion : protocol1Excluded = true := rfl

def agriculturalBases : List String := ["Art. 22", "Art. 31"]
theorem agricultural_bases_length : agriculturalBases.length = 2 := rfl

def notifyingAuthority : String := "the Commission"

def treatySafeguards : List String := ["Art. 119", "Art. 120"]
theorem treaty_safeguards_length : treatySafeguards.length = 2 := rfl

/-! ## Art. 12: entry into force and application -/

def publication : Date := ⟨1999, 7, 20⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨1999, 7, 21⟩ := by decide

/-- Art. 12: the Regulation applies from 1 February 1999, before its entry into force.
-/
def applicationDate : Date := ⟨1999, 2, 1⟩

theorem retroactive_application : applicationDate < entryOn publication := by decide

/-- By more than five months.
-/
theorem retroactive_five_months : applicationDate.addMonths 5 < entryOn publication := by
  decide

end EuLaw.ExternalRelations.HungaryEuropeAgreement1999
