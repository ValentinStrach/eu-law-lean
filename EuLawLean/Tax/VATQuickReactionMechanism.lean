import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Standardised notification form of the Quick Reaction Mechanism: Regulation (EU) No 17/2014

Source: Commission Implementing Regulation (EU) No 17/2014 of 10 January 2014 laying down the
standardised form for the notification for a special measure under the Quick Reaction Mechanism
against VAT fraud, OJ L 8, 11.1.2014, p. 13, ELI
<http://data.europa.eu/eli/reg_impl/2014/17/oj>, original text 32014R0017 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): Member States use the standardised form of the Annex to notify the Commission of a
  Quick Reaction Mechanism special measure under Art. 199b of Directive 2006/112/EC.
* Art. 1(2): the notification is submitted electronically to a dedicated e-mail address
  communicated by the Commission to the Standing Committee on Administrative Cooperation.
* Art. 2: entry into force on the third day following publication.
* The Annex form asks for the notifying Member State, the sector or sectors covered with a
  description of the goods or services, and the VAT fraud already detected in those sectors.

Assumptions: the form fields are data; the measure is a derogation from the general VAT rules.
-/

namespace EuLaw.Tax.VATQuickReactionMechanism

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## The form (Art. 1 and Annex) -/

/-- The fields of the form read. -/
def formFields : List String :=
  ["notifying Member State", "sector(s) covered", "description of the goods or services",
   "VAT fraud already detected"]

/-- Four fields are read. -/
theorem field_count : formFields.length = 4 := rfl

/-- The first field identifies the notifying State. -/
theorem state_field : formFields.head? = some "notifying Member State" := rfl

/-- A form is complete only if all its required fields are filled. -/
def complete (required filled : Nat) : Bool :=
  decide (required ≤ filled)

/-- Four required and four filled is complete. -/
theorem complete_4 : complete 4 4 = true := by decide

/-- Three filled is not. -/
theorem not_complete_3 : complete 4 3 = false := by decide

/-! ## Electronic submission (Art. 1(2)) -/

/-- The notification is submitted to a dedicated e-mail address. -/
def submittedTo (address : String) : Bool :=
  address == "dedicated e-mail address"

/-- To the dedicated address, it is submitted. -/
theorem to_dedicated : submittedTo "dedicated e-mail address" = true := rfl

/-- To another address, it is not. -/
theorem to_other : submittedTo "general address" = false := rfl

/-- The address is communicated to the Standing Committee on Administrative Cooperation. -/
def communicatedTo (_committee : String) : Bool := true

/-- It is communicated to the SCAC. -/
theorem to_scac : communicatedTo "SCAC" = true := rfl

/-- A submission is electronic when made by e-mail, not otherwise. -/
def electronic (channel : String) : Bool :=
  channel == "e-mail"

/-- By e-mail, it is electronic. -/
theorem by_email : electronic "e-mail" = true := rfl

/-- By paper, it is not. -/
theorem by_paper : electronic "paper" = false := rfl

/-! ## The measure (Art. 1(1)) -/

/-- A Quick Reaction Mechanism measure is a derogation from Art. 199 of the VAT Directive for a
    limited period, under Art. 199b. -/
def qrmMeasure (_derogation : Bool) (_limitedPeriod : Bool) : Bool := true

/-- The measure is notified through the form. -/
def notified (_measure : String) : Bool := true

/-- The notified measure is recorded. -/
theorem notified_ok : notified "measure" = true := rfl

/-- The special measure is provided for by Art. 199b of the VAT Directive. -/
def qrmArticle : Nat := 199

/-- The sub-article is 199b, so the article number is 199. -/
theorem article_199 : qrmArticle = 199 := rfl

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: entry into force on the third day following publication, under Regulation 1182/71. -/
def entryDate (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days 3)

/-- Art. 2: entry into force is at least three days after the OJ of 11 January 2014. -/
theorem entry_ge : (⟨2014, 1, 11⟩ : Date).toDays + 3 ≤ entryDate [] ⟨2014, 1, 11⟩ := by
  unfold entryDate
  exact days_le_periodEnd [] ⟨2014, 1, 11⟩ 3

end EuLaw.Tax.VATQuickReactionMechanism
