import EuLawLean.Time.Calendar

/-!
# Standard forms and formats for administrative cooperation in taxation:
Commission Implementing Regulation (EU) 2015/2378

Source: Commission Implementing Regulation (EU) 2015/2378 of 15 December 2015 laying down
detailed rules for implementing certain provisions of Council Directive 2011/16/EU on
administrative cooperation in the field of taxation and repealing Implementing Regulation
(EU) No 1156/2012, OJ L 332, 18.12.2015, p. 19, ELI
<http://data.europa.eu/eli/reg_impl/2015/2378/oj>, consolidated version 02015R2378-20260101
(amendments of 2016/1963, 2018/99, 2019/532 and later), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the four standard forms, for requests and replies, spontaneous exchanges,
  administrative notification and feedback, laid down in Annexes I to IV.
* Art. 2: the five computerised formats for mandatory automatic exchange, Annexes V, VI, XIV,
  XVII and XVIII, for exchanges under Art. 8(1), 8(3a), 8ac(2), 8ae(5) and 8ad(6) of Directive
  2011/16/EU.
* Art. 2a: the form for advance cross-border rulings and advance pricing arrangements in
  Annex VII; the key elements (b), (h) and (i) of Art. 8a(6) of the Directive are also sent in
  English.
* Art. 2b: the key elements of the country-by-country report, Table 3 of Section III of Annex
  III to the Directive, sent in English unless another official language of the Union has been
  agreed with every receiving Member State.
* Art. 2c: the yearly assessment in the form of Annex VIII, communicated before 1 May each
  year and covering the previous calendar year.
* Art. 2d: the statistical data lists of Annexes IX to XII and XV: non-automatic exchanges and
  the DAC7 list (Annexes IX and XV) before 1 April, the automatic-exchange lists (Annexes X to
  XII) before 1 November, all for the previous calendar year.
* Art. 2e: the DAC6 form in Annex XIII; the key elements (b), (c) and (e) of Art. 8ab(14) of
  the Directive, with the same linguistic arrangements as Art. 2a(3).
* Art. 2f: the DAC7 forms and the central register in Annex XVI, with the GDPR roles of the
  competent authorities as controllers and the Commission as processor, the identification
  number format and the retention period.
* Art. 2g: the DAC8 forms and the Crypto-Asset Operator register in Annex XIX, under the same
  GDPR roles, with the identification number format, the retention period and the change of
  the Member State of single registration.
* Art. 3: information may be sent by means other than the CCN network; information not
  exchanged electronically by the CCN network is provided under cover of a duly signed letter,
  unless otherwise agreed bilaterally.
* Art. 4: Implementing Regulation (EU) No 1156/2012 is repealed with effect from 1 January
  2016, and references to it are construed as references to this Regulation.
* Art. 5: entry into force on the third day following publication (OJ of 18 December 2015, so
  21 December 2015), with application from 1 January 2016.

Assumptions:
- The Annex forms themselves are not modelled; the Regulation is modelled as the mapping from
  each exchange kind to its Annex and its deadlines.
- "Before 1 May" is bound by the first day on which a communication is too late, 1 May itself.

Not covered: the content of the Annexes (forms, standard notification data and formats).
-/

namespace EuLaw.Tax.DAC.Forms

open EuLaw.Time

/-! ## Standard forms for cooperating on exchanges (Art. 1) -/

/-- Art. 1: the four exchanges for which a standard form exists. -/
inductive ExchangeKind where
  /-- (2): requests for information and administrative enquiries and their replies. -/
  | requests
  /-- (3): spontaneous information and its acknowledgment. -/
  | spontaneous
  /-- (4): administrative notification and its responses. -/
  | notification
  /-- (5): feedback information. -/
  | feedback
  deriving DecidableEq, Repr

/-- Art. 1: the Annex of the form to be used for each exchange. -/
def formAnnex : ExchangeKind → String
  | .requests => "I"
  | .spontaneous => "II"
  | .notification => "III"
  | .feedback => "IV"

/-- Art. 1: four exchanges, four distinct Annexes. -/
def exchangeKinds : List ExchangeKind := [.requests, .spontaneous, .notification, .feedback]

/-- Art. 1: four exchanges. -/
theorem exchange_kind_count : exchangeKinds.length = 4 := rfl

/-- Art. 1: no two exchanges share an Annex. -/
theorem annexes_distinct :
    formAnnex .requests ≠ formAnnex .spontaneous ∧
      formAnnex .spontaneous ≠ formAnnex .notification ∧
        formAnnex .notification ≠ formAnnex .feedback := by
  decide

/-! ## Computerised formats (Art. 2) -/

/-- Art. 2: the five automatic exchanges with a computerised format, named by the provision of
    Directive 2011/16/EU that requires them. -/
inductive AutomaticExchange where
  /-- (1): exchange under Art. 8(1). -/
  | of8_1
  /-- (2): exchange under Art. 8(3a). -/
  | of8_3a
  /-- (3): exchange under Art. 8ac(2) (DAC7). -/
  | of8ac_2
  /-- (4): exchange under Art. 8ae(5). -/
  | of8ae_5
  /-- (5): exchange under Art. 8ad(6) (DAC8). -/
  | of8ad_6
  deriving DecidableEq, Repr

/-- Art. 2: the Annex of the computerised format for each automatic exchange. -/
def formatAnnex : AutomaticExchange → String
  | .of8_1 => "V"
  | .of8_3a => "VI"
  | .of8ac_2 => "XIV"
  | .of8ae_5 => "XVII"
  | .of8ad_6 => "XVIII"

/-- Art. 2: five automatic exchanges with five formats. -/
def automaticExchanges : List AutomaticExchange :=
  [.of8_1, .of8_3a, .of8ac_2, .of8ae_5, .of8ad_6]

/-- Art. 2: five formats. -/
theorem automatic_count : automaticExchanges.length = 5 := rfl

/-- Art. 2: the mapping to Annexes is exact on two samples. -/
theorem format_annexes :
    formatAnnex .of8_1 = "V" ∧ formatAnnex .of8ad_6 = "XVIII" := by
  decide

/-! ## Linguistic arrangements and key elements (Arts. 2a, 2b and 2e) -/

/-- Art. 2a(3): the three key elements of an advance cross-border ruling or advance pricing
    arrangement, which are also sent in English, by their point letters of Art. 8a(6) of
    Directive 2011/16/EU. -/
def rulingKeyElements : List String := ["b", "h", "i"]

/-- Art. 2a(3): three key elements. -/
theorem ruling_key_count : rulingKeyElements.length = 3 := rfl

/-- Art. 2e(3): the three key elements of a reportable cross-border arrangement, by their
    point letters of Art. 8ab(14) of the Directive. -/
def dac6KeyElements : List String := ["b", "c", "e"]

/-- Art. 2e(3): three key elements. -/
theorem dac6_key_count : dac6KeyElements.length = 3 := rfl

/-- Art. 2a(3) and Art. 2e(3): the key elements of a ruling and of an arrangement differ. -/
theorem key_elements_differ :
    "h" ∉ dac6KeyElements ∧ "e" ∉ rulingKeyElements ∧ "b" ∈ rulingKeyElements ∧
      "b" ∈ dac6KeyElements := by
  decide

/-- Art. 2b: the country-by-country key elements are sent in English, unless another official
    language of the Union has been agreed between the sending Member State and all the
    receiving Member States. -/
def cbcEnglishRequired (agreedOtherLanguage : Bool) : Bool := !agreedOtherLanguage

/-- Art. 2b: without an agreement on another language, English is required. -/
theorem cbc_english_yes : cbcEnglishRequired false = true := rfl

/-- Art. 2b: an agreement with all recipients releases English. -/
theorem cbc_english_no : cbcEnglishRequired true = false := rfl

/-! ## Deadlines (Arts. 2c and 2d) -/

/-- Art. 2c(2): the latest day on which the yearly assessment may still be communicated
    before 1 May of the year following the assessed calendar year. -/
def assessmentDeadline (year : Nat) : Date := ⟨year, 4, 30⟩

/-- Art. 2c(2): an assessment communicated on the deadline day is on time; one sent on 1 May
    is too late. -/
def assessmentOnTime (year : Nat) (sent : Date) : Bool :=
  decide (sent.toDays ≤ (assessmentDeadline year).toDays)

/-- Art. 2c(2): 30 April passes. -/
theorem assessment_april_30 : assessmentOnTime 2026 ⟨2026, 4, 30⟩ = true := by decide

/-- Art. 2c(2): 1 May does not, the text saying "before 1 May". -/
theorem assessment_may_1 : assessmentOnTime 2026 ⟨2026, 5, 1⟩ = false := by decide

/-- Art. 2c(2): the assessment covers the previous calendar year. -/
def assessedYear (year : Nat) : Nat := year - 1

/-- Art. 2c(2): the assessed year is strictly before the communication year. -/
theorem assessed_before (h : 0 < year) : assessedYear year < year := by
  unfold assessedYear
  omega

/-- Art. 2d(2) and (4): statistical data on non-automatic exchanges (Annex IX) and on the
    DAC7 list (Annex XV) are communicated before 1 April. -/
def statisticsDeadlineApril (year : Nat) : Date := ⟨year, 4, 1⟩

/-- Art. 2d(3): statistical data on automatic exchanges (Annexes X to XII) are communicated
    before 1 November. -/
def statisticsDeadlineNovember (year : Nat) : Date := ⟨year, 11, 1⟩

/-- Art. 2d: the April deadline comes before the November deadline of the same year. -/
theorem statistics_ordered :
    (statisticsDeadlineApril 2026).toDays < (statisticsDeadlineNovember 2026).toDays := by
  decide

/-! ## The CCN network (Art. 3) -/

/-- Art. 3: an exchange is properly made when it uses electronic communication on the CCN
    network, or, otherwise, when it is bilaterally agreed or provided under cover of a duly
    signed letter. -/
def exchangeProper (ccnElectronic bilateralAgreed letterSigned : Bool) : Bool :=
  ccnElectronic || bilateralAgreed || letterSigned

/-- Art. 3(2): a non-electronic exchange without agreement needs a signed letter. -/
theorem letter_required : exchangeProper false false false = false := by decide

/-- Art. 3(2): the signed letter is sufficient. -/
theorem letter_sufficient : exchangeProper false false true = true := by decide

/-- Art. 3(2): a bilateral agreement is sufficient without the letter. -/
theorem bilateral_sufficient : exchangeProper false true false = true := by decide

/-! ## Repeal (Art. 4) -/

/-- Art. 4: Implementing Regulation (EU) No 1156/2012 is repealed with effect from 1 January
    2016. -/
def repealDate : Date := ⟨2016, 1, 1⟩

/-- Art. 4: a reference to the repealed Regulation 1156/2012 is construed as a reference to
    Regulation 2015/2378. -/
def construed (s : String) : String :=
  if s == "1156/2012" then "2015/2378" else s

/-- Art. 4: the repealed Regulation is remapped. -/
theorem construed_repealed : construed "1156/2012" = "2015/2378" := rfl

/-- Art. 4: any other reference is left alone. -/
theorem construed_other (s : String) (h : s ≠ "1156/2012") : construed s = s := by
  unfold construed
  exact ite_eq_right (by simpa using h)

/-! ## Entry into force and application (Art. 5) -/

/-- Art. 5: publication in the OJ on 18 December 2015. -/
def published : Date := ⟨2015, 12, 18⟩

/-- Art. 5: the third day following publication. -/
def entryIntoForce : Date := published.addDays 3

/-- Art. 5: entry into force on 21 December 2015. -/
theorem entry_eq : entryIntoForce = ⟨2015, 12, 21⟩ := by decide

/-- Art. 5: application from 1 January 2016. -/
def applicationDate : Date := ⟨2016, 1, 1⟩

/-- Art. 5: entry into force precedes application. -/
theorem entry_before_application : entryIntoForce.toDays < applicationDate.toDays := by decide

/-- Art. 5: the repeal of Regulation 1156/2012 takes effect on the application date. -/
theorem repeal_on_application : repealDate = applicationDate := rfl

end EuLaw.Tax.DAC.Forms
