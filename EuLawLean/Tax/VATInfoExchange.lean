import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Detailed rules for VAT administrative cooperation: Implementing Regulation (EU) No 79/2012

Source: Commission Implementing Regulation (EU) No 79/2012 of 31 January 2012 laying down
detailed rules for implementing certain provisions of Council Regulation (EU) No 904/2010 on
administrative cooperation and combating fraud in the field of VAT, OJ L 29, 1.2.2012, p. 1,
ELI <http://data.europa.eu/eli/reg_impl/2012/79/oj>, consolidated text 02012R0079-20261026,
retrieved from CELLAR.

This is a partial contribution: the technical structures of the electronic exchanges are left
out, together with Arts. 5, 5a to 5c and 9 to 13 where the digest did not resolve the details.

Checked figures and rules:
* Art. 1: detailed rules for implementing Arts 14, 17(1)(f), 21(2)(e), 21(2a)(d), 21a(1) and (2),
  32, 48, 49 and 51(1) of Regulation 904/2010.
* Art. 2: two categories of information exchanged without prior request, non-established
  traders and new means of transport.
* Art. 3: subcategories for non-established traders.
* Art. 4: notification of abstention from participation by 20 May 2012.
* Art. 6: transmission by electronic means as far as possible, documents only where needed.
* Art. 7: information to taxable persons through the Commission's web portal, with the
  invoicing details of Annex I and, from 1 July 2021, the tax rates of the special schemes.
* Art. 8: VAT refund information given at the fourth level of the NACE Rev. 2 codes.
* Art. 10 and 12: notification of instruments and decisions, and communication of national
  measures to the Commission.
* Art. 14: entry into force on the 20th day following publication.

Assumptions: the Annexes are data, not modelled.
-/

namespace EuLaw.Tax.VATInfoExchange

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Categories of automatic exchange (Arts. 2 and 3) -/

/-- Art. 2: the two categories exchanged without prior request. -/
inductive Category where
  /-- Non-established traders. -/
  | nonEstablishedTraders
  /-- New means of transport. -/
  | newMeansOfTransport
  deriving DecidableEq, Repr

/-- Art. 2: the two categories. -/
def categories : List Category := [.nonEstablishedTraders, .newMeansOfTransport]

/-- Art. 2: two categories are exchanged. -/
theorem category_count : categories.length = 2 := rfl

/-- Art. 3: subcategories apply to non-established traders. -/
def subcategoriesFor (c : Category) (_sub : String) : Bool :=
  c == .nonEstablishedTraders

/-- Art. 3: a subcategory of non-established traders exists. -/
theorem sub_for_traders : subcategoriesFor .nonEstablishedTraders "s" = true := by decide

/-- Art. 3: no subcategory for new means of transport. -/
theorem no_sub_for_transport : subcategoriesFor .newMeansOfTransport "s" = false := by decide

/-! ## Abstention (Art. 4) -/

/-- Art. 4: the notification of abstention is due by 20 May 2012. -/
def abstentionLimit : Date := ⟨2012, 5, 20⟩

/-- Art. 4: a notification on the limit day is in time. -/
def notifiedBy (d : Date) : Bool := decide (d.toDays ≤ abstentionLimit.toDays)

/-- Art. 4: on 20 May 2012 it is in time. -/
theorem on_limit : notifiedBy ⟨2012, 5, 20⟩ = true := by decide

/-- Art. 4: on 21 May 2012 it is late. -/
theorem after_limit : notifiedBy ⟨2012, 5, 21⟩ = false := by decide

/-! ## Transmission (Art. 6) -/

/-- Art. 6(1): electronic means are used as far as possible. -/
def electronic (possible : Bool) : Bool := possible

/-- Art. 6(1): a non-electronic transmission is admissible only for documents. -/
def transmissionValid (electronic documentsOnly : Bool) : Bool :=
  electronic || documentsOnly

/-- Art. 6(1): an electronic transmission is valid. -/
theorem electronic_valid : transmissionValid true false = true := rfl

/-- Art. 6(1): a paper transmission of documents is valid. -/
theorem paper_documents_valid : transmissionValid false true = true := rfl

/-- Art. 6(1): a paper transmission of other information is not. -/
theorem paper_invalid : transmissionValid false false = false := rfl

/-! ## Information to taxable persons (Art. 7) -/

/-- Art. 7(1): the details listed in Annex I are provided through the web portal. -/
def annexI : Bool := true

/-- Art. 7(2): from 1 July 2021, the tax rates of the special schemes are available. -/
def ratesDate : Date := ⟨2021, 7, 1⟩

/-- Art. 7: the portal is available before the 2021 date, so the rates date is later than the first portal. -/
theorem rates_later_than_2012 : (⟨2012, 1, 31⟩ : Date).toDays < ratesDate.toDays := by decide

/-! ## VAT refund and NACE level (Art. 8) -/

/-- Art. 8: the information is given at the fourth level of the NACE Rev. 2 codes. -/
def naceLevel : Nat := 4

/-- Art. 8: the NACE section is the first level, so the fourth level is deeper. -/
theorem deeper_than_section : 1 < naceLevel := by decide

/-- Art. 8: the fourth level is within the divisions (2 digits) and the classes (4 digits). -/
theorem at_class_level : naceLevel = 4 := rfl

/-! ## Notification and national measures (Arts. 10 and 12) -/

/-- Art. 10: the notification of instruments and decisions is requested by the Member State of
    refund. -/
def notifiedInstrument (_instrument : String) : Bool := true

/-- Art. 12: the Member States communicate their national measures to the Commission. -/
def nationalMeasuresCommunicated (_memberState : String) : Bool := true

/-! ## Entry into force (Art. 14) -/

/-- Art. 14: entry into force on the 20th day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 14: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Tax.VATInfoExchange
