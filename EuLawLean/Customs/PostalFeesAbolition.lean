import EuLawLean.Time.Calendar

/-!
# Abolition of postal fees for customs presentation:
Council Regulation (EEC) No 1797/86

Source: Council Regulation (EEC) No 1797/86 of 9 June 1986 abolishing certain postal fees
for customs presentation, OJ L 157, 12.6.1986, p. 1, ELI
<http://data.europa.eu/eli/reg/1986/1797/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: no postal fee is levied for the presentation to customs of consignments of goods
  sent from a Member State and fulfilling the conditions of Arts. 9 and 10 of the Treaty.
* Art. 2: by derogation, Spain and Portugal may keep their third-country postal fee
  provisions for intra-Community trade as long as customs duties are levied in
  connection with such trade.
* Art. 3: entry into force on 1 January 1988.

Assumptions: fees in cents. Not modelled: the postal procedures of the Member States.
-/

namespace EuLaw.Customs.PostalFeesAbolition

open EuLaw.Time

/-! ## Abolition (Art. 1) -/

/-- The postal fee for a consignment: none when it comes from a Member State and meets the
    Treaty conditions, the normal fee otherwise (Art. 1). -/
def postalFee (fromMemberState conditions910Met : Bool) (normalFee : Nat) : Nat :=
  if fromMemberState && conditions910Met then 0 else normalFee

/-- The fee is abolished for an intra-Community consignment meeting the conditions. -/
theorem abolished (fee : Nat) : postalFee true true fee = 0 := rfl

/-- It stays for a third-country consignment. -/
theorem keptThirdCountry (c : Bool) (fee : Nat) : postalFee false c fee = fee := by
  cases c <;> rfl

/-- It stays when the Treaty conditions are not met. -/
theorem keptNoConditions (f : Bool) (fee : Nat) : postalFee f false fee = fee := by
  cases f <;> rfl

/-- Arts. 9 and 10 of the Treaty: the goods are in free circulation once the conditions are
    met. -/
def inFreeCirculation (conditions910Met : Bool) : Bool :=
  conditions910Met

/-- In free circulation with the conditions. -/
theorem circulation_met : inFreeCirculation true = true := rfl

/-- Not otherwise. -/
theorem circulation_not : inFreeCirculation false = false := rfl

/-! ## The Spain and Portugal derogation (Art. 2) -/

/-- The derogation applies only to Spain or Portugal, and only while customs duties are
    levied. -/
def derogation (spainOrPortugal dutiesLevied : Bool) : Bool :=
  spainOrPortugal && dutiesLevied

/-- Both conditions give the derogation. -/
theorem derogation_all : derogation true true = true := rfl

/-- No derogation for another Member State. -/
theorem no_derogation_other (d : Bool) : derogation false d = false := rfl

/-- None without customs duties. -/
theorem no_derogation_without_duties (s : Bool) : derogation s false = false := by
  cases s <;> rfl

/-! ## Entry into force (Art. 3) -/

/-- Adopted on 9 June 1986. -/
def adoptedOn : Date := ⟨1986, 6, 9⟩

/-- Published on 12 June 1986 (OJ L 157). -/
def publishedOn : Date := ⟨1986, 6, 12⟩

/-- Art. 3: in force on 1 January 1988. -/
def inForceOn : Date := ⟨1988, 1, 1⟩

/-- The publication follows the adoption. -/
theorem published_after_adoption : adoptedOn.toDays < publishedOn.toDays := by decide

/-- The entry follows the publication. -/
theorem entry_after_publication : publishedOn.toDays < inForceOn.toDays := by decide

/-- The entry is more than a year after the adoption. -/
theorem entry_over_a_year : 365 < inForceOn.toDays - adoptedOn.toDays := by decide

end EuLaw.Customs.PostalFeesAbolition
