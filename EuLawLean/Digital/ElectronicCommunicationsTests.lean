import EuLawLean.Digital.ElectronicCommunications

/-!
# Tests for Directive (EU) 2018/1972 (European Electronic Communications Code)

Dates of the Directive are checked against the Official Journal. Holiday lists are empty unless
stated (weekends only); the Christmas list uses 25 December 2026 (a Friday). Providers, prices and
national compensation rules are illustrative round figures.
-/

namespace EuLaw.Digital.ElectronicCommunicationsTests

open EuLaw.Time EuLaw.Digital.ElectronicCommunications

/-! ## Timeline (Arts. 124, 126) -/

-- Published 17 December 2018, in force on the third day following: 20 December 2018.
#guard entryIntoForce = ⟨2018, 12, 20⟩
#guard decide (entryIntoForce < applicationDate)
-- Art. 124(2): Art. 53(2) to (4) applied from entry into force, Art. 54 ten days after application.
#guard art53From = entryIntoForce
#guard decide (applicationDate < art54From)

/-! ## General authorisation (Art. 12) -/

#guard priorRequirementLawful .network .notification
#guard priorRequirementLawful (.service .numberBasedICS) .notification
#guard !priorRequirementLawful (.service .numberIndependentICS) .notification
#guard priorRequirementLawful (.service .numberIndependentICS) .none
#guard !priorRequirementLawful .network .explicitDecision
#guard individualRightPermitted .radioSpectrum && individualRightPermitted .numbering
#guard !individualRightPermitted .other
-- The full Art. 12(4) template is lawful; asking also for, say, a bank guarantee is not.
def fullTemplate : List NotificationItem :=
  [.name, .legalStatus, .address, .website, .contact, .description, .memberStates, .startDate]
#guard notificationContentLawful fullTemplate
#guard !notificationContentLawful (fullTemplate ++ [.other])

/-! ## Procedure time limits (Arts. 48(6), 94(3), 94(4)) -/

-- Complete application received on Monday 2 March 2026: six weeks end on Monday 13 April 2026.
#guard spectrumDecisionDeadline [] ⟨2026, 3, 2⟩ true false = some (Date.toDays ⟨2026, 4, 13⟩)
#guard spectrumDecisionDeadline [] ⟨2026, 3, 2⟩ false false = none
-- Auction with an extended period (Art. 55(7)): eight months to Monday 2 November 2026, plus six
-- weeks, Monday 14 December 2026.
#guard spectrumDecisionDeadline [] ⟨2026, 3, 2⟩ true true = some (Date.toDays ⟨2026, 12, 14⟩)
-- Numbers for specific purposes: three weeks, Monday 23 March 2026.
#guard numberDecisionDeadline [] ⟨2026, 3, 2⟩ true 0 = some (Date.toDays ⟨2026, 3, 23⟩)
-- Exceptional economic value: extension capped at three more weeks, Monday 13 April 2026.
#guard numberDecisionDeadline [] ⟨2026, 3, 2⟩ true 5 = some (Date.toDays ⟨2026, 4, 13⟩)
#guard numberDecisionDeadline [] ⟨2026, 3, 2⟩ true 1 = some (Date.toDays ⟨2026, 3, 30⟩)

/-! ## Duration of spectrum rights (Art. 49) -/

-- A 700 MHz-style auction: 15 years plus a 5-year extension; 20 years without extension.
def wbb15plus5 : SpectrumRight := ⟨true, true, false, 15, 5⟩
def wbb15only : SpectrumRight := ⟨true, true, false, 15, 0⟩
def wbb20 : SpectrumRight := ⟨true, true, false, 20, 0⟩
def wbb12plus8 : SpectrumRight := ⟨true, true, false, 12, 8⟩
#guard wbb15plus5.art49_2Compliant
#guard !wbb15only.art49_2Compliant
#guard wbb20.art49_2Compliant
-- 20 years in total but under 15 initially: not compliant.
#guard !wbb12plus8.art49_2Compliant
-- Experimental use (Art. 49(3)(c)), a duration shortened for simultaneous expiry (Art. 49(4)), and non-harmonised bands escape paragraph 2.
#guard SpectrumRight.art49_2Compliant ⟨true, true, true, 3, 0⟩
#guard SpectrumRight.art49_2Compliant ⟨true, true, true, 13, 0⟩
#guard SpectrumRight.art49_2Compliant ⟨false, true, false, 10, 0⟩
#guard requiredExtension 15 = 5 && requiredExtension 25 = 0

/-! ## Universal service (Art. 84, Annex V) -/

def fullOffer : BroadbandOffer := ⟨annexV, 2000, true, true⟩
def noVideoCalls : BroadbandOffer := ⟨annexV.filter (· != .calls), 1500, true, true⟩
#guard fullOffer.adequate
#guard !noVideoCalls.adequate
-- National ceiling 25 euros per month.
#guard fullOffer.art84Satisfied 2500
#guard !fullOffer.art84Satisfied 1500
#guard !BroadbandOffer.art84Satisfied 2500 { fullOffer with atFixedLocation := false }

/-! ## Contract summary (Art. 102) -/

def goodSummary : ContractSummary := ⟨true, true, true, true, true, true, true⟩
def noInternetInfo : ContractSummary := { goodSummary with internetAccessInfo := false }
#guard goodSummary.complete .internetAccess true
#guard !noInternetInfo.complete .internetAccess true
-- Point (f) is only for internet access services.
#guard noInternetInfo.complete .numberBasedICS true
#guard !summaryRequired .m2mTransmission && summaryRequired .numberIndependentICS
#guard !contractEffective false false && contractEffective false true

/-! ## Contract duration (Art. 105) -/

def mobile24 : Contract := ⟨.numberBasedICS, .consumer, 24, false⟩
def mobile36 : Contract := ⟨.numberBasedICS, .consumer, 36, false⟩
#guard mobile24.commitmentLawful none
#guard !mobile36.commitmentLawful none
-- A Member State with a 12-month maximum: 24 months is then unlawful.
#guard !mobile24.commitmentLawful (some 12)
-- A small enterprise that waived Art. 105(1) may commit for 36 months; one that did not, may not.
#guard Contract.commitmentLawful none ⟨.internetAccess, .microSmallNfp true, 36, false⟩
#guard !Contract.commitmentLawful none ⟨.internetAccess, .microSmallNfp false, 36, false⟩
-- A large business customer is not protected.
#guard Contract.commitmentLawful none ⟨.internetAccess, .other, 36, false⟩
#guard prolongedNoticeLawful 1 && !prolongedNoticeLawful 3
-- Phone retained: pro rata value 120 euros, remaining fees 90 euros: at most 90 euros.
#guard terminalCompensation 12000 9000 = 9000

/-! ## Switching and porting (Art. 106) -/

def christmas2026 : List Date := [⟨2026, 12, 25⟩]
-- Agreed date Thursday 10 December 2026: deadline Friday 11 December.
#guard portingDeadline [] ⟨2026, 12, 10⟩ = Date.toDays ⟨2026, 12, 11⟩
-- Agreed date Friday 11 December 2026: deadline Monday 14 December.
#guard portingDeadline [] ⟨2026, 12, 11⟩ = Date.toDays ⟨2026, 12, 14⟩
-- Agreed date Thursday 24 December 2026, Christmas a holiday: deadline Monday 28 December.
#guard portingDeadline christmas2026 ⟨2026, 12, 24⟩ = Date.toDays ⟨2026, 12, 28⟩
#guard portingTimely [] ⟨2026, 12, 11⟩ ⟨2026, 12, 14⟩
#guard !portingTimely [] ⟨2026, 12, 11⟩ ⟨2026, 12, 15⟩
-- Loss of service from Friday to Monday is one working day; to Tuesday is too long.
#guard serviceLossLawful [] (Date.toDays ⟨2026, 12, 11⟩) (Date.toDays ⟨2026, 12, 14⟩)
#guard !serviceLossLawful [] (Date.toDays ⟨2026, 12, 11⟩) (Date.toDays ⟨2026, 12, 15⟩)
-- Number portable for one month after termination on 15 January 2026.
#guard mustPortAfterTermination false ⟨2026, 1, 15⟩ ⟨2026, 2, 15⟩
#guard !mustPortAfterTermination false ⟨2026, 1, 15⟩ ⟨2026, 2, 16⟩
#guard !mustPortAfterTermination true ⟨2026, 1, 15⟩ ⟨2026, 1, 20⟩
#guard portingChargeLawful 0 && !portingChargeLawful 500
-- Illustrative national rule: 5 euros per day of delay, capped at 50 euros.
def rule : CompensationRule := ⟨500, some 5000⟩
#guard delayDays [] ⟨2026, 12, 11⟩ ⟨2026, 12, 17⟩ = 3
#guard portingCompensation rule [] ⟨2026, 12, 11⟩ ⟨2026, 12, 17⟩ = 1500
#guard portingCompensation rule [] ⟨2026, 12, 11⟩ ⟨2026, 12, 30⟩ = 5000
#guard portingCompensation ⟨500, none⟩ [] ⟨2026, 12, 11⟩ ⟨2026, 12, 30⟩ = 8000
#guard portingCompensation rule [] ⟨2026, 12, 11⟩ ⟨2026, 12, 14⟩ = 0

/-! ## Emergency communications (Art. 109) -/

def good112 : EmergencyAccess := ⟨true, true, true, true⟩
#guard emergencyCompliant .numberBasedICS true good112
#guard !emergencyCompliant .numberBasedICS true { good112 with callerLocation := false }
-- A messaging app without calls to numbers (NI-ICS) carries no 112 duty.
#guard emergencyCompliant .numberIndependentICS false ⟨false, false, false, false⟩

end EuLaw.Digital.ElectronicCommunicationsTests
