import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2017/355: procedures for the Kosovo Stabilisation and Association Agreement

Source: Regulation (EU) 2017/355 of the European Parliament and of the Council of 15 February
2017 on certain procedures for applying the Stabilisation and Association Agreement between the
European Union and the European Atomic Energy Community, of the one part, and Kosovo, of the
other part, OJ L 57, 3.3.2017, p. 59, <https://eur-lex.europa.eu/eli/reg/2017/355/oj>, text of
CELEX 32017R0355 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32017R0355>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: subject matter (recorded).
* Art. 2: detailed rules for the fish tariff quotas of Art. 31 of the Agreement by examination.
* Art. 3(1): preferential rates rounded down to the first decimal place; Art. 3(2): full
  exemption at 1 % or less (ad valorem) or EUR 1 or less (specific).
* Art. 4: technical adaptations by examination.
* Art. 5 to Art. 7: the general safeguard, shortage and exceptional critical circumstances
  clauses.
* Art. 8(1): safeguard measures for agricultural and fishery products, with immediate measures
  in urgency; Art. 8(2): the Commission decides within three working days, or within three
  working days of the end of the 30-day period of Art. 43(5)(a) of the Agreement.
* Art. 9: anti-dumping and countervailing measures under Regulations 2016/1036 and 2016/1037.
* Art. 10: competition measures under Art. 75 of the Agreement.
* Art. 11: fraud or failure of administrative cooperation, with possible suspension of
  preferences.
* Art. 12: two assisting committees (Customs Code Committee for Arts. 2, 4 and 11; Committee on
  Safeguards for Arts. 5 to 8), with the examination and urgency procedures.
* Art. 13: notification duties (recorded).
* Art. 14: entry into force on the twentieth day following publication, applying from
  1 April 2016.

Assumptions and readings:
* Percentages are in basis points, EUR amounts in cents (EUR 1 is 100).
* "Three working days" is a working-day count modelled with `addWorkingDays`; the 30-day
  referral period is a Regulation 1182/71 period.
* Not modelled: the detailed rules themselves, the suspension procedure, and the Agreement.
-/

namespace EuLaw.ExternalRelations.KosovoSaaProcedures2017

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal
  EuLaw.Institutions.AccessToDocuments

/-! ## Art. 3: rounding and exemption -/

/-- Art. 3(1): rounding down to the first decimal place, from thousandths of a percent.
-/
def toTenths (thousandths : Nat) : Nat :=
  thousandths / 100

/-- Art. 3(1): rounding down never increases the rate.
-/
theorem rounding_never_increases (x : Nat) : toTenths x ≤ x :=
  Nat.div_le_self x 100

/-- Art. 3(2)(a): ad valorem full exemption at 1 % or less, in basis points.
-/
def fullExemptionAdValorem (bp : Nat) : Bool :=
  decide (bp ≤ 100)

theorem one_percent_exempt : fullExemptionAdValorem 100 = true := by decide

theorem above_one_percent_not_exempt : fullExemptionAdValorem 101 = false := by decide

/-- Art. 3(2)(b): specific full exemption at EUR 1 or less, in cents.
-/
def fullExemptionSpecific (cents : Nat) : Bool :=
  decide (cents ≤ 100)

theorem one_euro_exempt : fullExemptionSpecific 100 = true := by decide

theorem above_one_euro_not_exempt : fullExemptionSpecific 101 = false := by decide

/-! ## Art. 5 to Art. 7: the clauses -/

/-- The three clauses modelled. -/
inductive TradeClause where
  | generalSafeguard
  | shortage
  | exceptionalCritical
  deriving DecidableEq, Repr

/-- Art. 5, Art. 6 and Art. 7: the three clauses.
-/
def tradeClauses : List TradeClause := [.generalSafeguard, .shortage, .exceptionalCritical]

theorem tradeClauses_count : tradeClauses.length = 3 := rfl

theorem tradeClauses_distinct : tradeClauses.eraseDups.length = 3 := by decide

/-! ## Art. 8: the safeguard for agricultural and fishery products -/

/-- Art. 8(2): the Commission decides within three working days.
-/
def safeguardDecisionDeadline (received : Date) : Nat :=
  addWorkingDays [] received.toDays 3

/-- Art. 8(2): the deadline is never before three working days.
-/
theorem decision_not_before_three_working_days (d : Date) :
    d.toDays + 3 ≤ safeguardDecisionDeadline d :=
  le_addWorkingDays [] d.toDays 3

/-- Art. 8(2)(b): the 30-day period of Art. 43(5)(a) of the Agreement, as a Reg 1182/71 period.
-/
def referralPeriodEnd (start : Date) : Nat :=
  periodEnd [] start (.days 30)

/-- Art. 8(2)(b): the period never ends before thirty days.
-/
theorem referral_not_before_thirty_days (d : Date) :
    d.toDays + 30 ≤ referralPeriodEnd d :=
  days_le_periodEnd [] d 30

/-! ## Art. 9: trade defence -/

/-- Art. 9: the Regulations for anti-dumping and countervailing measures.
-/
def tradeDefenceRegulations : List String := ["2016/1036", "2016/1037"]

theorem tradeDefence_count : tradeDefenceRegulations.length = 2 := rfl

theorem tradeDefence_distinct : tradeDefenceRegulations.eraseDups.length = 2 := by decide

/-! ## Art. 12: the committees -/

/-- Art. 12: the assisting committees.
-/
inductive AssistingCommittee where
  | customsCode
  | safeguards
  deriving DecidableEq, Repr

/-- Art. 12(1) and (2): the two committees.
-/
def assistingCommittees : List AssistingCommittee := [.customsCode, .safeguards]

theorem assistingCommittees_count : assistingCommittees.length = 2 := rfl

theorem assistingCommittees_distinct : assistingCommittees.eraseDups.length = 2 := by decide

/-- Art. 12: the procedures.
-/
inductive CommitteeProcedure where
  | examination
  | urgency
  deriving DecidableEq, Repr

/-- Art. 12(3) and (4): the two procedures.
-/
def committeeProcedures : List CommitteeProcedure := [.examination, .urgency]

theorem committeeProcedures_count : committeeProcedures.length = 2 := rfl

theorem committeeProcedures_distinct : committeeProcedures.eraseDups.length = 2 := by decide

/-! ## Art. 14: entry into force and application -/

/-- Publication date, from the OJ header ("3.3.2017"). -/
def publicationDate : Date := ⟨2017, 3, 3⟩

/-- Art. 14: entry into force on the twentieth day following publication.
-/
def entryDate : Date := entryIntoForce publicationDate (some .twentiethDay)

theorem entry_twentieth_day : entryDate.toDays = publicationDate.toDays + 20 :=
  entryIntoForce_offset publicationDate .twentiethDay 20 rfl

/-- Art. 14: application from 1 April 2016.
-/
def applicationDate : Date := ⟨2016, 4, 1⟩

/-- Art. 14: the application date precedes publication, so application is retroactive.
-/
theorem application_retroactive :
    applicationDate.toDays < publicationDate.toDays := by
  decide

/-- Adoption date, from the title ("15 February 2017").
-/
def adoptionDate : Date := ⟨2017, 2, 15⟩

theorem entry_after_adoption : adoptionDate.toDays < entryDate.toDays := by decide

end EuLaw.ExternalRelations.KosovoSaaProcedures2017
