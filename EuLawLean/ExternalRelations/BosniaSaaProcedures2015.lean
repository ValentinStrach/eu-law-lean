import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2015/940: procedures for the Bosnia and Herzegovina agreements

Source: Regulation (EU) 2015/940 of the European Parliament and of the Council of 9 June 2015 on
certain procedures for applying the Stabilisation and Association Agreement between the
European Communities and their Member States, of the one part, and Bosnia and Herzegovina, of
the other part, and for applying the Interim Agreement on trade and trade-related matters
between the European Community, of the one part, and Bosnia and Herzegovina, of the other part,
OJ L 160, 25.6.2015, p. 69, <https://eur-lex.europa.eu/eli/reg/2015/940/oj>, text of CELEX
32015R0940 retrieved from CELLAR (<http://publications.europa.eu/resource/celex/32015R0940>) on
18 December 2026. The act was never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: subject matter (recorded).
* Art. 2: fish tariff quota rules by examination.
* Art. 3(1): preferential rates rounded down to the first decimal place; Art. 3(2): full
  exemption at 1 % or less (ad valorem) or EUR 1 or less (specific).
* Art. 4: technical adaptations by examination.
* Art. 5 and Art. 6: general safeguard and shortage clauses.
* Art. 7: exceptional and critical circumstances, the provisions being those of Art. 24(5)(b)
  and Art. 25(4) of the Interim Agreement, and thereafter Art. 39(5)(b) and Art. 40(4) of the
  SAA; a decision within five working days of a Member State request.
* Art. 8(1): safeguard measures for agricultural and fisheries products under Art. 24 of the
  Interim Agreement, and thereafter Art. 39 of the SAA, the Commission deciding within three
  working days, or within three days of the end of the 30-day period.
* Art. 9: two assisting committees and the examination and urgency procedures.
* Art. 10: anti-dumping and countervailing measures (recorded).
* Art. 11 and Art. 12: competition and fraud provisions (recorded).
* Art. 13: notification (recorded).
* Art. 14: Regulation (EC) No 594/2008 repealed.
* Art. 15: entry into force on the twentieth day following publication.

Assumptions and readings:
* The two agreements succeed each other: the Interim Agreement applies first, the SAA
  thereafter. The corresponding articles are modelled as explicit equations, one per phase.
* Percentages are in basis points, EUR amounts in cents (EUR 1 is 100).
* The deadlines are working-day counts modelled with `addWorkingDays`; the 30-day period is a
  Regulation 1182/71 period.
-/

namespace EuLaw.ExternalRelations.BosniaSaaProcedures2015

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal
  EuLaw.Institutions.AccessToDocuments

/-! ## The two agreements -/

/-- The two successive agreements.
-/
inductive Phase where
  | interimAgreement
  | saa
  deriving DecidableEq, Repr

/-- Art. 5 and Art. 8: the safeguard article of each agreement.
-/
def safeguardArticle : Phase → Nat
  | .interimAgreement => 24
  | .saa => 39

/-- Art. 6: the shortage article of each agreement.
-/
def shortageArticle : Phase → Nat
  | .interimAgreement => 25
  | .saa => 40

theorem safeguard_articles_differ : safeguardArticle .interimAgreement ≠ safeguardArticle .saa := by
  decide

theorem shortage_articles_differ : shortageArticle .interimAgreement ≠ shortageArticle .saa := by
  decide

/-- Art. 5: the SAA safeguard article comes after the Interim Agreement's.
-/
theorem saa_safeguard_later : safeguardArticle .interimAgreement < safeguardArticle .saa := by
  decide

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

/-! ## Art. 7 and Art. 8: the two decision deadlines -/

/-- Art. 7: the decision deadline on a Member State request, five working days.
-/
def emergencyDecisionDeadline (request : Date) : Nat :=
  addWorkingDays [] request.toDays 5

/-- Art. 8(1): the agricultural and fisheries safeguard deadline, three working days.
-/
def agriDecisionDeadline (request : Date) : Nat :=
  addWorkingDays [] request.toDays 3

/-- Art. 7 and Art. 8: on the same request, the agricultural safeguard deadline is not later
than the emergency one.
-/
theorem agri_not_later (request : Date) :
    agriDecisionDeadline request ≤ emergencyDecisionDeadline request :=
  addWorkingDays_mono [] request.toDays (by decide)

/-- Art. 8(1): the 30-day period, as a Reg 1182/71 period.
-/
def referralPeriodEnd (start : Date) : Nat :=
  periodEnd [] start (.days 30)

/-- Art. 8(1): the period never ends before thirty days.
-/
theorem referral_not_before_thirty_days (d : Date) :
    d.toDays + 30 ≤ referralPeriodEnd d :=
  days_le_periodEnd [] d 30

/-! ## Art. 9: committees and procedures -/

/-- Art. 9: the assisting committees.
-/
inductive AssistingCommittee where
  | customsCode
  | safeguards
  deriving DecidableEq, Repr

/-- Art. 9(1) and (2): the two committees.
-/
def assistingCommittees : List AssistingCommittee := [.customsCode, .safeguards]

theorem assistingCommittees_count : assistingCommittees.length = 2 := rfl

theorem assistingCommittees_distinct : assistingCommittees.eraseDups.length = 2 := by decide

/-- Art. 9: the procedures.
-/
inductive CommitteeProcedure where
  | examination
  | urgency
  deriving DecidableEq, Repr

/-- Art. 9(3) and (4): the two procedures.
-/
def committeeProcedures : List CommitteeProcedure := [.examination, .urgency]

theorem committeeProcedures_count : committeeProcedures.length = 2 := rfl

theorem committeeProcedures_distinct : committeeProcedures.eraseDups.length = 2 := by decide

/-! ## Art. 14: repeal -/

/-- Art. 14: the repealed Regulation.
-/
def repealedRegulation : String := "594/2008"

/-! ## Art. 15: entry into force -/

/-- Publication date, from the OJ header ("25.6.2015"). -/
def publicationDate : Date := ⟨2015, 6, 25⟩

/-- Art. 15: entry into force on the twentieth day following publication.
-/
def entryDate : Date := entryIntoForce publicationDate (some .twentiethDay)

theorem entry_twentieth_day : entryDate.toDays = publicationDate.toDays + 20 :=
  entryIntoForce_offset publicationDate .twentiethDay 20 rfl

/-- Adoption date, from the title ("9 June 2015").
-/
def adoptionDate : Date := ⟨2015, 6, 9⟩

theorem entry_after_adoption : adoptionDate.toDays < entryDate.toDays := by decide

end EuLaw.ExternalRelations.BosniaSaaProcedures2015
