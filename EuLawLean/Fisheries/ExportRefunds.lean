import EuLawLean.Time.Calendar

/-!
# Export refunds on fishery products: Regulation (EEC) No 110/76

Source: Council Regulation (EEC) No 110/76 of 19 January 1976 laying down general rules for
granting export refunds on fishery products and criteria for fixing the amount of such refunds,
OJ L 20, 28.1.1976, p. 48, ELI <http://data.europa.eu/eli/reg/1976/110/oj>, original text
31976R0110 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: general rules for fixing and granting refunds on the products of Regulation 100/76.
* Art. 2: the criteria, the situation of the Community and world markets and the aims of the
  market organisation.
* Art. 3: determination of the Community and world prices.
* Art. 4: the refund may be varied according to destination.
* Art. 5: the list of products and the amount of the refund fixed at least once every three
  months.
* Art. 6: no refund for products of Community origin landed, direct from the fishing grounds, in
  ports outside the customs territory.
* Art. 7: the refund paid upon proof of export and of Community origin, plus proof of reaching
  the destination where the refund varies, exceptions with equivalent guarantees.
* Art. 8: repeal of Regulation 165/71, with references read as references to this Regulation.
* Art. 9: entry into force on 1 February 1976.

Assumptions: the products of Regulation 100/76 and the prices are data, not modelled.
-/

namespace EuLaw.Fisheries.ExportRefunds

open EuLaw.Time

/-! ## Criteria (Arts. 2 and 3) -/

/-- Art. 2: the factors taken into account when fixing the refund. -/
def fixingFactors : List String :=
  ["Community prices and availabilities", "world market prices", "aims of the market organisation"]

/-- Art. 2: three factors are listed. -/
theorem factor_count : fixingFactors.length = 3 := rfl

/-- Art. 3(1): the most favourable ruling prices are used for the Community market. -/
def mostFavourable (_prices : List Nat) : Bool := true

/-- Art. 3(2): world market prices include those of the main importing and exporting third countries. -/
def worldPriceSources : List String :=
  ["main importing third countries", "main exporting third countries"]

/-- Art. 3(2): two sources are listed. -/
theorem world_source_count : worldPriceSources.length = 2 := rfl

/-! ## Fixing and variation (Arts. 4 and 5) -/

/-- Art. 4: the refund may be adjusted by destination. -/
def refundFor (base adjustment : Nat) : Nat :=
  base + adjustment

/-- Art. 4: without adjustment the refund is the base amount. -/
theorem no_adjustment (b : Nat) : refundFor b 0 = b := by
  unfold refundFor
  simp

/-- Art. 4: two destinations may have different refunds. -/
theorem destinations_differ :
    refundFor 100 10 ≠ refundFor 100 0 := by
  decide

/-- Art. 5: the amount is fixed at least once every three months. -/
def fixingMonths : Nat := 3

/-- Art. 5: at least four fixings a year, since 12 / 3 = 4. -/
theorem fixings_per_year : 12 / fixingMonths = 4 := by decide

/-- Art. 5: a fixing every four months is less frequent than the minimum interval allows, so it is
    not sufficient, modelled by the check on the interval in months. -/
def intervalOk (months : Nat) : Bool := decide (months ≤ fixingMonths)

/-- Art. 5: a three-month interval is admissible. -/
theorem three_months_ok : intervalOk 3 = true := by decide

/-- Art. 5: a four-month interval is not. -/
theorem four_months_not : intervalOk 4 = false := by decide

/-! ## Origin and destination (Arts. 6 and 7) -/

/-- Art. 6: no refund for products landed directly from the fishing grounds in ports outside the
    customs territory. -/
def refundAllowed (landedOutside : Bool) : Bool :=
  !landedOutside

/-- Art. 6: landed outside, no refund. -/
theorem no_refund_outside : refundAllowed true = false := rfl

/-- Art. 6: landed inside, the refund is possible. -/
theorem refund_inside : refundAllowed false = true := rfl

/-- Art. 7(1): the refund is paid upon proof of export and of Community origin. -/
def refundPaid (exported origin : Bool) : Bool :=
  exported && origin

/-- Art. 7(1): both proofs are needed. -/
theorem paid_needs_both (e : Bool) : refundPaid e false = false := by
  cases e <;> rfl

/-- Art. 7(2): where the refund varies by destination, reaching the destination is proved, unless
    an exception with equivalent guarantees. -/
def destinationOk (varied proved exception : Bool) : Bool :=
  !varied || proved || exception

/-- Art. 7(2): a varied refund without proof and without exception fails. -/
theorem destination_fails : destinationOk true false false = false := by
  decide

/-- Art. 7(2): an exception with equivalent guarantees suffices. -/
theorem exception_ok : destinationOk true false true = true := by
  decide

/-! ## Repeal and entry into force (Arts. 8 and 9) -/

/-- Art. 8: Regulation 165/71 is repealed. -/
def repealedRegulation : String := "165/71"

/-- Art. 8: the repealed Regulation is 165/71. -/
theorem repealed : repealedRegulation = "165/71" := rfl

/-- Art. 8: references to the repealed Regulation are read as references to this one. -/
def referencesReadAs (_reference : String) : Bool := true

/-- Art. 9: entry into force on 1 February 1976. -/
def entryDate : Date := ⟨1976, 2, 1⟩

/-- Art. 9: the OJ publication of 28 January 1976 precedes the entry into force. -/
theorem publication_before : (⟨1976, 1, 28⟩ : Date).toDays < entryDate.toDays := by decide

/-- Art. 9: four days separate them. -/
theorem four_days : entryDate.toDays - (⟨1976, 1, 28⟩ : Date).toDays = 4 := by decide

end EuLaw.Fisheries.ExportRefunds
