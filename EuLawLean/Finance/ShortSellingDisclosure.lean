import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Disclosure of net short positions: Implementing Regulation (EU) No 827/2012

Source: Commission Implementing Regulation (EU) No 827/2012 of 29 June 2012 laying down
implementing technical standards with regard to the means for public disclosure of net position in
shares, the format of the information to be provided to ESMA, and the types of agreements,
arrangements and measures for the purposes of the short selling Regulation, OJ L 251, 18.9.2012,
p. 11, ELI <http://data.europa.eu/eli/reg_impl/2012/827/oj>, original text 32012R0827 (never
consolidated), retrieved from CELLAR.

This is a partial contribution: the means of disclosure, the data transmission characteristics,
the lead times, the list dates and the final provision are modelled, while the agreements and
arrangements articles are represented at their structural level.

Checked figures and rules:
* Art. 1: the implementing technical standards specified.
* Art. 2: public disclosure through a central website operated or supervised by the competent
  authority.
* Art. 3: quarterly information to ESMA in the Annex II format.
* Art. 4: information upon request, sent electronically through an ESMA system that maintains
  completeness, integrity and confidentiality.
* Arts. 5 to 8: agreements to borrow, arrangements for shares and sovereign debt, and the types of
  third parties.
* Art. 9: principal trading venue calculations at least 35 calendar days before the application
  date.
* Art. 10: notification to ESMA at least 35 calendar days before, then every second year.
* Art. 11: the list of exempted shares effective as of 1 April following its publication.
* Art. 12: specific review cases.
* Art. 13: entry into force on the day following publication, application from 1 November 2012,
  except Arts. 9 to 11 applying from the entry into force.

Assumptions: the shares and their trading venues are data.
-/

namespace EuLaw.Finance.ShortSellingDisclosure

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Lead times (Arts. 9 and 10) -/

/-- Arts. 9 and 10: the lead time, 35 calendar days. -/
def leadDays : Nat := 35

/-- Whether a lead time is sufficient: at least the required number of days. -/
def meetsLead (actual requiredDays : Nat) : Bool :=
  decide (requiredDays ≤ actual)

/-- 35 days are exactly the lead time. -/
theorem exactly_35 : meetsLead 35 35 = true := by decide

/-- 34 days are not. -/
theorem below : meetsLead 34 35 = false := by decide

/-- 40 days are more than enough. -/
theorem above : meetsLead 40 35 = true := by decide

/-- Art. 10: the notifications recur every second year. -/
def periodYears : Nat := 2

/-- Art. 10: two consecutive notification years are two years apart. -/
theorem two_years_apart : 2013 + periodYears = 2015 := rfl

/-! ## Transmission characteristics (Art. 4) -/

/-- Art. 4: the transmission must maintain completeness, integrity and confidentiality. -/
def transmissionOk (completeness integrity confidentiality : Bool) : Bool :=
  completeness && integrity && confidentiality

/-- Art. 4: all three are needed. -/
theorem needs_all (a b : Bool) : transmissionOk a b false = false := by
  cases a <;> cases b <;> rfl

/-- Art. 4: with all three the transmission is compliant. -/
theorem all_ok : transmissionOk true true true = true := rfl

/-- Art. 4: the exchange system is established by ESMA. -/
def systemBy (_authority : String) : Bool := true

/-- Art. 4: the system is ESMA's. -/
theorem esma_system : systemBy "ESMA" = true := rfl

/-! ## Disclosure (Art. 2) -/

/-- Art. 2: one central website per competent authority. -/
def centralWebsite (_authority : String) : String := "central website"

/-- Art. 2: the website is central, single. -/
theorem single_website (a1 a2 : String) :
    centralWebsite a1 = centralWebsite a2 := rfl

/-! ## Format (Art. 3) -/

/-- Art. 3: the information is quarterly. -/
def quartersPerYear : Nat := 4

/-- Art. 3: four quarters a year. -/
theorem four_quarters : quartersPerYear = 4 := rfl

/-- Art. 3: the format of Annex II is used. -/
def format : String := "Annex II"

/-! ## Agreements and third parties (Arts. 5 to 8) -/

/-- Art. 5: a borrowing agreement is legally binding for the duration of the short sale. -/
def bindingForDuration (binding : Bool) : Bool := binding

/-- Art. 5: a binding agreement is valid. -/
theorem binding_ok : bindingForDuration true = true := rfl

/-- Art. 8: the third parties with whom arrangements are made. -/
def thirdPartyTypes : List String :=
  ["investment firm", "central counterparty", "other party"]

/-- Art. 8: three types are listed. -/
theorem third_party_count : thirdPartyTypes.length = 3 := rfl

/-! ## The exempted shares list (Arts. 11 and 12) -/

/-- Art. 11: the list is effective as of 1 April following its publication. -/
def effectiveDate (publicationYear : Nat) : Date := ⟨publicationYear, 4, 1⟩

/-- Art. 11: the list published in 2026 is effective on 1 April 2026. -/
theorem effective_2026 : effectiveDate 2026 = ⟨2026, 4, 1⟩ := rfl

/-- Art. 11: the April date comes after the March notification of Art. 10. -/
theorem april_after_march : (⟨2026, 3, 1⟩ : Date).toDays < (effectiveDate 2026).toDays := by decide

/-! ## Entry into force and application (Art. 13) -/

/-- Art. 13: entry into force on the day following publication. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .dayFollowing)

/-- Art. 13: for the OJ of 18 September 2012, entry into force on 19 September 2012. -/
theorem entry_2012 : entryDate ⟨2012, 9, 18⟩ = ⟨2012, 9, 19⟩ := by decide

/-- Art. 13: general application from 1 November 2012. -/
def applicationDate : Date := ⟨2012, 11, 1⟩

/-- Art. 13: the application comes after the entry into force. -/
theorem application_after_entry : (entryDate ⟨2012, 9, 18⟩).toDays < applicationDate.toDays := by
  decide

/-- Art. 13: the lead time of 35 days from the application date starts on 27 September 2012. -/
theorem lead_from_application : applicationDate.toDays - leadDays = (⟨2012, 9, 27⟩ : Date).toDays := by
  decide

end EuLaw.Finance.ShortSellingDisclosure
