import EuLawLean.Tax.OldIndirect

/-!
# Older indirect tax directives: worked examples

1. Status of the seven acts on 10 December 2026.
2. Directive 68/221: the Art. 7 flat-rate estimate and the Art. 8 rounding.
3. Greek VAT deadlines (83/648, 86/247), the Danish derogation (77/82) and the 91/680 dates.
4. Thirteenth Directive: a third-country company attending a trade fair in a Member State that
   requires reciprocity and a tax representative, with a six-month time limit (30 June) and an
   EUR 50 minimum (a hypothetical but typical national choice), claiming 2025 VAT.
5. Directive 2008/7: a hypothetical Member State that charged capital duty at 1 % on
   1 January 2006, lowered it to 0.6 %, and the effect of the ratchet; share exchanges, fees.
-/

namespace EuLaw.Tax.OldIndirect.Tests

open EuLaw.Time EuLaw.Tax.OldIndirect

/-! ## 1. Status -/

#guard Act.dir86_560.statusOn today == .inForce
#guard Act.dir2008_7.statusOn today == .inForce
#guard Act.dir91_680.statusOn today == .spent
#guard Act.dir91_680.statusOn ⟨2006, 12, 31⟩ == .inForce
#guard Act.dir68_221.statusOn today == .spent
#guard Act.dir77_82.statusOn ⟨1977, 12, 31⟩ == .inForce

/-! ## 2. Directive 68/221 -/

#guard flatFraction 6500 == 100
#guard flatFraction 6499 == 75
#guard flatFraction 3500 == 50
#guard flatFraction 3499 == 30
-- standard rate 11 %, 55 % standard-rated factors: 75 % of 11 % = 8.25 %, below the full 9 %
#guard flatRateEstimate 1100 5500 900 == 825
-- the full calculation caps the estimate (Art. 7(2))
#guard flatRateEstimate 1100 7000 900 == 900
-- Art. 8 rounding: 7.24 -> 7, 7.25 -> 7.5, 7.74 -> 7.5, 7.75 -> 8
#guard roundHalfPoint 724 == 700
#guard roundHalfPoint 725 == 750
#guard roundHalfPoint 774 == 750
#guard roundHalfPoint 775 == 800
-- Art. 4(1): 3 % of the selling price
#guard penultimateCountable 3 100 == true
#guard penultimateCountable 2 100 == false
-- Art. 5: 50 % uplift capped by the Art. 4 calculation
#guard upliftedBurden 200 250 == 250
#guard upliftedBurden 200 400 == 300
#guard weightedAverage [(400, 3), (800, 1)] == 500
#guard averageRatesPossible ⟨1998, 1, 1⟩ && !averageRatesPossible ⟨1999, 5, 1⟩

/-! ## 3. Deadlines -/

#guard greekVatDeadline ⟨1983, 1, 1⟩ == ⟨1984, 1, 1⟩
#guard greekVatDeadline ⟨1985, 6, 1⟩ == ⟨1986, 1, 1⟩
#guard greekVatDeadline ⟨1986, 6, 16⟩ == ⟨1987, 1, 1⟩
#guard dutyFreeAllowed ⟨1999, 6, 30⟩ && !dutyFreeAllowed ⟨1999, 7, 1⟩
#guard frontierExemptionsEffective ⟨1992, 12, 31⟩ && !frontierExemptionsEffective ⟨1993, 1, 1⟩
#guard transitionalApplies (some ⟨2030, 1, 1⟩) ⟨2029, 12, 31⟩
#guard !transitionalApplies (some ⟨2030, 1, 1⟩) ⟨2030, 1, 1⟩
#guard !transitionalApplies none ⟨1992, 12, 31⟩

/-! ## 4. Thirteenth Directive -/

/-- A Member State using both options, a six-month limit and an EUR 50 minimum. -/
def msOptions : Options :=
  { requireReciprocity := true, requireTaxRepresentative := true, monthsAfterYear := 6,
    minimumCents := 5000 }

/-- A third-country company with no Union establishment that made only reverse-charged
    supplies in the Member State. -/
def exhibitor : Applicant :=
  { establishedInUnion := false, localSupplies := [.reverseCharged], usesSpecialScheme := false,
    reciprocity := true, hasTaxRepresentative := true, proofAndDeclaration := true }

/-- Its 2025 invoices: stand rental and hotel (refundable), a business meal the Member State
    excludes (Art. 4(2)), VAT wrongly charged on an exempt supply (Art. 171(3)(a)), and a
    private purchase. -/
def invoices : List Invoice :=
  [ { date := ⟨2025, 3, 10⟩, vat := 190000, use := .deductibleActivity },
    { date := ⟨2025, 3, 12⟩, vat := 21000, use := .deductibleActivity },
    { date := ⟨2025, 3, 12⟩, vat := 5000, use := .deductibleActivity, excludedByMemberState := true },
    { date := ⟨2025, 3, 13⟩, vat := 3000, use := .deductibleActivity, incorrectlyInvoiced := true },
    { date := ⟨2025, 3, 14⟩, vat := 1500, use := .nonBusiness } ]

#guard totalVat invoices == 220500
#guard decideRefund msOptions exhibitor 2025 ⟨2026, 6, 30⟩ invoices == .refund 211000
-- the six-month limit ends on 30 June
#guard decideRefund msOptions exhibitor 2025 ⟨2026, 7, 1⟩ invoices == .refused .late
-- reciprocity required and not granted
#guard decideRefund msOptions { exhibitor with reciprocity := false } 2025 ⟨2026, 5, 1⟩ invoices
  == .refused .noReciprocity
-- the same company under the non-Union scheme: reciprocity, tax representative and the
-- national exclusion no longer apply (Art. 368 of 2006/112)
/-- The exhibitor selling under the non-Union scheme, without reciprocity or representative. -/
def schemeUser : Applicant :=
  { establishedInUnion := false, localSupplies := [.specialScheme], usesSpecialScheme := true,
    reciprocity := false, hasTaxRepresentative := false, proofAndDeclaration := true }

#guard decideRefund msOptions schemeUser 2025 ⟨2026, 5, 1⟩ invoices == .refund 216000
-- an ordinary local supply makes the company "established" for the Directive
#guard decideRefund msOptions { exhibitor with localSupplies := [.other] } 2025 ⟨2026, 5, 1⟩
  invoices == .refused .established
#guard decideRefund msOptions { exhibitor with establishedInUnion := true } 2025 ⟨2026, 5, 1⟩
  invoices == .refused .established
-- below the EUR 50 minimum
#guard decideRefund msOptions exhibitor 2025 ⟨2026, 5, 1⟩
  [{ date := ⟨2025, 3, 10⟩, vat := 4000, use := .deductibleActivity }] == .refused .belowMinimum
-- Art. 5(1): VAT invoiced in 1987 is outside the Directive
#guard !({ date := ⟨1987, 12, 31⟩, vat := 100, use := .deductibleActivity } : Invoice).refundable exhibitor
-- Art. 3(2): six months and EUR 50 are not more favourable than 2008/9; ten months is
#guard notMoreFavourable msOptions
#guard !notMoreFavourable { msOptions with monthsAfterYear := 10 }
#guard !notMoreFavourable { msOptions with minimumCents := 2500 }

/-! ## 5. Directive 2008/7 -/

/-- Charged 1 % on 1 January 2006, then lowered to 0.6 %. -/
def regime : CapitalDutyRegime := { chargedOn2006 := true, rateOn2006 := 100, ratesSince := [60] }

#guard regime.maxRate == 60
-- trying to go back to 0.8 %: the ceiling stays at 0.6 % (Art. 8(2))
#guard ({ regime with ratesSince := [60, 80] } : CapitalDutyRegime).maxRate == 60
-- discontinued, then reintroduced: not allowed (Art. 7(2))
#guard ({ regime with ratesSince := [60, 0, 50] } : CapitalDutyRegime).maxRate == 0
-- a Member State with 2 % on 1 January 2006 is still capped at 1 % (Art. 8(3))
#guard ({ chargedOn2006 := true, rateOn2006 := 200, ratesSince := [] } : CapitalDutyRegime).maxRate == 100

def localSeat : Seat := { managementHere := true, managementInThird := false, officeHere := true }
def foreignSeat : Seat := { managementHere := false, managementInThird := false, officeHere := false }

#guard mayTax regime .annexI localSeat false (.contribution .formation)
#guard !mayTax regime .annexI foreignSeat false (.contribution .formation)
-- Art. 13 exemption granted: no capital duty
#guard !mayTax regime .annexI localSeat true (.contribution .capitalIncrease)
-- Art. 7(3): capitalisation of reserves after the Member State stopped charging it
#guard !mayTax { regime with droppedOptional := true } .annexI localSeat false
  (.contribution .capitalisation)
-- Art. 10(3): management in a third country, registered office here
#guard mayTax regime .listed { managementHere := false, managementInThird := true, officeHere := true }
  false (.contribution .capitalIncrease)
-- Art. 9: deemed capital companies may be left out of capital duty, but stay protected by Art. 5
#guard !mayTax { regime with art9Option := true } .otherForProfit localSeat false
  (.contribution .formation)
#guard !mayTax regime .otherForProfit localSeat false .registration
#guard !mayTax regime .annexI localSeat false .issueOfSecurities
#guard mayTax regime .annexI localSeat false .transferOfSecurities
#guard mayTax regime .annexI localSeat false .transferOfBusinessOrLand
#guard mayTax regime .annexI localSeat false (.feeOrDue 150 200)
#guard !mayTax regime .annexI localSeat false (.feeOrDue 2000 200)

-- duty on a EUR 1 000 000 formation: assets 1 200 000, liabilities 150 000, expenses 50 000
def formationFacts : BasisFacts :=
  { assets := 1200000, liabilities := 150000, expenses := 50000, nominalShares := 500000,
    nominal := 0, services := 0 }
#guard basis .formation formationFacts == 1000000
#guard capitalDuty regime 100 (basis .formation formationFacts) == 6000
-- Art. 11(6): never below the nominal value of the shares
#guard basis .formation { formationFacts with assets := 300000 } == 500000
-- Art. 12(3): restoring capital lost within four years
#guard basis .capitalIncrease { formationFacts with lossRestoration := 400000 } == 600000
#guard withinFourYears ⟨2022, 3, 1⟩ ⟨2026, 3, 1⟩ && !withinFourYears ⟨2022, 3, 1⟩ ⟨2026, 3, 2⟩

-- Art. 4(1)(b): 40 % then 51 % of the voting rights
#guard !shareExchangeRestructuring true 4000
#guard shareExchangeRestructuring true 5100
#guard !shareExchangeRestructuring false 10000

#guard art62Compliant 100 100 && !art62Compliant 120 100

end EuLaw.Tax.OldIndirect.Tests
