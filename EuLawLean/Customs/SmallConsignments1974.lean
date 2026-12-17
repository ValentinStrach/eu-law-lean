import EuLawLean.Time.Calendar

/-!
# Regulation (EEC) No 3301/74: duty-free importation in small consignments

Source: Council Regulation (EEC) No 3301/74 of 19 December 1974 on the duty-free importation of
goods in small consignments of a non-commercial character, OJ L 354, 30.12.1974, p. 1, ELI
<http://data.europa.eu/eli/reg/1974/3301/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31974R3301>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled

* Art. 1(1): the relief from customs duties for small consignments between private persons,
  proved to require all three conditions - non-commercial character, private sender and
  recipient, and the tax relief under Directive 74/651/EEC - each refused on its own.
* Art. 1(2): in exchanges between Member States, the relief extends to amounts chargeable under
  the common agricultural policy, proved to apply only between Member States.
* Art. 2: the date chain - adoption on 19 December 1974, OJ publication on 30 December 1974,
  entry into force on 1 April 1975 - proved strictly ordered.

## Assumptions and readings

* The value thresholds of the relief are in Directive 74/651/EEC (tax relief), cited by the
  Regulation and not modelled here.
-/

namespace EuLaw.Customs.SmallConsignments1974

open EuLaw.Time

/-! ## Art. 1(1): the three conditions -/

/-- The relief applies to a small consignment when it is non-commercial, sent private to
    private, and benefits from the tax relief of Directive 74/651/EEC. -/
def dutyRelieved (nonCommercial privateToPrivate taxRelief : Bool) : Bool :=
  nonCommercial && privateToPrivate && taxRelief

/-- All three: relieved. -/
theorem relieved_when_all : dutyRelieved true true true = true := rfl

/-- A commercial consignment is not relieved. -/
theorem commercial_not_relieved : dutyRelieved false true true = false := rfl

/-- Nor is one between businesses. -/
theorem business_not_relieved : dutyRelieved true false true = false := rfl

/-- Nor is one without the tax relief. -/
theorem no_tax_relief : dutyRelieved true true false = false := rfl

/-! ## Art. 1(2): agricultural amounts -/

/-- The CAP amounts are relieved in exchanges between Member States. -/
def agriculturalAmountsRelieved (intraCommunity : Bool) : Bool :=
  intraCommunity

/-- Between Member States: relieved. -/
theorem intra_relieved : agriculturalAmountsRelieved true = true := rfl

/-- From a third country: not under this provision. -/
theorem extra_not_relieved : agriculturalAmountsRelieved false = false := rfl

/-! ## Art. 2: the dates -/

/-- Adopted on 19 December 1974. -/
def adoptionDate : Date := ⟨1974, 12, 19⟩

/-- Published in OJ L 354 of 30 December 1974. -/
def publicationDate : Date := ⟨1974, 12, 30⟩

/-- Entered into force on 1 April 1975. -/
def entryDate : Date := ⟨1975, 4, 1⟩

/-- Adoption precedes publication. -/
theorem adoption_before_publication : adoptionDate < publicationDate := by decide

/-- Publication precedes entry into force. -/
theorem publication_before_entry : publicationDate < entryDate := by decide

/-- The chain is strict. -/
theorem chain : adoptionDate < publicationDate ∧ publicationDate < entryDate :=
  ⟨by decide, by decide⟩

/-- Ninety-two days between publication and entry into force. -/
theorem gap_days : entryDate.toDays - publicationDate.toDays = 92 := by decide

end EuLaw.Customs.SmallConsignments1974
