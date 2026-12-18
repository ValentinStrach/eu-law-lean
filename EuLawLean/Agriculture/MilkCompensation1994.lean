import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Compensation to milk producers for the reduction of reference quantities:
Council Regulation (EC) No 777/94

Source: Council Regulation (EC) No 777/94 of 29 March 1994 derogating from Regulation
(EEC) No 1637/91 as regards the payment of compensation to milk producers for the
reduction of reference quantities, OJ L 91, 8.4.1994, p. 8, ELI
<http://data.europa.eu/eli/reg/1994/777/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: notwithstanding Art. 2(5) of Regulation 1637/91, the Member States may use the
  remaining amounts to pay compensation, the maximum covered by Community financing being
  ECU 10 per 100 kilograms per year; the freed quantities are re-allocated to the producers
  of Art. 1 of Regulation 1637/91, unless they elect the compensation originally provided
  for in Art. 2(5).
* Art. 2: entry into force on the seventh day following publication: published on
  8 April 1994, in force on 15 April 1994.

Assumptions: amounts in cents of ECU. Not modelled: the milk quota scheme of Regulations
1637/91 and 3950/92.
-/

namespace EuLaw.Agriculture.MilkCompensation1994

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The compensation cap (Art. 1) -/

/-- The maximum Community-financed compensation, ECU 10 per 100 kg per year. -/
def maxEcuPer100Kg : Nat := 10

/-- The same per kg, in cents (ECU 0,10). -/
def perKgCents : Nat := 10

/-- Ten cents per kg is ECU 10 per 100 kg. -/
theorem cap_consistent : perKgCents * 100 = maxEcuPer100Kg * 100 := rfl

/-- The cap applies per year. -/
def perYear : Bool := true

/-- As stated. -/
theorem yearly : perYear = true := rfl

/-! ## The treatment of the freed quantities (Art. 1) -/

/-- The two possible treatments of the freed quantities. -/
inductive Treatment where
  | reallocation
  | compensation
  deriving DecidableEq, Repr

/-- The producers may elect the compensation instead of the re-allocation. -/
def treatment (electsCompensation : Bool) : Treatment :=
  if electsCompensation then .compensation else .reallocation

/-- Without an election, re-allocation. -/
theorem default_reallocation : treatment false = .reallocation := rfl

/-- With it, compensation. -/
theorem elected_compensation : treatment true = .compensation := rfl

/-- The two treatments are exclusive. -/
theorem treatments_differ : treatment true ≠ treatment false := by decide

/-- The compensation offered by the derogation, against the one originally provided for.
    -/
def scheme (elects : Bool) : String :=
  if elects then "compensation of this Regulation" else "compensation of Article 2(5)"

/-- Without election, the original scheme. -/
theorem original_scheme : scheme false = "compensation of Article 2(5)" := rfl

/-- With election, the derogating scheme. -/
theorem new_scheme : scheme true = "compensation of this Regulation" := rfl

/-! ## Entry into force (Art. 2) -/

/-- Published on 8 April 1994 (OJ L 91). -/
def publishedOn : Date := ⟨1994, 4, 8⟩

/-- Art. 2: entry on the seventh day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some (.nthDayFollowing 7))

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 15 April 1994. -/
theorem inForceOn_eq : inForceOn = ⟨1994, 4, 15⟩ := by decide

/-- After publication. -/
theorem after_publication : publishedOn.toDays < inForceOn.toDays := by decide

end EuLaw.Agriculture.MilkCompensation1994
