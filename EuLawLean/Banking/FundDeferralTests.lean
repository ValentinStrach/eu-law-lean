import EuLawLean.Banking.FundDeferral

/-! Payment, liquidity, reporting and renewal cases for Delegated Regulation 2017/747. -/

namespace EuLaw.Banking.FundDeferral.Tests

open EuLaw.Time

-- Art. 9. Use publication, not signature.
#guard entry == ⟨2017, 5, 19⟩

-- Arts. 7(3), 8(4). The February 2026 monthly deadline is a Sunday.
#guard capitalReport [] 2026 0 == ⟨2026, 5, 12⟩
#guard capitalReport [] 2026 1 == ⟨2026, 8, 11⟩
#guard capitalReport [⟨2026, 11, 11⟩] 2026 2 == ⟨2026, 11, 12⟩
#guard capitalReport [] 2026 3 == ⟨2027, 2, 11⟩
#guard liquidityReport [] ⟨2026, 1, 31⟩ == ⟨2026, 2, 16⟩
#guard liquidityReport [⟨2026, 2, 16⟩] ⟨2026, 1, 31⟩ == ⟨2026, 2, 17⟩

-- Art. 7(2). The same calculations scale from cents to millions of cents.
private def capital : CapitalTest := ⟨110, 100⟩
#guard capital.remaining 10 == 100
#guard !capital.below 10
#guard capital.below 11
#guard capital.remaining 120 == -10

-- Art. 8. Recalculate both inflow caps after booking the gross payment.
private def ordinary : Liquidity := { buffer := 35, outflows := 100, ordinary := 100 }
#guard ordinary.net60 0 == 25 * 60
#guard ordinary.net60 20 == 30 * 60
#guard !ordinary.below 20 10000 false
#guard !{ ordinary with buffer := 30 }.below 20 10000 false
#guard { ordinary with buffer := 29 }.below 20 10000 false
#guard !{ ordinary with buffer := 29 }.below 20 10000 true
#guard { ordinary with exempt := 130 }.net60 20 == 0
#guard { ordinary with higherCap := 150 }.net60 20 == 12 * 60
-- After 20 exempt, 45 at the higher cap consume 50 of the remaining 100
-- of capacity. The ordinary cap is then 37.5 and the net amount is 17.5.
#guard { ordinary with exempt := 20, higherCap := 45 }.net60 20 == 1050
#guard { ordinary with higherCap := 1 }.net60 0 == 1490
#guard lcrFloor ⟨2017, 6, 1⟩ 7500 == 8000
#guard lcrFloor ⟨2017, 6, 1⟩ 9000 == 9000
#guard lcrFloor ⟨2017, 6, 1⟩ 11000 == 10000
#guard lcrFloor ⟨2018, 1, 1⟩ 8000 == 10000
#guard !{ ordinary with buffer := 24 }.below 20 8000 false

-- Art. 6(4). Three alternative, institution-level grounds. A payment must
-- cause the projected risk, even in a financially stressed institution.
private def due : Date := ⟨2026, 8, 31⟩
private def endOfTerm : Date := ⟨2027, 2, 28⟩
private def solvency : Projection := {
  onDate := due, capital := [capital], liquidity := ordinary
  capitalRiskCausedByPayment := true, lcrRiskCausedByPayment := false }
private def lcr : Projection := {
  solvency with capitalRiskCausedByPayment := false, lcrRiskCausedByPayment := true
                liquidity := { ordinary with buffer := 28 } }
#guard solvency.ground due 20
#guard !solvency.ground due 10
#guard !{ solvency with capitalRiskCausedByPayment := false }.ground due 20
#guard { solvency with onDate := endOfTerm }.ground due 20
#guard !{ solvency with onDate := ⟨2027, 3, 1⟩ }.ground due 20
#guard !{ solvency with onDate := ⟨2026, 8, 30⟩ }.ground due 20
#guard lcr.ground due 20
#guard !{ lcr with permittedStressUse := true }.ground due 20
#guard { lcr with permittedStressUse := true, specificBreachFromOutflow := true }.ground due 20
-- The same one-off outflow cannot be booked again in January.
#guard !{ lcr with onDate := ⟨2027, 1, 10⟩ }.ground due 20
#guard { lcr with onDate := ⟨2027, 1, 10⟩, liquidity := { ordinary with buffer := 22 } }.ground due 20

-- Art. 6(1)-(3). Each horizon includes the corresponding remittance.
private def review : Review := {
  nextCapital := capitalReport [] 2026 2, nextLiquidity := liquidityReport [] due
  capitalThrough := ⟨2026, 11, 11⟩, liquidityThrough := ⟨2026, 9, 15⟩
  allAuthorityInformationUsed := true, institutionAssessed := true }
#guard review.complete due
#guard !{ review with nextCapital := ⟨2025, 11, 11⟩ }.complete due
#guard !{ review with nextLiquidity := ⟨2026, 8, 17⟩ }.complete due
#guard !{ review with capitalThrough := ⟨2026, 11, 10⟩ }.complete due
#guard !{ review with liquidityThrough := ⟨2026, 9, 14⟩ }.complete due
#guard !{ review with allAuthorityInformationUsed := false }.complete due
#guard !{ review with institutionAssessed := false }.complete due
#guard !{ review with groupMember := true, groupLiquidityAssessed := true }.complete due
#guard !{ review with groupMember := true, groupSolvencyAssessed := true }.complete due
#guard { review with
  groupMember := true, groupSolvencyAssessed := true, groupLiquidityAssessed := true }.complete due

private def ownInitiative : Procedure := ⟨false, true, false, false⟩
private def request : Procedure := ⟨false, true, true, true⟩
#guard ownInitiative.ready
#guard request.ready
#guard !{ request with requestedInformationGiven := false }.ready
#guard !{ request with nationalAuthorityConsulted := false }.ready
#guard { request with nationalAuthorityConsulted := false, nationalProposal := true }.ready

-- Arts. 2, 6. Only ten of twenty can safely be paid now. The end of the
-- six-month term falls on a Sunday. It does not roll forward to Monday.
private def relief : Decision := {
  startDate := due, endDate := endOfTerm, necessaryUntil := endOfTerm
  outstanding := 20, deferred := 10, safeImmediatePayment := 10
  procedure := ownInitiative, review, likelyEffects := [solvency]
  protectionNecessary := true }
#guard relief.compliant
#guard relief.payNow == 10
#guard !{ relief with deferred := 1 }.compliant
#guard !{ relief with deferred := 0 }.compliant
#guard !{ relief with deferred := 21 }.compliant
#guard { relief with deferred := 20, safeImmediatePayment := 0 }.compliant
#guard { relief with deferred := 20 }.payNow == 0
#guard !{ relief with protectionNecessary := false }.compliant
#guard !{ relief with likelyEffects := [] }.compliant
#guard !{ relief with necessaryUntil := ⟨2027, 2, 27⟩ }.compliant
#guard !{ relief with endDate := ⟨2027, 3, 1⟩, necessaryUntil := ⟨2027, 4, 1⟩ }.compliant
#guard !{ relief with endDate := due }.compliant
#guard !{ relief with renewal := true }.compliant
#guard { relief with procedure := request, renewal := true }.compliant
#guard !{ relief with procedure := request, renewal := true, likelyEffects := [] }.compliant
#guard relief.followUp ⟨2026, 12, 1⟩ false == .monitor
#guard relief.followUp ⟨2026, 12, 1⟩ true == .payBalance
#guard relief.followUp endOfTerm false == .freshDecisionNeeded
#guard relief.followUp endOfTerm true == .payBalance

end EuLaw.Banking.FundDeferral.Tests
