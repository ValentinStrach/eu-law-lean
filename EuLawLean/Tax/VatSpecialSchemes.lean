import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Detailed rules of the VAT special schemes: Commission Implementing Regulation (EU)
2020/194

Source: Commission Implementing Regulation (EU) 2020/194 of 12 February 2020 laying down
detailed rules for the application of Council Regulation (EU) No 904/2010 as regards the
special schemes for taxable persons, OJ L 40, 13.2.2020, p. 114, ELI
<http://data.europa.eu/eli/reg_impl/2020/194/oj>, consolidated version
02020R0194-20210701 (Regulations 2020/1318 and 2021/965), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the definitions, among them the three special schemes: non-Union, Union and
  import (Articles 358a and following of Directive 2006/112/EC).
* Art. 2: the functionalities of the electronic interface in the Member State of
  identification, for the registration and the submission of VAT returns by the taxable
  person or an intermediary acting on his behalf.
* Art. 3: the identification information transmitted through the CCN/CSI network.
* Art. 4: the submission of the VAT returns, with the details required.
* Art. 5: the transmission of the return information through the CCN/CSI network.
* Art. 6: a unique reference number per VAT return.
* Art. 6a: exchange of the records held by taxable persons or intermediaries at the
  request of the Member State of consumption, with five elements in the request
  (including the tax periods covered and the type of records).
* Art. 6b and Art. 6c: further exchanges of records.
* Art. 7: repeal of Regulation 815/2012 with effect from 1 July 2021, with transitional provisions for earlier returns and corrections.
* Art. 8: entry into force on the twentieth day following publication (OJ of
  13 February 2020, so 4 March 2020); application from 1 July 2021.

Assumptions: none. Not modelled: the XML message structure of the Annexes.
-/

namespace EuLaw.Tax.VatSpecialSchemes

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Schemes and actors (Art. 1) -/

/-- Art. 1: the three special schemes. -/
inductive Scheme where
  /-- The non-Union scheme for services of taxable persons not established in the Union. -/
  | nonUnion
  /-- The Union scheme for intra-Union supplies. -/
  | union
  /-- The import scheme (IOSS). -/
  | importScheme
  deriving DecidableEq, Repr

/-- Art. 1: three schemes. -/
def schemes : List Scheme := [.nonUnion, .union, .importScheme]

/-- Art. 1: three schemes. -/
theorem scheme_count : schemes.length = 3 := rfl

/-- Art. 2: the interfaces are used by the taxable person or an intermediary. -/
inductive Payer where
  | taxablePerson
  | intermediary
  deriving DecidableEq, Repr

/-- Art. 2: two kinds of payer. -/
def payers : List Payer := [.taxablePerson, .intermediary]

/-- Art. 2: two. -/
theorem payer_count : payers.length = 2 := rfl

/-- Art. 2: the two Member State roles in a return. -/
def memberStateRoles : List String := ["identification", "consumption"]

/-- Art. 7 and Art. 8: the application date of the consolidated rules. -/
def applicationDate : Date := ⟨2021, 7, 1⟩

/-! ## Unique references (Art. 6) -/

/-- Art. 6: each VAT return has a unique reference number. -/
def referencesDistinct (refs : List Nat) : Bool :=
  refs.eraseDups.length == refs.length

/-- Art. 6: three returns with three distinct references. -/
theorem distinct_ok : referencesDistinct [11, 12, 13] = true := by decide

/-- Art. 6: two returns sharing a reference are a breach. -/
theorem repeated_not_ok : referencesDistinct [11, 12, 11] = false := by decide

/-! ## Records exchange (Art. 6a) -/

/-- Art. 6a(1): the elements of a records request from the Member State of
    consumption. -/
def requestElements : List String :=
  ["identification of the taxable person or intermediary", "requesting authority",
   "records concerned", "tax periods covered", "type of records requested"]

/-- Art. 6a(1): five elements. -/
theorem request_element_count : requestElements.length = 5 := rfl

/-- Art. 6a(1): the request is addressed to the Member State of identification. -/
def requestRecipient : String := "Member State of identification"

/-- Art. 6a(2): the records go back from identification to consumption. -/
def recordsDirection : List String := ["identification", "consumption"]

/-- Art. 6a(2): two ends of the exchange. -/
theorem direction_count : recordsDirection.length = 2 := rfl

/-! ## Repeal and dates (Arts. 7 and 8) -/

/-- Art. 7: the repealed Regulation. -/
def repealedRegulation : String := "815/2012"

/-- Art. 7: earlier returns and corrections stay under the old rules. -/
def oldRulesApply (d : Date) : Bool := decide (d.toDays < applicationDate.toDays)

/-- Art. 7: a return of 30 June 2021 follows the old rules. -/
theorem old_return : oldRulesApply ⟨2021, 6, 30⟩ = true := by decide

/-- Art. 7: a return of 1 July 2021 does not. -/
theorem new_return : oldRulesApply ⟨2021, 7, 1⟩ = false := by decide

/-- Art. 8: publication in the Official Journal on 13 February 2020. -/
def published : Date := ⟨2020, 2, 13⟩

/-- Art. 8: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 8: the Regulation entered into force on 4 March 2020. -/
theorem entry_eq : entryDate = ⟨2020, 3, 4⟩ := by decide

/-- Art. 8: application was deferred to 1 July 2021, well after entry into
    force. -/
theorem deferred_application : entryDate.toDays < applicationDate.toDays := by decide

/-- Art. 8: the deferral is 484 days. -/
theorem deferral_days : applicationDate.toDays = entryDate.toDays + 484 := by decide

end EuLaw.Tax.VatSpecialSchemes
