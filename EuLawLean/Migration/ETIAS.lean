import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.GDPR.Breach
import EuLawLean.Migration.VisaList

/-!
# Regulation (EU) 2018/1240: the European Travel Information and Authorisation System (ETIAS)

Regulation (EU) 2018/1240 of the European Parliament and of the Council of 12 September 2018
establishing a European Travel Information and Authorisation System (ETIAS) and amending
Regulations (EU) No 1077/2011, (EU) No 515/2014, (EU) 2016/399, (EU) 2016/1624 and
(EU) 2017/2226, OJ L 236, 19.9.2018, p. 1, ELI <http://data.europa.eu/eli/reg/2018/1240/oj>,
CELEX 32018R1240.

## Version used

Consolidated version 02018R1240-20260612 (CELLAR), which includes Regulation (EU) 2019/817 (M1),
Regulation (EU) 2021/1152 (M2), Regulation (EU) 2024/1356 (M3), Regulation (EU) 2024/1358 (M4),
Commission Delegated Regulation (EU) 2025/1411 (M5, OJ L, 29.10.2025, "as regards the amount of
the ETIAS travel authorisation fee", which is the marker in front of Art. 18(1)) and the
corrigendum of OJ L 193, 17.6.2020, p. 16 (C1). CELLAR also lists Regulation (EU) 2021/1134
among the amending acts; it leaves no marker in the consolidated text. No amending act is
recorded after the version used. The fee amount before M5 was not read in this run; the module
models the EUR 20 of the text in force.

Start of operations (Arts. 88 and 96): a CELLAR title search on 11 December 2026 found no
Commission decision under Art. 88(1) (the decisions found set the start of the EES, the
European search portal, the common identity repository and the central repository for
reporting and statistics, not ETIAS). The start date is therefore a parameter
(`Transition.start : Option Date`, the same shape as `VisaList.Context.etiasStart`), and no
start date is asserted.

The references of Art. 2 to Council Regulation (EC) No 539/2001 are read through the correlation
table of Regulation (EU) 2018/1806 (Annex IV, read on CELLAR in this run): Art. 1(2), first
subparagraph, and Annex II of 539/2001 are Art. 4(1) and Annex II of 2018/1806; Art. 4(1), (2)
and (3) of 539/2001 are Art. 6(1), (2) and (3) of 2018/1806. The visa position of a person is
taken from `EuLaw.Migration.VisaList` (its `Decision`), so Art. 2(1)(a) is ground `art4_1`,
Art. 2(1)(b) the grounds `art6_2a` to `art6_2d`, Art. 2(2)(i) the categories of Art. 6(1)(a) to
(f) and Art. 2(2)(k) ground `art6_3`.

Neither judgment that CELLAR links to the act (C-634/24, C-244/24) rules on this Regulation; no
case is cited. Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 2(1): in scope: (a) Annex II nationals exempt for intended stays of no more than 90 days
  in any 180-day period; (b) persons exempt under old Art. 4(2) of 539/2001; (c) visa-exempt
  family members of a Union citizen covered by Directive 2004/38/EC or of a third-country
  national with an equivalent free movement right, without a residence card or a residence
  permit under Regulation 1030/2002. Art. 2(2)(a) to (l): the twelve exclusions (refugees and
  stateless persons resident in a Member State with its travel document, residence card
  holders, residence permit holders under Art. 2(16) of the Schengen Borders Code, uniform and
  long-stay visa holders, Andorra, Monaco, San Marino and Vatican or Holy See passports, local
  border traffic, Art. 6(1) categories, diplomatic agreements, Art. 6(3), mobility under
  Directives 2014/66/EU and 2016/801).
* Art. 15(2): a new application may be submitted from 120 days before expiry.
* Art. 18: fee of EUR 20 per application (Art. 18(1), as amended by M5), waived for applicants
  under 18 or above 70 years of age at the time of the application (Art. 18(2)), charged in euro
  (Art. 18(3)). Art. 24(2)(b): waived for Art. 2(1)(c) family members.
* Art. 22(6): the ETIAS Central Unit completes its verification within 12 hours.
* Art. 24(4) and (5): family members are not refused on illegal immigration risk; a SIS refusal
  alert based on that risk is not taken into consideration.
* Art. 25(1): the Member State responsible: one Member State; otherwise the most recent data on
  an Art. 20(2)(d) alert, then (c), then (a); otherwise the most recent data; the Member State of
  first intended stay if no Member State supplied the data.
* Art. 26(3)(a): mandatory refusal on a hit under Art. 20(2)(a) or (c).
* Art. 27(2): additional information within 10 days of receipt of the request. Art. 27(6):
  invitation to an interview within 72 hours of the reply; the interview within 10 days of the
  invitation. Art. 27(7) and Art. 37(1)(f), (g): failure to reply or to attend leads to refusal.
* Arts. 28(5) and 29(6): consulted Member States and Europol reply within 60 hours; silence is a
  positive opinion. Art. 28(7): a negative opinion of a consulted Member State leads to refusal
  (without prejudice to Art. 44). Art. 29(8): a negative Europol opinion does not bind.
* Art. 30: notification within 96 hours of the admissible application.
* Art. 32(1): decision within 96 hours of the admissible application. Art. 32(2): within
  96 hours of the additional information; within 48 hours of the interview.
* Art. 36(5): validity three years or until the end of validity of the travel document
  registered, whichever comes first. Art. 38(1)(c): a new travel document needs a new
  application.
* Art. 37(1)(a) to (g) and 37(2): refusal grounds. Arts. 37(3), 40(3), 41(7): right to appeal;
  Art. 41(8): no appeal against a revocation at the applicant's request.
* Art. 44(4): a travel authorisation with limited territorial validity is valid for at most
  90 days from the first entry.
* Art. 47(2)(c) and (3): the border authority is told whether the authorisation expires within
  the next 90 days.
* Art. 54(1): retention for the validity period, or five years from the last refusal,
  annulment or revocation, but deletion within seven days of the deletion of the data behind
  the decision. Art. 54(2): with consent, at most three more years after the validity ends.
* Art. 83: six months of optional use from the start of operations (extendable by delegated act
  by at most six months, renewable once), then a six-month grace period (extendable by at most
  six months) in which a traveller crossing for the first time since the end of the first
  period may enter without an authorisation; carriers get "OK" during the first period.
* Art. 88(1) and (5): the start of operations is the date set by the Commission decision.
* Art. 96: entry into force on the twentieth day after publication (9 October 2018); the
  articles listed apply from 9 October 2018, Art. 11b from 3 August 2021, the rest from the
  Art. 88 date.

## Assumptions

* Art. 18(2), "above 70 years of age": read as an age in completed years greater than 70, so an
  applicant aged 70 pays and one aged 71 does not. The other reading (exempt from the day after
  the 70th birthday) is not modelled. Ages are computed in completed years at the date of the
  application; a person born on 29 February gains a year on 1 March in common years.
* Art. 2(2)(i): read literally, a person in one of the categories of Art. 6(1)(a) to (f) of
  Regulation 2018/1806 is excluded whether or not a Member State has used the option. Art. 2(2)(g):
  Holy See nationality (`VisaList.Country.holySee`) is read as holding a passport issued by the
  Vatican City State or the Holy See.
* Art. 2(1)(c) takes priority over Art. 2(1)(a): an Annex II national who is a family member
  without a residence card is treated under the specific rules of Art. 24.
* Art. 36(5): "three years" is a period in years under Art. 3(2)(c) of Regulation 1182/71,
  starting on the day of issue, so the last day of validity is the same date three years later;
  the end of validity of the travel document is its last valid day.
* Art. 44(4): the 90 days run from the day of first entry, which is not counted (Art. 3(1) of
  Regulation 1182/71), without the extension of Art. 3(4).
* Hour periods use `EuLaw.GDPR.Breach.hourPeriodEnd` (time in minutes, the starting hour not
  counted, Art. 3(1) of Regulation 1182/71). Day periods (Art. 27(2) and (6)) use
  `Reg1182_71.periodEnd` with a list of public holidays, so they end at the end of a working day.
  The request for additional information is received when it is notified.
* Art. 32(2): when an interview takes place, the 48 hours after the interview replace the
  96 hours after the additional information.
* Art. 54(1)(b): the file is kept until the earlier of five years from the last decision and
  seven days after the deletion of the data that gave rise to it; Art. 54(2) is modelled at its
  maximum (three years).
* Art. 83(1): "a maximum of a further six months, renewable once" is read as at most 12 months
  of extensions in total; extensions are inputs in months, capped.
* Qualitative assessments (security, illegal immigration and high epidemic risk, serious doubts)
  are Boolean inputs.

Not modelled: the information systems, data, interoperability, screening rules and watchlist
(Arts. 4 to 14, 16, 17, 19 to 21, 23, 25a, 33 to 35a), law enforcement access (Arts. 50 to 53),
data protection, logs, responsibilities, costs and amending provisions (Arts. 55 to 82, 84 to
87, 89 to 95).
-/

namespace EuLaw.Migration.ETIAS

open EuLaw.Time
open EuLaw.GDPR.Breach (hourPeriodEnd)
open EuLaw.Migration.VisaList (Country Art61Category Outcome Ground Decision)

/-! ## Scope (Art. 2) -/

/-- Art. 2: a third-country national who intends a short stay. `visa` is the position under
    Regulation (EU) 2018/1806, as computed by `EuLaw.Migration.VisaList.decision`. -/
structure Person where
  /-- Art. 2(1)(a), (b): the position under Regulation 2018/1806 (formerly 539/2001). -/
  visa : Decision
  /-- Art. 2(2)(g): nationality shown by the travel document. -/
  nationality : Option Country
  /-- Art. 2(1)(c)(i), 2(2)(b): family member of a Union citizen covered by Directive 2004/38. -/
  familyOfUnionCitizen : Bool := false
  /-- Art. 2(1)(c)(i), 2(2)(c): family member of a third-country national with an equivalent
      free movement right under an agreement. -/
  familyOfFreeMovementTCN : Bool := false
  /-- Art. 2(1)(c)(ii), 2(2)(b), (c): residence card under Directive 2004/38. -/
  residenceCard : Bool := false
  /-- Art. 2(1)(c)(ii), 2(2)(c): residence permit under Regulation 1030/2002. -/
  residencePermit1030 : Bool := false
  /-- Art. 2(2)(a): refugee, stateless person or person without nationality residing in a
      Member State and holding a travel document issued by it. -/
  refugeeResidentInMemberState : Bool := false
  /-- Art. 2(2)(d): residence permit within point 16 of Art. 2 of Regulation 2016/399. -/
  schengenResidencePermit : Bool := false
  /-- Art. 2(2)(e): uniform visa. -/
  uniformVisa : Bool := false
  /-- Art. 2(2)(f): national long-stay visa. -/
  longStayVisa : Bool := false
  /-- Art. 2(2)(g): passport issued by the Vatican City State or the Holy See. -/
  vaticanPassport : Bool := false
  /-- Art. 2(2)(h): local border traffic permit holder exercising that right. -/
  localBorderTraffic : Bool := false
  /-- Art. 2(2)(i): the categories of Art. 6(1)(a) to (f) of Regulation 2018/1806. -/
  categories : List Art61Category := []
  /-- Art. 2(2)(j): diplomatic or service passport, exempt under a Union agreement. -/
  diplomaticAgreement : Bool := false
  /-- Art. 2(2)(l): mobility under Directive 2014/66/EU or (EU) 2016/801. -/
  mobility : Bool := false

/-- Art. 2(1): the three categories in scope. -/
inductive Basis where
  /-- Art. 2(1)(a): Annex II national exempt for short stays. -/
  | art2_1a
  /-- Art. 2(1)(b): exempt under old Art. 4(2) of 539/2001 (Art. 6(2) of 2018/1806). -/
  | art2_1b
  /-- Art. 2(1)(c): visa-exempt family member without a residence card or permit. -/
  | art2_1c
  deriving DecidableEq, Repr

/-- Art. 2(1)(c)(i): family member of a Union citizen or of an equivalent beneficiary. -/
def Person.familyMember (p : Person) : Bool :=
  p.familyOfUnionCitizen || p.familyOfFreeMovementTCN

/-- Art. 2(1)(c)(ii): holds a residence card or a residence permit under Regulation 1030/2002. -/
def Person.cardOrPermit (p : Person) : Bool :=
  p.residenceCard || p.residencePermit1030

/-- Art. 2(1): the category in scope, if any (Art. 2(1)(c) first, see Assumptions). -/
def basis (p : Person) : Option Basis :=
  if p.visa.outcome = .exempt then
    if p.familyMember && !p.cardOrPermit then some .art2_1c
    else match p.visa.ground with
      | .art4_1 => some .art2_1a
      | .art6_2a | .art6_2b | .art6_2c | .art6_2d => some .art2_1b
      | _ => none
  else none

/-- Art. 2(2)(g): Andorra, Monaco, San Marino and the Holy See. -/
def microstate : Option Country → Bool
  | some .andorra | some .monaco | some .sanMarino | some .holySee => true
  | _ => false

/-- Art. 2(2)(i): the visa position was decided by a category of Art. 6(1) of 2018/1806. -/
def isArt6_1 : Ground → Bool
  | .art6_1 _ => true
  | _ => false

/-- Art. 2(2): the exclusions, as letters. -/
inductive Exclusion where
  | a | b | c | d | e | f | g | h | i | j | k | l
  deriving DecidableEq, Repr

/-- Art. 2(2)(a) to (l): whether each exclusion applies. -/
def excludedBy (p : Person) : Exclusion → Bool
  | .a => p.refugeeResidentInMemberState || p.visa.ground == .art4_2c
  | .b => p.familyOfUnionCitizen && p.residenceCard
  | .c => p.familyOfFreeMovementTCN && p.cardOrPermit
  | .d => p.schengenResidencePermit
  | .e => p.uniformVisa
  | .f => p.longStayVisa
  | .g => microstate p.nationality || p.vaticanPassport
  | .h => p.localBorderTraffic || p.visa.ground == .art4_2a
  | .i => !p.categories.isEmpty || isArt6_1 p.visa.ground
  | .j => p.diplomaticAgreement
  | .k => p.visa.ground == .art6_3
  | .l => p.mobility

/-- Art. 2(2): all the letters. -/
def allExclusions : List Exclusion := [.a, .b, .c, .d, .e, .f, .g, .h, .i, .j, .k, .l]

/-- Art. 2(2): the exclusions that apply. -/
def exclusions (p : Person) : List Exclusion := allExclusions.filter (excludedBy p)

/-- Art. 2(2): whether any exclusion applies. -/
def excluded (p : Person) : Bool := allExclusions.any (excludedBy p)

/-- Arts. 1(1) and 2: the person needs a travel authorisation (once it is required, Art. 83). -/
def requiresAuthorisation (p : Person) : Bool := (basis p).isSome && !excluded p

/-- Art. 2(2)(b): a family member of a Union citizen holding a residence card never needs one. -/
theorem residenceCard_free (p : Person) (h1 : p.familyOfUnionCitizen = true)
    (h2 : p.residenceCard = true) : requiresAuthorisation p = false := by
  simp [requiresAuthorisation, excluded, allExclusions, excludedBy, h1, h2]

/-- Art. 2(2)(g): nationals of Andorra, Monaco and San Marino never need one. -/
theorem microstate_free (p : Person) (h : microstate p.nationality = true) :
    requiresAuthorisation p = false := by
  simp [requiresAuthorisation, excluded, allExclusions, excludedBy, h]

/-- Art. 2(1): a person who needs a visa is outside the scope (Annex I nationals, Art. 6(3),
    suspensions). -/
theorem visaRequired_free (p : Person) (h : p.visa.outcome = .required) :
    requiresAuthorisation p = false := by
  simp [requiresAuthorisation, basis, h]

/-- Art. 2(2)(e), (f): holders of a uniform or long-stay visa never need one. -/
theorem visaHolder_free (p : Person) (h : p.uniformVisa = true ∨ p.longStayVisa = true) :
    requiresAuthorisation p = false := by
  rcases h with h | h <;> simp [requiresAuthorisation, excluded, allExclusions, excludedBy, h]

/-- Non-vacuity of Art. 2(1)(a): a Canadian exempt under Art. 4(1) of 2018/1806. -/
theorem canadian_requires :
    requiresAuthorisation { visa := ⟨.exempt, .art4_1⟩, nationality := some .canada } = true := by
  decide

/-! ## Fee (Art. 18, Art. 24(2)(b)) -/

/-- Art. 18(1), as amended by Delegated Regulation (EU) 2025/1411: EUR 20, in cents. -/
def feeAmountCents : Nat := 2000

/-- Art. 18(2): age in completed years at the date of the application. -/
def ageAt (birth application : Date) : Nat :=
  if application.month * 100 + application.day < birth.month * 100 + birth.day then
    application.year - birth.year - 1
  else application.year - birth.year

/-- Art. 18(1), (2) and Art. 24(2)(b): the fee in cents, for an applicant of `age` completed
    years who is (or not) an Art. 2(1)(c) family member. -/
def feeCents (age : Nat) (familyMember : Bool) : Nat :=
  if familyMember || age < 18 || 70 < age then 0 else feeAmountCents

/-- Art. 18 and Art. 24(2)(b): the fee for a person applying on `application`. -/
def applicationFee (p : Person) (birth application : Date) : Nat :=
  feeCents (ageAt birth application) (basis p == some .art2_1c)

/-- Art. 18(1): the fee never exceeds EUR 20. -/
theorem fee_le (age : Nat) (fm : Bool) : feeCents age fm ≤ 2000 := by
  unfold feeCents feeAmountCents; split <;> omega

/-- Art. 18(2): no fee under 18. -/
theorem fee_minor (fm : Bool) {age : Nat} (h : age < 18) : feeCents age fm = 0 := by
  simp [feeCents, h]

/-- Art. 18(2): no fee above 70. -/
theorem fee_over70 (fm : Bool) {age : Nat} (h : 70 < age) : feeCents age fm = 0 := by
  simp [feeCents, h]

/-- Art. 24(2)(b): no fee for Art. 2(1)(c) family members, whatever their age. -/
theorem fee_family (age : Nat) : feeCents age true = 0 := by
  simp [feeCents]

/-- Art. 18(1): an applicant aged 18 to 70 who is not a family member pays EUR 20. -/
theorem fee_charged {age : Nat} (h1 : 18 ≤ age) (h2 : age ≤ 70) : feeCents age false = 2000 := by
  have a : ¬ age < 18 := by omega
  have b : ¬ 70 < age := by omega
  simp [feeCents, feeAmountCents, a, b]

/-- Arts. 18(2) and 24(2)(b): exactly the three waivers. -/
theorem fee_zero_iff (age : Nat) (fm : Bool) :
    feeCents age fm = 0 ↔ (fm = true ∨ age < 18 ∨ 70 < age) := by
  cases fm <;> by_cases h1 : age < 18 <;> by_cases h2 : 70 < age <;>
    simp [feeCents, feeAmountCents, h1, h2]

/-- Art. 24(2)(b): a person in scope under Art. 2(1)(c) pays nothing. -/
theorem applicationFee_family (p : Person) (b a : Date) (h : basis p = some .art2_1c) :
    applicationFee p b a = 0 := by
  simp [applicationFee, h, feeCents]

/-- Art. 18(2): the fee is not monotone in age (counterexample in both directions). -/
theorem fee_not_monotone :
    feeCents 17 false < feeCents 18 false ∧ feeCents 71 false < feeCents 70 false := by
  decide

/-! ## Validity (Art. 36(5), Arts. 15(2), 38(1)(c), 44(4), 47(2)(c)) -/

/-- Art. 36(5): an issued travel authorisation. -/
structure Authorisation where
  /-- Art. 36(5): the day of issue. -/
  issued : Date
  /-- Art. 36(5) and Art. 17(2)(e): last day of validity of the registered travel document. -/
  documentExpiry : Date
  /-- Art. 38(1)(c): number of the travel document registered in the application. -/
  documentNumber : Nat
  /-- Arts. 40 and 41: day from which it was annulled or revoked, if it was. -/
  endedOn : Option Date := none

/-- Art. 36(5): three years after issue (Art. 3(2)(c) of Regulation 1182/71). -/
def threeYears (a : Authorisation) : Date := a.issued.addMonths 36

/-- Art. 36(5): the last day of validity, whichever of the two comes first. -/
def expiry (a : Authorisation) : Date :=
  if (threeYears a).toDays ≤ a.documentExpiry.toDays then threeYears a else a.documentExpiry

/-- Arts. 36(5), 38(1)(c), 40 and 41: valid on `d` for a traveller presenting document `doc`. -/
def validOn (a : Authorisation) (doc : Nat) (d : Date) : Bool :=
  doc == a.documentNumber && decide (a.issued.toDays ≤ d.toDays) &&
    decide (d.toDays ≤ (expiry a).toDays) &&
    (match a.endedOn with
     | none => true
     | some e => decide (d.toDays < e.toDays))

/-- Art. 36(5): validity never exceeds three years. -/
theorem expiry_le_threeYears (a : Authorisation) : (expiry a).toDays ≤ (threeYears a).toDays := by
  unfold expiry; split <;> omega

/-- Art. 36(5): validity never exceeds that of the travel document. -/
theorem expiry_le_document (a : Authorisation) :
    (expiry a).toDays ≤ a.documentExpiry.toDays := by
  unfold expiry; split <;> omega

/-- Art. 36(5): "whichever comes first" is exactly the minimum. -/
theorem expiry_eq_min (a : Authorisation) :
    (expiry a).toDays = min (threeYears a).toDays a.documentExpiry.toDays := by
  unfold expiry; split <;> omega

/-- Art. 36(5): the validity bound. On any day of validity, the authorisation has been issued,
    is within three years and the travel document is still valid. -/
theorem validOn_bound (a : Authorisation) (doc : Nat) (d : Date) (h : validOn a doc d = true) :
    a.issued.toDays ≤ d.toDays ∧ d.toDays ≤ (threeYears a).toDays ∧
      d.toDays ≤ a.documentExpiry.toDays := by
  unfold validOn at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  have := expiry_le_threeYears a
  have := expiry_le_document a
  omega

/-- Art. 38(1)(c): a different travel document is not covered (a new application is needed). -/
theorem validOn_newDocument (a : Authorisation) {doc : Nat} (h : doc ≠ a.documentNumber)
    (d : Date) : validOn a doc d = false := by
  simp [validOn, h]

/-- Arts. 40 and 41: not valid from the day of annulment or revocation. -/
theorem validOn_ended (a : Authorisation) (doc : Nat) {e d : Date} (he : a.endedOn = some e)
    (h : e.toDays ≤ d.toDays) : validOn a doc d = false := by
  have : ¬ d.toDays < e.toDays := by omega
  simp [validOn, he, this]

/-- Art. 15(2): a new application may be submitted from 120 days before expiry. -/
def mayApplyForNew (a : Authorisation) (d : Date) : Bool :=
  decide ((expiry a).toDays ≤ d.toDays + 120)

/-- Art. 15(2): the first day on which a new application may be submitted. -/
def renewalOpens (a : Authorisation) : Date := Date.ofDays ((expiry a).toDays - 120)

/-- Art. 47(2)(c) and (3): the authorisation expires within the next 90 days. -/
def expiresWithin90 (a : Authorisation) (d : Date) : Bool :=
  decide (d.toDays ≤ (expiry a).toDays) && decide ((expiry a).toDays ≤ d.toDays + 90)

/-- Arts. 15(2) and 47(2)(c): whenever the border warning is due, renewal is already open. -/
theorem warning_implies_renewal (a : Authorisation) (d : Date)
    (h : expiresWithin90 a d = true) : mayApplyForNew a d = true := by
  simp only [expiresWithin90, mayApplyForNew, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 44(4): the last day of a travel authorisation with limited territorial validity, at most
    90 days from the first entry (day of entry not counted). -/
def ltvLastDay (firstEntry : Date) : Date :=
  Date.ofDays (Reg1182_71.Period.lastDay firstEntry (.days 90))

/-- Art. 44(4): the limited validity ends exactly 90 days after the first entry. -/
theorem ltvLastDay_toDays (firstEntry : Date) :
    (ltvLastDay firstEntry).toDays = firstEntry.toDays + 90 := by
  simp [ltvLastDay, Reg1182_71.Period.lastDay, (Date.ofDays_spec _).2]

/-! ## Processing deadlines (Arts. 22, 27, 28, 29, 30, 32) -/

/-- Helper for Arts. 27 and 32: minute number of `d` at `hour`:`minute`. -/
def minuteOf (d : Date) (hour minute : Nat) : Nat := d.toDays * 1440 + hour * 60 + minute

/-- Art. 27(2) and (6): the first minute after a period of `n` days running from the minute `t`
    (Art. 3(1), (2)(b) and (4) of Regulation 1182/71, holidays `hol`). -/
def dayPeriodEnd (hol : List Date) (t n : Nat) : Nat :=
  (Reg1182_71.periodEnd hol (Date.ofDays (t / 1440)) (.days n) + 1) * 1440

/-- Art. 22(6): first minute after the 12 hours of the ETIAS Central Unit. -/
def centralUnitDeadline (received : Nat) : Nat := hourPeriodEnd 12 received

/-- Art. 30: first minute after the 96 hours for notifying the applicant. -/
def notificationDeadline (submitted : Nat) : Nat := hourPeriodEnd 96 submitted

/-- Art. 32: the three tracks. Times are minutes (see `minuteOf`). -/
inductive Track where
  /-- Art. 32(1): no request for additional information. -/
  | direct
  /-- Art. 27(2) and 32(2): request notified at `requested`, reply at `replied`. -/
  | additionalInfo (requested replied : Nat)
  /-- Art. 27(4), (6) and 32(2): then invitation at `invited`, interview at `held`. -/
  | interview (requested replied invited held : Nat)
  deriving DecidableEq, Repr

/-- Art. 32(1) and (2): first minute after the period for the decision. Art. 32(2) "extends"
    the period of Art. 32(1), so it never ends before it (see Assumptions). -/
def decisionDeadline (submitted : Nat) : Track → Nat
  | .direct => hourPeriodEnd 96 submitted
  | .additionalInfo _ replied => max (hourPeriodEnd 96 submitted) (hourPeriodEnd 96 replied)
  | .interview _ _ _ held => max (hourPeriodEnd 96 submitted) (hourPeriodEnd 48 held)

/-- Arts. 27(2), 27(6) and 30: every intermediate step is on time. -/
def stepsOk (hol : List Date) (submitted : Nat) : Track → Bool
  | .direct => true
  | .additionalInfo r s =>
      decide (submitted ≤ r) && decide (r < hourPeriodEnd 96 submitted) && decide (r ≤ s) &&
        decide (s < dayPeriodEnd hol r 10)
  | .interview r s i v =>
      decide (submitted ≤ r) && decide (r < hourPeriodEnd 96 submitted) && decide (r ≤ s) &&
        decide (s < dayPeriodEnd hol r 10) && decide (s ≤ i) &&
        decide (i < hourPeriodEnd 72 s) && decide (i ≤ v) && decide (v < dayPeriodEnd hol i 10)

/-- Arts. 27, 30 and 32: the whole procedure, decided at minute `decided`, is on time. -/
def onTime (hol : List Date) (submitted : Nat) (tr : Track) (decided : Nat) : Bool :=
  stepsOk hol submitted tr && decide (decided < decisionDeadline submitted tr)

/-- Art. 30: the latest minute for the request for additional information. -/
def latestRequest (submitted : Nat) : Nat := hourPeriodEnd 96 submitted - 1

/-- Art. 27(2): the latest minute for the applicant's reply. -/
def latestReply (hol : List Date) (submitted : Nat) : Nat :=
  dayPeriodEnd hol (latestRequest submitted) 10 - 1

/-- Art. 27(6): the latest minute for the invitation to an interview. -/
def latestInvitation (hol : List Date) (submitted : Nat) : Nat :=
  hourPeriodEnd 72 (latestReply hol submitted) - 1

/-- Art. 27(6): the latest minute for the interview. -/
def latestInterview (hol : List Date) (submitted : Nat) : Nat :=
  dayPeriodEnd hol (latestInvitation hol submitted) 10 - 1

/-- Art. 32(2): the maximum period: first minute after the latest possible decision. -/
def maxDecision (hol : List Date) (submitted : Nat) : Nat :=
  hourPeriodEnd 48 (latestInterview hol submitted)

/-- Helper for Art. 32: hour periods are monotone. -/
theorem hourPeriodEnd_mono (n : Nat) {a b : Nat} (h : a ≤ b) :
    hourPeriodEnd n a ≤ hourPeriodEnd n b := by
  unfold hourPeriodEnd; omega

/-- Helper for Art. 32: an hour period ends after its start. -/
theorem lt_hourPeriodEnd (n t : Nat) : t < hourPeriodEnd n t := by
  unfold hourPeriodEnd; omega

/-- Helper for Art. 27: a day period ends after its start. -/
theorem lt_dayPeriodEnd (hol : List Date) (t n : Nat) : t < dayPeriodEnd hol t n := by
  unfold dayPeriodEnd
  have h1 := Reg1182_71.days_le_periodEnd hol (Date.ofDays (t / 1440)) n
  have h2 := (Date.ofDays_spec (t / 1440)).2
  omega

/-- Helper for Art. 27: day periods are monotone in their start. -/
theorem dayPeriodEnd_mono (hol : List Date) (n : Nat) {a b : Nat} (h : a ≤ b) :
    dayPeriodEnd hol a n ≤ dayPeriodEnd hol b n := by
  unfold dayPeriodEnd
  have hd : Date.ofDays (a / 1440) ≤ Date.ofDays (b / 1440) := by
    show (Date.ofDays (a / 1440)).toDays ≤ (Date.ofDays (b / 1440)).toDays
    rw [(Date.ofDays_spec _).2, (Date.ofDays_spec _).2]
    exact Nat.div_le_div_right h
  have := Reg1182_71.periodEnd_days_mono hd hol n
  omega

/-- Helper for Art. 32(2): the 96 hours after the reply end before the latest interview
    decision could. -/
theorem reply96_le (x : Nat) : hourPeriodEnd 96 x ≤ hourPeriodEnd 48 (hourPeriodEnd 72 x - 1) := by
  unfold hourPeriodEnd; omega

/-- Arts. 27 and 32: the latest moments are in order. -/
theorem latest_order (hol : List Date) (t : Nat) :
    latestRequest t < hourPeriodEnd 96 t ∧ latestRequest t ≤ latestReply hol t ∧
      latestReply hol t ≤ latestInvitation hol t ∧
      latestInvitation hol t ≤ latestInterview hol t ∧
      latestInterview hol t < maxDecision hol t := by
  have a1 := lt_hourPeriodEnd 96 t
  have a2 := lt_dayPeriodEnd hol (latestRequest t) 10
  have a3 := lt_hourPeriodEnd 72 (latestReply hol t)
  have a4 := lt_dayPeriodEnd hol (latestInvitation hol t) 10
  have a5 := lt_hourPeriodEnd 48 (latestInterview hol t)
  simp only [maxDecision, latestInterview, latestInvitation, latestReply, latestRequest] at *
  omega

/-- Art. 32: the maximum period. Every procedure that respects Arts. 27, 30 and 32 is decided
    before `maxDecision`. -/
theorem onTime_lt_max (hol : List Date) (t : Nat) (tr : Track) (dec : Nat)
    (h : onTime hol t tr dec = true) : dec < maxDecision hol t := by
  obtain ⟨o1, o2, o3, o4, o5⟩ := latest_order hol t
  have e1 : latestRequest t = hourPeriodEnd 96 t - 1 := rfl
  have d96 : hourPeriodEnd 96 t ≤ maxDecision hol t := by omega
  cases tr with
  | direct =>
    simp only [onTime, stepsOk, decisionDeadline, Bool.true_and] at h
    exact Nat.lt_of_lt_of_le (of_decide_eq_true h) d96
  | additionalInfo r s =>
    simp only [onTime, stepsOk, decisionDeadline, Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨⟨⟨_, h2⟩, _⟩, h4⟩, h5⟩ := h
    have r1 : r ≤ latestRequest t := by omega
    have r2 := dayPeriodEnd_mono hol 10 r1
    have e2 : latestReply hol t = dayPeriodEnd hol (latestRequest t) 10 - 1 := rfl
    have s1 : s ≤ latestReply hol t := by omega
    have q1 := hourPeriodEnd_mono 96 s1
    have q2 := reply96_le (latestReply hol t)
    have q3 := hourPeriodEnd_mono 48 o4
    have e3 : latestInvitation hol t = hourPeriodEnd 72 (latestReply hol t) - 1 := rfl
    exact Nat.lt_of_lt_of_le (of_decide_eq_true h5)
      (Nat.max_le.mpr ⟨d96, Nat.le_trans q1 (Nat.le_trans q2 (by rw [e3] at q3; exact q3))⟩)
  | interview r s i v =>
    simp only [onTime, stepsOk, decisionDeadline, Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨⟨⟨⟨⟨⟨⟨_, h2⟩, _⟩, h4⟩, _⟩, h6⟩, _⟩, h8⟩, h9⟩ := h
    have r1 : r ≤ latestRequest t := by omega
    have r2 := dayPeriodEnd_mono hol 10 r1
    have e2 : latestReply hol t = dayPeriodEnd hol (latestRequest t) 10 - 1 := rfl
    have s1 : s ≤ latestReply hol t := by omega
    have i0 := hourPeriodEnd_mono 72 s1
    have e3 : latestInvitation hol t = hourPeriodEnd 72 (latestReply hol t) - 1 := rfl
    have i1 : i ≤ latestInvitation hol t := by omega
    have i2 := dayPeriodEnd_mono hol 10 i1
    have e5 : latestInterview hol t = dayPeriodEnd hol (latestInvitation hol t) 10 - 1 := rfl
    have v1 : v ≤ latestInterview hol t := by omega
    have q := hourPeriodEnd_mono 48 v1
    exact Nat.lt_of_lt_of_le (of_decide_eq_true h9) (Nat.max_le.mpr ⟨d96, q⟩)

/-- Art. 32(2): an extension never shortens the period of Art. 32(1). -/
theorem extension_later (t : Nat) (tr : Track) : hourPeriodEnd 96 t ≤ decisionDeadline t tr := by
  cases tr <;> simp only [decisionDeadline] <;> omega

/-- Art. 32(2): without the "extension" reading, an early interview would shorten the period:
    48 hours after an interview held at once end before the 96 hours of Art. 32(1). -/
theorem interview48_before96 (t : Nat) : hourPeriodEnd 48 t < hourPeriodEnd 96 t := by
  unfold hourPeriodEnd; omega

/-! ## Opinions, refusal and appeal (Arts. 24, 26, 28, 29, 37, 40, 41) -/

/-- Arts. 28(5) and 29(6): the effective opinion of a consulted Member State (or of Europol),
    `true` for positive. `reply` is the minute and content of the reply, if any. -/
def effectiveOpinion (notified : Nat) (reply : Option (Nat × Bool)) : Bool :=
  match reply with
  | none => true
  | some (t, positive) => if t < hourPeriodEnd 60 notified then positive else true

/-- Arts. 28(5) and 29(6): silence is a positive opinion. -/
theorem silence_positive (n : Nat) : effectiveOpinion n none = true := rfl

/-- Arts. 28(5) and 29(6): a negative reply after the 60 hours counts as positive. -/
theorem late_reply_positive (n t : Nat) (h : hourPeriodEnd 60 n ≤ t) :
    effectiveOpinion n (some (t, false)) = true := by
  have : ¬ t < hourPeriodEnd 60 n := by omega
  simp [effectiveOpinion, this]

/-- Art. 37: the outcome of the assessment. Risks are Boolean inputs. -/
structure Assessment where
  /-- Art. 37(1)(a), Art. 26(3)(a): travel document reported in SIS (Art. 20(2)(a)). -/
  documentInSIS : Bool := false
  /-- Art. 37(1)(b): security risk. -/
  securityRisk : Bool := false
  /-- Art. 37(1)(c): illegal immigration risk. -/
  illegalImmigrationRisk : Bool := false
  /-- Art. 37(1)(d): high epidemic risk. -/
  highEpidemicRisk : Bool := false
  /-- Art. 37(1)(e), Art. 26(3)(a): SIS alert for refusing entry and stay (Art. 20(2)(c)). -/
  sisRefusalAlert : Bool := false
  /-- Art. 24(5): that alert is based on an illegal immigration risk. -/
  alertOnImmigrationGrounds : Bool := false
  /-- Art. 37(1)(f): no reply to a request within the deadlines of Art. 27. -/
  noReply : Bool := false
  /-- Art. 37(1)(g), Art. 27(7): failure to attend the interview. -/
  missedInterview : Bool := false
  /-- Art. 37(2): reasonable and serious doubts about authenticity or reliability. -/
  seriousDoubts : Bool := false
  /-- Art. 28(7): effective opinions of the consulted Member States (`effectiveOpinion`). -/
  opinions : List Bool := []
  /-- Art. 24: the applicant is in scope under Art. 2(1)(c). -/
  familyMember : Bool := false

/-- Art. 37(1), (2) and Art. 28(7): the refusal grounds. -/
inductive RefusalGround where
  | art37_1a | art37_1b | art37_1c | art37_1d | art37_1e | art37_1f | art37_1g | art37_2
  /-- Art. 28(7): negative opinion of a consulted Member State. -/
  | art28_7
  deriving DecidableEq, Repr

/-- Arts. 24(4), 24(5), 26(3)(a), 28(7) and 37: the grounds that apply. -/
def refusalGrounds (x : Assessment) : List RefusalGround :=
  (if x.documentInSIS then [.art37_1a] else []) ++
  (if x.securityRisk then [.art37_1b] else []) ++
  (if x.illegalImmigrationRisk && !x.familyMember then [.art37_1c] else []) ++
  (if x.highEpidemicRisk then [.art37_1d] else []) ++
  (if x.sisRefusalAlert && !(x.familyMember && x.alertOnImmigrationGrounds) then [.art37_1e]
   else []) ++
  (if x.noReply then [.art37_1f] else []) ++
  (if x.missedInterview then [.art37_1g] else []) ++
  (if x.seriousDoubts then [.art37_2] else []) ++
  (if x.opinions.any (· == false) then [.art28_7] else [])

/-- Arts. 26(2) and 36(1): issued if no ground of refusal applies. -/
def issues (x : Assessment) : Bool := (refusalGrounds x).isEmpty

/-- Art. 26(3)(a) and Art. 37(1)(a): a document reported in SIS is always refused. -/
theorem documentInSIS_refused (x : Assessment) (h : x.documentInSIS = true) :
    issues x = false := by
  simp [issues, refusalGrounds, h]

/-- Art. 24(4): for a family member, the illegal immigration risk does not change the outcome. -/
theorem family_immigration_irrelevant (x : Assessment) (h : x.familyMember = true) :
    issues x = issues { x with illegalImmigrationRisk := false } := by
  simp [issues, refusalGrounds, h]

/-- Art. 28(7): one negative opinion of a consulted Member State is enough to refuse. -/
theorem negativeOpinion_refused (x : Assessment) (h : false ∈ x.opinions) :
    issues x = false := by
  simp [issues, refusalGrounds, h]

/-- Arts. 36(1) and 37: non-vacuity, a clean assessment is issued. -/
theorem clean_issues : issues {} = true := by decide

/-- Arts. 37(3), 40(3) and 41(7), (8): the measures against which an appeal may lie. -/
inductive Measure where
  | refusal | annulment | revocation
  /-- Art. 41(8): revocation at the request of the applicant. -/
  | revocationAtRequest
  deriving DecidableEq, Repr

/-- Arts. 37(3), 40(3), 41(7) and 41(8): right of appeal. -/
def appealAvailable : Measure → Bool
  | .revocationAtRequest => false
  | _ => true

/-! ## Member State responsible (Art. 25) -/

/-- Art. 25(1): the verification of Art. 20(2) that the hit corresponds to. -/
inductive HitPoint where
  /-- Art. 20(2)(a): travel document reported in SIS. -/
  | sisDocument
  /-- Art. 20(2)(c): SIS alert for refusing entry and stay. -/
  | sisRefusal
  /-- Art. 20(2)(d): SIS alert for arrest. -/
  | sisArrest
  /-- Any other verification. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 25(1): a hit, the Member State (numbered) that entered the data (`none` if none, e.g.
    Europol) and how recent the data are (larger is more recent). -/
structure Hit where
  /-- Art. 25(1): the Member State that entered or supplied the data. -/
  memberState : Option Nat
  /-- Art. 25(1)(b): the verification concerned. -/
  point : HitPoint
  /-- Art. 25(1)(b), (c): recency of the data. -/
  recency : Nat
  deriving DecidableEq, Repr

/-- Helper for Art. 25(1)(b), (c): the hit with the most recent data. -/
def mostRecent : List Hit → Option Hit
  | [] => none
  | h :: t =>
    match mostRecent t with
    | none => some h
    | some h' => if h.recency < h'.recency then some h' else some h

/-- Helper for Art. 25(1): the first available choice. -/
def firstSome : List (Option Hit) → Option Hit
  | [] => none
  | some h :: _ => some h
  | none :: t => firstSome t

/-- Art. 25(1): the hits whose data were entered or supplied by a Member State. -/
def msHits (hits : List Hit) : List Hit := hits.filter (fun h => h.memberState.isSome)

/-- Art. 25(1)(a) to (c): the hit that determines the Member State responsible. -/
def decisiveHit (hits : List Hit) : Option Hit :=
  let ms := msHits hits
  firstSome [mostRecent (ms.filter (·.point == .sisArrest)),
    mostRecent (ms.filter (·.point == .sisRefusal)),
    mostRecent (ms.filter (·.point == .sisDocument)), mostRecent ms]

/-- Art. 25(1): the Member State responsible; `firstStay` if no Member State supplied data. -/
def responsible (hits : List Hit) (firstStay : Nat) : Nat :=
  match decisiveHit hits with
  | some h => h.memberState.getD firstStay
  | none => firstStay

/-- Helper for Art. 25: the most recent hit is one of the hits. -/
theorem mostRecent_mem : ∀ {l : List Hit} {h : Hit}, mostRecent l = some h → h ∈ l
  | [], _, hm => by simp [mostRecent] at hm
  | x :: t, h, hm => by
    unfold mostRecent at hm
    cases hr : mostRecent t with
    | none =>
      simp only [hr, Option.some.injEq] at hm
      subst hm; simp
    | some y =>
      have hy := mostRecent_mem hr
      by_cases c : x.recency < y.recency
      · simp only [hr, c, ite_true, Option.some.injEq] at hm
        subst hm; simp [hy]
      · simp only [hr, c, ite_false, Option.some.injEq] at hm
        subst hm; simp

/-- Helper for Art. 25: a non-empty list has a most recent hit. -/
theorem mostRecent_cons_isSome (x : Hit) (t : List Hit) : (mostRecent (x :: t)).isSome = true := by
  unfold mostRecent
  cases hr : mostRecent t with
  | none => rfl
  | some y => by_cases c : x.recency < y.recency <;> simp [c]

/-- Helper for Art. 25: when there is no first choice, every choice is empty. -/
theorem firstSome_none : ∀ {l : List (Option Hit)}, firstSome l = none → ∀ o ∈ l, o = none
  | [], _, o, ho => by simp at ho
  | none :: t, h, o, ho => by
    simp only [List.mem_cons] at ho
    rcases ho with rfl | ho
    · rfl
    · exact firstSome_none (l := t) h o ho
  | some x :: t, h, _, _ => by simp [firstSome] at h

/-- Helper for Art. 25: the first choice is one of the choices. -/
theorem firstSome_mem {l : List (Option Hit)} {h : Hit} (hm : firstSome l = some h) :
    some h ∈ l := by
  induction l with
  | nil => simp [firstSome] at hm
  | cons x t ih =>
    cases x with
    | none => exact List.mem_cons_of_mem _ (ih hm)
    | some y => simp [firstSome] at hm; subst hm; exact List.mem_cons_self

/-- Helper for Art. 25: the decisive hit comes from a Member State. -/
theorem decisiveHit_mem {hits : List Hit} {h : Hit} (hd : decisiveHit hits = some h) :
    h ∈ msHits hits := by
  have hm := firstSome_mem hd
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hm
  rcases hm with e | e | e | e <;> have := mostRecent_mem e.symm
  · exact (List.mem_filter.mp this).1
  · exact (List.mem_filter.mp this).1
  · exact (List.mem_filter.mp this).1
  · exact this

/-- Art. 25(1)(a): when only one Member State supplied data, it is responsible. -/
theorem responsible_single (hits : List Hit) (firstStay m : Nat)
    (h : ∀ x ∈ msHits hits, x.memberState = some m) (hne : msHits hits ≠ []) :
    responsible hits firstStay = m := by
  unfold responsible
  cases hd : decisiveHit hits with
  | none =>
    exfalso
    simp only [decisiveHit] at hd
    have hall := firstSome_none hd (mostRecent (msHits hits)) (by simp)
    cases hl : msHits hits with
    | nil => exact hne hl
    | cons x t =>
      have := mostRecent_cons_isSome x t
      rw [← hl, hall] at this
      exact absurd this (by decide)
  | some y =>
    simp [h y (decisiveHit_mem hd)]

/-- Art. 25(1), last sentence: without data from a Member State, the Member State of first
    intended stay is responsible. -/
theorem responsible_none (hits : List Hit) (firstStay : Nat) (h : msHits hits = []) :
    responsible hits firstStay = firstStay := by
  unfold responsible decisiveHit
  simp [h, mostRecent, firstSome]

/-! ## Data retention (Art. 54) -/

/-- Art. 54(1): the status of the application file. -/
inductive FileStatus where
  /-- Art. 54(1)(a), (2): issued, last day of validity, consent to keep it longer. -/
  | issued (validityEnd : Date) (consent : Bool)
  /-- Art. 54(1)(b): last refusal, annulment or revocation, and the day on which the data that
      gave rise to it were deleted, if they were. -/
  | refused (lastDecision : Date) (sourceDeleted : Option Date)
  deriving DecidableEq, Repr

/-- Art. 54(1) to (3): the last day the file may be kept (Art. 54(2) at its maximum). -/
def retentionEnd : FileStatus → Date
  | .issued e false => e
  | .issued e true => e.addMonths 36
  | .refused d none => d.addMonths 60
  | .refused d (some x) =>
    if (x.addDays 7).toDays < (d.addMonths 60).toDays then x.addDays 7 else d.addMonths 60

/-- Art. 54(1)(b): a refused, annulled or revoked file is never kept beyond five years. -/
theorem retention_le_five (d : Date) (s : Option Date) :
    (retentionEnd (.refused d s)).toDays ≤ (d.addMonths 60).toDays := by
  cases s with
  | none => exact Nat.le_refl _
  | some x => simp only [retentionEnd]; split <;> omega

/-- Art. 54(1)(b): and never beyond seven days after the deletion of the source data. -/
theorem retention_le_source (d x : Date) :
    (retentionEnd (.refused d (some x))).toDays ≤ x.toDays + 7 := by
  simp only [retentionEnd]
  have : (x.addDays 7).toDays = x.toDays + 7 := by
    simp [Date.addDays, (Date.ofDays_spec _).2]
  split <;> omega

/-! ## Start of operations and transitional period (Arts. 83, 88, 96) -/

/-- Arts. 83 and 88: the start of operations and the extensions adopted. -/
structure Transition where
  /-- Art. 88(1): the date set by the Commission decision, `none` if not set (see header). -/
  start : Option Date := none
  /-- Art. 83(1): months of extension of the optional period by delegated act. -/
  optionalExtension : Nat := 0
  /-- Art. 83(3): months of extension of the grace period by delegated act. -/
  graceExtension : Nat := 0

/-- Art. 83(1): length of the optional period in months (six, plus at most 12). -/
def optionalMonths (t : Transition) : Nat := 6 + min t.optionalExtension 12

/-- Art. 83(3): length of the grace period in months (six, plus at most six). -/
def graceMonths (t : Transition) : Nat := 6 + min t.graceExtension 6

/-- Art. 83(1): the first day after the optional period. -/
def optionalEnd (t : Transition) (s : Date) : Date := s.addMonths (optionalMonths t)

/-- Art. 83(3): the first day after the grace period. -/
def graceEnd (t : Transition) (s : Date) : Date := (optionalEnd t s).addMonths (graceMonths t)

/-- Art. 83: the phase on a given day. -/
inductive Phase where
  | notStarted | optional | grace | full
  deriving DecidableEq, Repr

/-- Arts. 83 and 88(5): the phase on `d`. -/
def phase (t : Transition) (d : Date) : Phase :=
  match t.start with
  | none => .notStarted
  | some s =>
    if d.toDays < s.toDays then .notStarted
    else if d.toDays < (optionalEnd t s).toDays then .optional
    else if d.toDays < (graceEnd t s).toDays then .grace
    else .full

/-- Art. 83(1) and (3): the requirement to hold a valid travel authorisation applies. -/
def requirementApplies (t : Transition) (d : Date) : Bool :=
  match t.start with
  | none => false
  | some s => decide ((optionalEnd t s).toDays ≤ d.toDays)

/-- Art. 83(3): a traveller without an authorisation may cross (other conditions of Art. 6(1)
    of Regulation 2016/399 being met) if this is the first crossing since the optional period. -/
def mayCrossWithout (t : Transition) (d : Date) (firstCrossing otherConditions : Bool) : Bool :=
  match phase t d with
  | .notStarted | .optional => true
  | .grace => firstCrossing && otherConditions
  | .full => false

/-- Arts. 45(2) and 83(5): the carrier answer ("OK" is `true`). -/
def carrierOk (t : Transition) (d : Date) (hasValid firstCrossing : Bool) : Bool :=
  match phase t d with
  | .notStarted | .optional => true
  | .grace => hasValid || firstCrossing
  | .full => hasValid

/-- Art. 83(1): the optional period lasts at most 18 months. -/
theorem optionalMonths_le (t : Transition) : optionalMonths t ≤ 18 := by
  unfold optionalMonths; omega

/-- Art. 83(3): the grace period lasts at most 12 months. -/
theorem graceMonths_le (t : Transition) : graceMonths t ≤ 12 := by
  unfold graceMonths; omega

/-- Art. 83(1): the optional period ends no later than 18 months after the start. -/
theorem optionalEnd_le {s : Date} (hs : s.Valid) (t : Transition) :
    optionalEnd t s ≤ s.addMonths 18 :=
  VisaList.addMonths_le_of_le hs (optionalMonths_le t)

/-- Art. 83: once the requirement applies, it keeps applying. -/
theorem requirement_persists (t : Transition) {d d' : Date} (hd : d.toDays ≤ d'.toDays)
    (h : requirementApplies t d = true) : requirementApplies t d' = true := by
  unfold requirementApplies at *
  cases hs : t.start with
  | none => rw [hs] at h; simp at h
  | some s =>
    rw [hs] at h
    simp only [decide_eq_true_eq] at h ⊢
    omega

/-- Art. 83: before the start of operations, nobody needs a travel authorisation. -/
theorem notStarted_free (d : Date) : requirementApplies {} d = false := rfl

/-- Art. 96: publication in the Official Journal (OJ L 236, 19.9.2018). -/
def published : Date := ⟨2018, 9, 19⟩

/-- Art. 96, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 96, second paragraph: application of Arts. 6, 11, 12, 33 to 35, 59, 71 to 73, 75 to 79,
    82, 85, 87, 89 to 91, 92(1), (2), 93, 95 and the Art. 88(1)(d) measures. -/
def earlyApplication : Date := ⟨2018, 10, 9⟩

/-- Art. 96, third paragraph: application of Art. 11b. -/
def art11bApplication : Date := ⟨2021, 8, 3⟩

/-- Arts. 88 and 96, second paragraph: the rest of the Regulation applies from the start of
    operations. -/
def generalApplication (t : Transition) (d : Date) : Bool :=
  match t.start with
  | none => false
  | some s => decide (s.toDays ≤ d.toDays)

/-- Arts. 83 and 96: the requirement never applies before the Regulation applies. -/
theorem requirement_after_application {s : Date} (hs : s.Valid) (t : Transition)
    (ht : t.start = some s) (d : Date) (h : requirementApplies t d = true) :
    generalApplication t d = true := by
  unfold requirementApplies generalApplication at *
  rw [ht] at h ⊢
  simp only [decide_eq_true_eq] at h ⊢
  have := Date.toDays_le_addMonths hs (optionalMonths t)
  unfold optionalEnd at h
  omega

end EuLaw.Migration.ETIAS
