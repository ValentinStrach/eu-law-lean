import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Aviation safety certificates after the withdrawal of the United Kingdom: Regulation (EU)
2019/494

Source: Regulation (EU) 2019/494 of the European Parliament and of the Council of 25 March 2019 on
certain aspects of aviation safety with regard to the withdrawal of the United Kingdom of Great
Britain and Northern Ireland from the Union, OJ L 85, 27.3.2019, p. 11, ELI
<http://data.europa.eu/eli/reg/2019/494/oj>, original text 32019R0494 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: provisions for certain aviation safety certificates issued to natural and legal persons
  having their principal place of business in the United Kingdom.
* Art. 2: the definitions of Regulation 2018/1139 and its acts apply.
* Art. 3: the certificates of point (a) remain valid nine months from the date of application,
  the period extendable by the Commission by delegated act after consulting experts.
* Art. 4: the certificates of point (b), concerning the use of products, parts and appliances,
  remain valid.
* Art. 5: carryover of the training modules and examinations taken in United Kingdom-supervised
  organisations.
* Art. 6: the rules applicable, audit reports of the previous three years delivered on request,
  withdrawal of the benefit if not, and information of the Agency on conflicting actions.
* Art. 7: the Agency acts as the competent authority for third-country entities.
* Art. 8: Regulation (EU) No 319/2014 (fees and charges) applies.
* Art. 9: acceptable means of compliance and guidance material issued by the Agency.
* Art. 10: entry into force on the day following publication, application from the day following
  the cessation of the Treaties, Art. 5 from entry into force, and no application if a withdrawal
  agreement has entered into force.

Assumptions: the certificate lists are data; the dates are parameters.
-/

namespace EuLaw.Transport.AviationSafetyContinuation

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Definitions (Art. 2) -/

/-- Art. 2: the definitions are those of Regulation 2018/1139 and its acts. -/
def definitionsFrom : String := "Regulation (EU) 2018/1139"

/-- Art. 2: the definitions come from the aviation safety Regulation. -/
theorem definitions_source : definitionsFrom = "Regulation (EU) 2018/1139" := rfl

/-! ## Certificate validity (Arts. 3 and 4) -/

/-- Art. 3: the certificates of point (a) remain valid nine months from the application date. -/
def validityMonths : Nat := 9

/-- Art. 3: the end of that period, under Regulation 1182/71. -/
def validityEnd (hol : List Date) (application : Date) : Nat :=
  periodEnd hol application (.months validityMonths)

/-- Art. 3: the period lasts at least nine months. -/
theorem validity_ge (hol : List Date) (d : Date) :
    (d.addMonths 9).toDays ≤ validityEnd hol d := by
  unfold validityEnd validityMonths
  exact lastDay_le_periodEnd hol d (.months 9)

/-- Art. 3: the validity period is shorter than a year. -/
theorem under_a_year : validityMonths < 12 := by decide

/-- Art. 3: the period may be extended by a delegated act. -/
def extended (delegatedActAdopted : Bool) : Bool := delegatedActAdopted

/-- Art. 3: without a delegated act, no extension. -/
theorem no_extension_without_act : extended false = false := rfl

/-- Art. 3: with one, the extension is possible. -/
theorem extension_with_act : extended true = true := rfl

/-- Art. 4: the certificates of point (b) remain valid without a time limit, modelled by an
    always-true validity. -/
def remainsValid (_time : Nat) : Bool := true

/-- Art. 4: remains valid at every time. -/
theorem valid_always (t : Nat) : remainsValid t = true := rfl

/-! ## Training and rules (Arts. 5 and 6) -/

/-- Art. 5: the examinations taken in United Kingdom-supervised organisations are taken into
    account. -/
def carriedOver (_module : String) : Bool := true

/-- Art. 6: the audit reports of the previous three years are delivered on request. -/
def auditYears : Nat := 3

/-- Art. 6: the audit reports cover three years. -/
theorem audit_three : auditYears = 3 := rfl

/-- Art. 6: if the documents are not delivered in time, the Agency may withdraw the benefit. -/
def withdrawn (delivered : Bool) : Bool := !delivered

/-- Art. 6: with the documents delivered, nothing is withdrawn. -/
theorem not_withdrawn : withdrawn true = false := rfl

/-- Art. 6: without them, the benefit may be withdrawn. -/
theorem withdrawn_without_documents : withdrawn false = true := rfl

/-- Art. 6: holders inform the Agency without delay of conflicting United Kingdom actions. -/
def informed (_action : String) : Bool := true

/-! ## Competent authority and fees (Arts. 7 and 8) -/

/-- Art. 7: the Agency is the competent authority for third-country entities. -/
def competentAuthority (_entity : String) : String := "the Agency"

/-- Art. 7: the authority is the Agency. -/
theorem agency_competent : competentAuthority "entity" = "the Agency" := rfl

/-- Art. 8: Regulation 319/2014 on fees and charges applies. -/
def feesApply : Bool := true

/-- Art. 8: the fees regulation applies. -/
theorem fees : feesApply = true := rfl

/-! ## Compliance means (Art. 9) -/

/-- Art. 9: the Agency may issue acceptable means of compliance and guidance material. -/
def amc (_item : String) : Bool := true

/-! ## Entry into force and application (Art. 10) -/

/-- Art. 10(1): entry into force on the day following publication. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .dayFollowing)

/-- Art. 10: entry into force is exactly one day after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 10(2): application from the day following the cessation of the Treaties. -/
def applicationDate (cessation : Date) : Date :=
  entryIntoForce cessation (some .dayFollowing)

/-- Art. 10(2): application is one day after the cessation. -/
theorem application_offset (c : Date) : (applicationDate c).toDays = c.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset c .dayFollowing 1 rfl

/-- Art. 10(2): the entry into force precedes the application. -/
theorem entry_before_application :
    (entryDate ⟨2019, 3, 27⟩).toDays < (applicationDate ⟨2020, 1, 31⟩).toDays := by
  decide

/-- Art. 10(3): the Regulation does not apply if a withdrawal agreement has entered into force. -/
def applies (withdrawalAgreementInForce : Bool) : Bool :=
  !withdrawalAgreementInForce

/-- Art. 10(3): with an agreement, no application. -/
theorem not_applies_with_agreement : applies true = false := rfl

/-- Art. 10(3): without an agreement, it applies. -/
theorem applies_without_agreement : applies false = true := rfl

end EuLaw.Transport.AviationSafetyContinuation
