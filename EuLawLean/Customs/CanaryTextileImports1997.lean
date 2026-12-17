import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 1087/97: imports into the Canary Islands of textile products

Source: Council Regulation (EC) No 1087/97 of 9 June 1997 authorizing imports into the
Canary Islands of textile and clothing products and certain quota products originating in
China without quantitative restrictions (OJ L 158, 17.6.1997, p. 1), ELI
<http://data.europa.eu/eli/reg/1997/1087/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31997R1087>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 to Art. 5)

* Art. 1: the textile chapters 50 to 63 as a range, proved exact on both sides (49 and 64
  refused) and counted (14 chapters), the products released for import into the Canary
  Islands without quantitative restrictions.
* Art. 2: the measure limited to the domestic market of the Canary Islands, proved to
  exclude a consignment to the rest of the Community.
* Art. 3: the redirection rule: a T5 control copy is required exactly when the goods are
  consigned elsewhere, the three commercial-policy Regulations as data, and the boxes to
  be filled (8 consignee, 104 the Spanish mention, 44 the reference) counted.
* Art. 4: the monthly notification by the 15th of each month for the previous month, with
  the 15th proved in time and the 16th late.
* Art. 5: entry into force on the third day following the 17 June 1997 publication,
  computed to 20 June 1997.

## Assumptions and readings

* The full lists of products are not modelled; the chapter range and the three
  Regulations are.
-/

namespace EuLaw.Customs.CanaryTextileImports1997

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: the textile chapters -/

/-- Art. 1: textile products of Chapters 50 to 63 of the Combined Nomenclature. -/
def inTextileChapters (chapter : Nat) : Bool := decide (50 ≤ chapter && chapter ≤ 63)

theorem chapter_49_refused : inTextileChapters 49 = false := by decide
theorem chapter_50_accepted : inTextileChapters 50 = true := by decide
theorem chapter_63_accepted : inTextileChapters 63 = true := by decide
theorem chapter_64_refused : inTextileChapters 64 = false := by decide

/-- The range spans 14 chapters. -/
theorem chapters_count : 63 - 50 + 1 = 14 := by decide

/-! ## Art. 2: the destination -/

/-- The destination of the imported goods. -/
inductive Destination where
  | canaryDomestic
  | restOfCommunity
  deriving DecidableEq, Repr

/-- Art. 2: the measure applies exclusively to the domestic market of the Canary
Islands. -/
def measureApplies : Destination → Bool
  | .canaryDomestic => true
  | .restOfCommunity => false

theorem domestic_applies : measureApplies .canaryDomestic = true := rfl
theorem elsewhere_not : measureApplies .restOfCommunity = false := rfl

/-! ## Art. 3: redirection -/

/-- Art. 3(2): the T5 control copy accompanies consignments sent elsewhere. -/
def t5Required (consignedOutside : Bool) : Bool := consignedOutside

theorem t5_outside : t5Required true = true := rfl
theorem no_t5_inside : t5Required false = false := rfl

/-- Art. 3(1): the commercial-policy Regulations applied to redirected goods. -/
def redirectedRegulations : List String := ["3030/93", "517/94", "519/94"]

theorem redirectedRegulations_length : redirectedRegulations.length = 3 := rfl
theorem textileRegulation_included : "3030/93" ∈ redirectedRegulations := by decide

/-- Art. 3(4), (5): the particulars of the T5 copy, in box numbers. -/
def t5Boxes : List Nat := [8, 104, 44]

theorem t5Boxes_length : t5Boxes.length = 3 := rfl
theorem consignee_box : 8 ∈ t5Boxes := by decide

/-- Art. 3(3): the T5 copy issues only on the import licence.
-/
def t5Issuable (licencePresented : Bool) : Bool := licencePresented

theorem no_licence_no_t5 : t5Issuable false = false := rfl

/-! ## Art. 4: the monthly notification -/

/-- Art. 4: the notification is due by the 15th of each month. -/
def reportDeadline (year month : Nat) : Date := ⟨year, month, 15⟩

def inTime (deadline d : Date) : Bool := decide (d.toDays ≤ deadline.toDays)

theorem fifteenth_in_time : inTime (reportDeadline 1997 7) ⟨1997, 7, 15⟩ = true := by decide
theorem sixteenth_late : inTime (reportDeadline 1997 7) ⟨1997, 7, 16⟩ = false := by decide

/-! ## Art. 5: entry into force -/

def publication : Date := ⟨1997, 6, 17⟩

/-- Art. 5: entry into force on the third day following publication. -/
def entryOn (d : Date) : Date := periodEndDate [] d (.days 3)

theorem entryIntoForce_eq : entryOn publication = ⟨1997, 6, 20⟩ := by decide

theorem entry_after_publication : publication < entryOn publication := by decide

end EuLaw.Customs.CanaryTextileImports1997
