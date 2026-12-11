import EuLawLean.Finance.Conglomerates

/-!
# Tests for the Financial Conglomerates module (Directive 2002/87/EC, consolidated 9 January 2024)

Realistic cases: a bancassurance group headed by a bank, a mixed industrial group under an
unregulated holding during the Art. 3(6) phase-out, asset managers allocated to the smallest
sector, the choice of the coordinator under Art. 10(2), capital adequacy under Methods 1 and 2
of Annex I, significant intra-group transactions, reporting intervals, third-country parents and
the dates of Arts. 31 to 33.
-/

namespace EuLaw.Finance.Conglomerates.Tests

open EuLaw.Time EuLaw.Finance.Conglomerates

/-- Helper for the tests: EUR billion, in cents. -/
def bn (n : Nat) : Nat := eur (n * 1000000000)

/-- Helper for the tests: EUR million, in cents. -/
def mio (n : Nat) : Nat := eur (n * 1000000)

/-! ## Bancassurance group headed by a bank (Arts. 2(14)(a), 3(2), 3(3)) -/

/-- Test fixture (Art. 2(14)(a)): bank with EUR 300 billion of balance sheet and EUR 15 billion of
requirements, insurer with EUR 40 billion and EUR 3 billion. -/
def bankGroup : Group where
  regulatedAtHead := true
  regulatedSubsidiary := true
  headLinked := true
  hasInsuranceEntity := true
  hasBankingOrInvestmentEntity := true
  totalBalanceSheet := bn 345
  banking := ⟨bn 290, bn 14⟩
  investment := ⟨bn 10, bn 1⟩
  insurance := ⟨bn 40, bn 3⟩
  unallocated := ⟨bn 5, 0⟩

-- Insurance is the smallest sector and banking the most important one.
#guard bankGroup.smallest == .insurance
#guard bankGroup.mostImportant == .bankingInvestment
-- The unallocated asset manager is added to the insurance sector (Art. 3(2) third subparagraph).
#guard bankGroup.ins == ⟨bn 45, bn 3⟩
-- Insurance averages about 14.9 % (45/345 and 3/18): above 10 %, below 15 %.
#guard averageExceeds bankGroup.ins bankGroup.financial 1000
#guard !averageExceeds bankGroup.ins bankGroup.financial 1500
-- Smallest sector EUR 45 billion > EUR 6 billion: both criteria, no waiver possible.
#guard bankGroup.isConglomerate Regime.normal
#guard !bankGroup.waiverAvailable Regime.normal
#guard bankGroup.identified Regime.normal true
-- A bank-led group needs no 40 % test, even with a large non-financial business.
#guard ({ bankGroup with totalBalanceSheet := bn 2000 } : Group).isConglomerate Regime.normal

/-- Test fixture (Art. 3(3)): the same bank with a small insurer of EUR 8 billion and
EUR 50 million of requirements (average about 1.5 %), so only the size criterion is met. -/
def bankSmallInsurer : Group :=
  { bankGroup with insurance := ⟨bn 8, mio 50⟩, unallocated := ⟨0, 0⟩ }

#guard !bankSmallInsurer.ratiosSignificant 1000
#guard bankSmallInsurer.sizeSignificant sizeThreshold
#guard bankSmallInsurer.isConglomerate Regime.normal
-- Art. 3(3) second subparagraph: the authorities may decide not to regard it as a conglomerate.
#guard bankSmallInsurer.waiverAvailable Regime.normal
#guard !bankSmallInsurer.identified Regime.normal true
#guard bankSmallInsurer.identified Regime.normal false

-- A group without an insurance entity is never a conglomerate.
#guard !({ bankGroup with hasInsuranceEntity := false } : Group).isConglomerate Regime.normal

/-! ## Mixed group under an unregulated holding (Arts. 2(14)(b), 3(1), 3(6)) -/

/-- Test fixture (Art. 2(14)(b)): an industrial holding with EUR 100 billion of balance sheet,
of which EUR 38 billion in a bank and an insurer. -/
def mixedGroup : Group where
  regulatedAtHead := false
  regulatedSubsidiary := true
  headLinked := false
  hasInsuranceEntity := true
  hasBankingOrInvestmentEntity := true
  totalBalanceSheet := bn 100
  banking := ⟨bn 25, bn 2⟩
  investment := ⟨0, 0⟩
  insurance := ⟨bn 13, bn 1⟩
  unallocated := ⟨0, 0⟩

-- 38 % is not above 40 %: no conglomerate under the ordinary figures.
#guard !mixedGroup.mainlyFinancial 4000
#guard !mixedGroup.isConglomerate Regime.normal
-- With EUR 41 billion of financial activities it is one.
#guard ({ mixedGroup with banking := ⟨bn 28, bn 2⟩ } : Group).isConglomerate Regime.normal

/-- Test fixture (Art. 3(6)): the group was supervised as a conglomerate and its ratio fell
below 40 % on 31 March 2026. -/
def mixedTransition : Transition := ⟨true, some ⟨2026, 3, 31⟩, none, none, false⟩

-- The three years run until 31 March 2029.
#guard windowEnd ⟨2026, 3, 31⟩ == ⟨2029, 3, 31⟩
-- On 11 December 2026 the 35 % figure applies, and 38 % exceeds it.
#guard mixedTransition.regime ⟨2026, 12, 11⟩ == ⟨true, false, false⟩
#guard mixedGroup.isConglomerate (mixedTransition.regime ⟨2026, 12, 11⟩)
-- From 31 March 2029 the ordinary 40 % applies again.
#guard mixedTransition.regime ⟨2029, 3, 31⟩ == Regime.normal
#guard !mixedGroup.isConglomerate (mixedTransition.regime ⟨2029, 3, 31⟩)
-- The coordinator may end the lower figures earlier (Art. 3(6) third subparagraph).
#guard !mixedGroup.isConglomerate (({ mixedTransition with ceased := true } : Transition).regime ⟨2026, 12, 11⟩)
-- A group never supervised does not benefit.
#guard !mixedGroup.isConglomerate (({ mixedTransition with alreadySupervised := false } : Transition).regime ⟨2026, 12, 11⟩)

/-- Test fixture (Art. 3(6) second subparagraph): a supervised bancassurer whose insurer
shrank to EUR 5.5 billion on 1 July 2026, with a small share of the requirements. -/
def shrunk : Group :=
  { bankGroup with insurance := ⟨mio 5500, mio 50⟩, unallocated := ⟨0, 0⟩ }

-- Below EUR 6 billion and below 10 %: out of scope under the ordinary figures ...
#guard !shrunk.isConglomerate Regime.normal
-- ... but EUR 5.5 billion exceeds the EUR 5 billion of the phase-out.
#guard shrunk.isConglomerate ((Transition.mk true none none (some ⟨2026, 7, 1⟩) false).regime ⟨2026, 12, 11⟩)

/-! ## Art. 2(15): mixed financial holding company -/

#guard isMixedFinancialHoldingCompany false true true
#guard !isMixedFinancialHoldingCompany true true true

/-! ## The coordinator (Art. 10) -/

-- Member States: 1 Germany, 2 France, 3 Italy. Authorities numbered 10, 20, 30, 40.
/-- Test fixture (Art. 10(2)): a German bank, EUR 200 billion. -/
def deBank : RegEntity := ⟨1, 10, 1, .bankingInvestment, bn 200⟩
/-- Test fixture (Art. 10(2)): a French insurer, EUR 80 billion. -/
def frInsurer : RegEntity := ⟨2, 20, 2, .insurance, bn 80⟩
/-- Test fixture (Art. 10(2)): an Italian bank, EUR 250 billion. -/
def itBank : RegEntity := ⟨3, 30, 3, .bankingInvestment, bn 250⟩
/-- Test fixture (Art. 10(2)): a German insurer, EUR 60 billion. -/
def deInsurer : RegEntity := ⟨4, 40, 1, .insurance, bn 60⟩

-- (a) Headed by the French insurer: the French authority.
#guard coordinator (.regulated frInsurer) [deBank, itBank] .bankingInvestment none == some 20
-- (b)(i) A German holding with a single regulated subsidiary in France.
#guard coordinator (.mfhc 1) [frInsurer] .bankingInvestment none == some 20
-- (b)(ii) German holding, German bank and French insurer: the German authority.
#guard coordinator (.mfhc 1) [frInsurer, deBank] .insurance none == some 10
-- (b)(ii) second subparagraph: German bank and German insurer, insurance most important.
#guard coordinator (.mfhc 1) [deBank, deInsurer, itBank] .insurance none == some 40
-- (b)(iii) A Dutch holding (state 4): largest in the most important sector, the Italian bank.
#guard coordinator (.mfhc 4) [deBank, frInsurer, itBank] .bankingInvestment none == some 30
-- (b)(iii) with insurance most important: the French insurer although the banks are larger.
#guard coordinator (.mfhc 4) [deBank, frInsurer, itBank] .insurance none == some 20
-- (b)(ii) third subparagraph: holdings in Germany and Italy, both entities banks: largest.
#guard coordinator (.severalMfhc [1, 3]) [deBank, itBank, frInsurer] .insurance none == some 30
-- Holdings in Germany and France, different sectors: the most important sector decides.
#guard coordinator (.severalMfhc [1, 2]) [deBank, frInsurer, itBank] .insurance none == some 20
-- (b)(iv) no parent: largest in the most important sector.
#guard coordinator .noParent [deBank, frInsurer, itBank, deInsurer] .bankingInvestment none == some 30
-- Art. 10(3): the authorities agree on the German authority instead.
#guard coordinator .noParent [deBank, frInsurer, itBank] .bankingInvestment (some 10) == some 10
-- Art. 4(2): without a parent, the Italian bank is informed of the identification.
#guard informedEntity none [deBank, frInsurer, itBank] .bankingInvestment == some 3
-- Art. 18(1): the verifier is the would-be coordinator.
#guard art18Verifier (.mfhc 4) [deBank, frInsurer, itBank] .bankingInvestment == some 30

/-! ## Scope (Art. 5) and third countries (Art. 18) -/

#guard scope ⟨false, true, false, false⟩ == .conglomerateLevel
#guard scope ⟨false, false, false, true⟩ == .thirdCountry
#guard scope ⟨false, false, false, false⟩ == .byCommonAgreement
#guard art18 true false == .equivalent
#guard art18 false false == .byAnalogy
#guard art18 false true == .otherMethods
#guard art19Provisions.length == 3

/-! ## Capital adequacy (Art. 6, Annex I) -/

/-- Test fixture (Annex I, Method 1): consolidated own funds EUR 26 billion; banking
requirement EUR 15 billion, insurance EUR 9 billion, notional EUR 0.5 billion. -/
def consolidated : Consolidated := ⟨bn 26, [bn 15, bn 9, mio 500]⟩

#guard consolidated.requirement == mio 24500
#guard consolidated.complies
#guard consolidated.surplus == (mio 1500 : Nat)
-- With EUR 24 billion of own funds the conglomerate fails Art. 6(2).
#guard !({ consolidated with ownFunds := bn 24 } : Consolidated).complies

/-- Test fixture (Annex I, Method 2): the parent bank holds EUR 6 billion of participations. -/
def parentBank : Member := ⟨bn 20, bn 12, bn 6, 10000, false⟩
/-- Test fixture (Annex I, Method 2): a 60 % insurance subsidiary with a deficit of
EUR 1 billion. -/
def subInsurer : Member := ⟨bn 4, bn 5, 0, 6000, true⟩

-- Parent: 20 - 12 - 6 = +2; insurer: full deficit -1 (Section I.1): surplus 1, compliant.
#guard method2Complies [parentBank, subInsurer] false
#guard method2Shortfall [parentBank, subInsurer] false == 0
-- With participations of EUR 8 billion: 20 - 12 - 8 - 1 = -1, shortfall EUR 1 billion.
#guard method2Shortfall [{ parentBank with bookValueParticipations := bn 8 }, subInsurer] false == bn 1
-- With the proportional deficit allowed: 60 % of -1 = -0.6, shortfall EUR 600 million.
#guard method2Shortfall [{ parentBank with bookValueParticipations := bn 8 }, subInsurer] true == mio 600

-- Art. 6(5): negligible entities collectively non-negligible must be included.
#guard !exclusionValid .negligible false
#guard exclusionValid .legalImpediment false
#guard consultationRequired .inappropriate false
#guard !consultationRequired .inappropriate true
-- Annex I: Member State of the regulated head may impose a method.
#guard mayImposeMethod true false
#guard !mayImposeMethod false false

/-! ## Intra-group transactions and reporting (Arts. 7 and 8) -/

-- Capital adequacy requirements of EUR 24.5 billion: 5 % is EUR 1.225 billion.
#guard igtSignificant none (mio 1225) (mio 24500)
#guard !igtSignificant none (mio 1224) (mio 24500)
-- A coordinator threshold of EUR 500 million (Annex II) replaces the presumption.
#guard igtSignificant (some (mio 500)) (mio 600) (mio 24500)
-- Reports at least annually: last on 31 December 2025, next by 31 December 2026.
#guard nextDue ⟨2025, 12, 31⟩ == ⟨2026, 12, 31⟩
#guard onTime ⟨2025, 12, 31⟩ ⟨2026, 12, 31⟩
#guard !onTime ⟨2025, 12, 31⟩ ⟨2027, 1, 4⟩
-- Arts. 7(4), 8(4): a holding-led conglomerate follows the banking rules if banking leads.
#guard sectoralRulesExtended true .bankingInvestment == some .bankingInvestment
#guard sectoralRulesExtended false .insurance == none
-- Art. 16: a solvency threat triggers measures even if Arts. 6 to 9 are complied with.
#guard enforcementRequired true true false

/-! ## Dates (Arts. 31 to 33) -/

#guard entryIntoForceDate == ⟨2003, 2, 11⟩
#guard transposedInTime ⟨2004, 8, 10⟩
#guard !transposedInTime ⟨2004, 8, 11⟩
#guard reviewReportDeadline == ⟨2027, 12, 31⟩

end EuLaw.Finance.Conglomerates.Tests
