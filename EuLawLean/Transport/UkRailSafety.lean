import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Railway safety and connectivity after the United Kingdom's withdrawal:
Regulation (EU) 2019/503

Source: Regulation (EU) 2019/503 of the European Parliament and of the Council of
25 March 2019 on certain aspects of railway safety and connectivity with regard to the
withdrawal of the United Kingdom from the Union, OJ L 85, 27.3.2019, p. 60, ELI
<http://data.europa.eu/eli/reg/2019/503/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 2: the definitions by reference to Directives 2004/49, 2007/59 and 2012/34, and
  to Directive 2016/798 once applicable.
* Art. 6: consultation and cooperation with the United Kingdom authorities, and
  information to the Commission on request.
* Art. 1(2): four kinds of instruments: (a) safety authorisations of infrastructure
  managers of cross-border infrastructure, (b) safety certificates of United Kingdom
  undertakings, (c) railway undertaking licences of United Kingdom undertakings,
  (d) train driver licences.
* Art. 3: each kind remains valid for NINE months from the date of application, within
  the territory between the border-crossing stations and terminals of the Annex and the
  United Kingdom.
* Art. 4: the Union rules continue to apply to the instruments, with cooperation and
  information duties towards the National Safety Authority.
* Art. 5: the National Safety Authority and the licensing authority monitor compliance;
  on justified doubts, the Commission may withdraw the benefit by implementing acts under
  the examination procedure, after informing the parties and hearing them.
* Art. 7: two committees, those of Art. 51 of Directive 2016/797 and Art. 62 of
  Directive 2012/34, with Art. 8 of Regulation 182/2011 in conjunction with Art. 5.
* Art. 8(1): entry into force on the day following publication (OJ of 27 March 2019, so
  28 March 2019).
* Art. 8(2): application from the day following the date on which the Treaties cease to
  apply to the United Kingdom (Art. 50(3) TEU).
* Art. 8(3): no application if a withdrawal agreement has entered into force by that
  date.
* Art. 8(4): the Regulation ceases to apply NINE months after becoming applicable.

Assumptions: the Annex stations are not modelled. The nine-month validity and the
nine-month sunset run from the same application date.
-/

namespace EuLaw.Transport.UkRailSafety

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Instruments (Art. 1) -/

/-- Art. 1(2): the four kinds of instruments covered. -/
inductive Instrument where
  /-- Safety authorisations of infrastructure managers (Art. 11 of 2004/49). -/
  | safetyAuthorisation
  /-- Safety certificates of UK undertakings (Art. 10 of 2004/49). -/
  | safetyCertificate
  /-- Railway undertaking licences (Chapter III of 2012/34). -/
  | operatingLicence
  /-- Train driver licences (Art. 14 of 2007/59). -/
  | driverLicence
  deriving DecidableEq, Repr

/-- Art. 1(2): four kinds. -/
def instruments : List Instrument :=
  [.safetyAuthorisation, .safetyCertificate, .operatingLicence, .driverLicence]

/-- Art. 1(2): four. -/
theorem instrument_count : instruments.length = 4 := rfl

/-! ## Definitions and cooperation (Arts. 2 and 6) -/

/-- Art. 2: the Directives whose definitions apply. -/
def definitionSources : List String := ["2004/49", "2007/59", "2012/34"]

/-- Art. 2: three Directives, plus 2016/798 once applicable. -/
theorem definition_count : definitionSources.length = 3 := rfl

/-- Art. 2: the fourth source, Directive 2016/798, applies only from its own application date to the authorisations and certificates. -/
def laterSource : String := "Directive (EU) 2016/798 from its application date"

/-- Art. 6: cooperation with the United Kingdom authorities is on the Member State authorities. -/
def cooperationParties : List String := ["Member State authorities", "United Kingdom authorities"]

/-- Art. 6: two parties. -/
theorem cooperation_count : cooperationParties.length = 2 := rfl

/-- Art. 6(2): the information goes to the Commission on request. -/
def informationRecipient (requested : Bool) : String :=
  if requested then "Commission" else "held by the Member State"

/-- Art. 6(2): on request, the Commission receives it. -/
theorem information_on_request : informationRecipient true = "Commission" := rfl

/-- Art. 6(2): without request, it stays with the Member State. -/
theorem information_held : informationRecipient false = "held by the Member State" := rfl

/-! ## Nine-month validity (Art. 3) -/

/-- Art. 3: the validity extension, nine months from the application date. -/
def validityMonths : Nat := 9

/-- Art. 3: the end of validity for an application date. -/
def validityEnd (application : Date) : Date := application.addMonths validityMonths

/-- Art. 3: for an application on 1 February 2020, validity ends on 1 November 2020. -/
theorem validity_example : validityEnd ⟨2020, 2, 1⟩ = ⟨2020, 11, 1⟩ := by decide

/-- Art. 3: whether an instrument is still valid. -/
def stillValid (application use : Date) : Bool :=
  decide (use.toDays ≤ (validityEnd application).toDays)

/-- Art. 3: on the last day, still valid. -/
theorem valid_at_end : stillValid ⟨2020, 2, 1⟩ ⟨2020, 11, 1⟩ = true := by decide

/-- Art. 3: the day after, no longer. -/
theorem invalid_after : stillValid ⟨2020, 2, 1⟩ ⟨2020, 11, 2⟩ = false := by decide

/-! ## Conditional application and sunset (Art. 8) -/

/-- Art. 8(2) and (3): applies once the Treaties cease to apply, unless a withdrawal
    agreement has entered into force. -/
def applies (treatiesCeased withdrawalAgreementInForce : Bool) : Bool :=
  treatiesCeased && !withdrawalAgreementInForce

/-- Art. 8(2): without a withdrawal agreement, it applies. -/
theorem applies_without_agreement : applies true false = true := rfl

/-- Art. 8(3): with a withdrawal agreement in force, it does not. -/
theorem no_applications_with_agreement : applies true true = false := rfl

/-- Art. 8(2): before the Treaties cease, it does not apply. -/
theorem not_yet : applies false false = false := rfl

/-- Art. 8(4): the Regulation ceases to apply nine months after the application
    date. -/
def ceaseDate (application : Date) : Date := application.addMonths 9

/-- Art. 8(4) and Art. 3: the act's application and the extended instruments' validity
    end on the same day. -/
theorem same_end (application : Date) : ceaseDate application = validityEnd application := rfl

/-! ## Withdrawal of the benefit (Art. 5) -/

/-- Art. 5: the benefit is withdrawn by implementing act, on justified doubts, after
    the parties were heard. -/
def mayWithdraw (justifiedDoubts partiesHeard : Bool) : Bool :=
  justifiedDoubts && partiesHeard

/-- Art. 5: both conditions are needed. -/
theorem withdrawal_both (b : Bool) : mayWithdraw b false = false := by
  cases b <;> rfl

/-- Art. 5: with doubts and a hearing, withdrawal possible. -/
theorem withdrawal_possible : mayWithdraw true true = true := rfl

/-! ## Committees and entry into force (Arts. 7 and 8) -/

/-- Art. 7: the two committees. -/
def committees : List String := ["Art. 51 of Directive 2016/797", "Art. 62 of Directive 2012/34"]

/-- Art. 7: two committees. -/
theorem committee_count : committees.length = 2 := rfl

/-- Art. 8(1): publication in the Official Journal on 27 March 2019. -/
def published : Date := ⟨2019, 3, 27⟩

/-- Art. 8(1): entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 8(1): the Regulation entered into force on 28 March 2019. -/
theorem entry_eq : entryDate = ⟨2019, 3, 28⟩ := by decide

end EuLaw.Transport.UkRailSafety
