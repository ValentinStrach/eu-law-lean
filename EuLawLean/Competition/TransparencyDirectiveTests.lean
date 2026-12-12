import EuLawLean.Competition.TransparencyDirective

/-!
# Transparency Directive 2006/111/EC: tests with realistic cases

The cases follow the structure of known situations, but the figures and dates are illustrative.
Amounts in euro cents.
-/

namespace EuLaw.Competition.TransparencyDirectiveTests

open EuLaw.Time EuLaw.Competition.TransparencyDirective

-- Dates: entry into force and the 2025 amendment.
#guard inForce == ⟨2006, 12, 20⟩
#guard manufacturingReportingInForce ⟨2025, 8, 9⟩
#guard !manufacturingReportingInForce ⟨2025, 8, 10⟩
#guard Act.readAs .dir80_723 == .dir2006_111

/-! ## Art. 2(b): an airport operator held by a city and a province (structure of C-160/19 P) -/

-- City holds 54 % of the capital, the province 30 %, private investors 16 %; capital EUR 27.5m.
def city : Holder := ⟨true, 1485000000, 54, 4⟩
def province : Holder := ⟨true, 825000000, 30, 2⟩
def investors : Holder := ⟨false, 440000000, 16, 1⟩
def airport : Undertaking := ⟨2750000000, 100, 7, [city, province, investors], false, false⟩

#guard airport.majorityCapital
#guard airport.majorityVotes
#guard airport.majorityAppointments
#guard airport.isPublic

-- Holdings of several authorities add up: 30 % plus 25 % is a public majority.
def regionA : Holder := ⟨true, 30, 30, 1⟩
def townB : Holder := ⟨true, 25, 25, 1⟩
def privateC : Holder := ⟨false, 45, 45, 3⟩
def utility : Undertaking := ⟨100, 100, 5, [regionA, townB, privateC], false, false⟩
#guard utility.isPublic
#guard !utility.majorityAppointments

-- Exactly half of the capital, votes and board is not a majority.
def halfHolder : Holder := ⟨true, 50, 50, 2⟩
def halfPrivate : Holder := ⟨false, 50, 50, 2⟩
def jointVenture : Undertaking := ⟨100, 100, 4, [halfHolder, halfPrivate], false, false⟩
#guard !jointVenture.presumed
#guard !jointVenture.isPublic
-- The same joint venture under a public-law statute giving the State control (governing rules).
def statutory : Undertaking := { jointVenture with influenceInFact := true }
#guard statutory.isPublic

-- A minority shareholder appointing 4 of 7 board members.
def boardControl : Undertaking :=
  ⟨1000, 1000, 7, [⟨true, 200, 200, 4⟩, ⟨false, 800, 800, 3⟩], false, false⟩
#guard boardControl.isPublic
#guard !boardControl.majorityCapital

/-! ## Art. 2(f) and (g): rights -/

def lottery : Grant := ⟨true, true, 1, false, .limitsNumber⟩
#guard lottery.exclusive
#guard !lottery.special
def twoTaxiLicences : Grant := ⟨true, true, 2, false, .limitsNumber⟩
#guard twoTaxiLicences.special
#guard !twoTaxiLicences.exclusive
def tender : Grant := ⟨true, true, 3, true, .designatesCompetitors⟩
#guard !tender.special

/-! ## Art. 2(d) and Art. 5(2): a postal operator with a universal service obligation -/

-- SGEI with compensation and a parcel business; turnover EUR 2bn.
def postProfile : Profile := ⟨false, true, true, true⟩
def postSize : Size := ⟨.ordinary, 200000000000, 210000000000⟩
def post : AccountsCase := ⟨postProfile, postSize, false, false, false⟩
#guard postProfile.mustSeparate
#guard post.art4Applies
-- The same compensation fixed after an open tender: no separate accounts duty.
def postTendered : AccountsCase := { post with openProcedure := true }
#guard !postTendered.art4Applies
-- A small regional bus company with an SGEI contract: EUR 35m and EUR 38m.
def busSize : Size := ⟨.ordinary, 3500000000, 3800000000⟩
def bus : AccountsCase := ⟨postProfile, busSize, false, false, false⟩
#guard !bus.art4Applies
-- One year at EUR 41m is enough to fall back under the duty.
def busGrown : AccountsCase := { bus with size := ⟨.ordinary, 3800000000, 4100000000⟩ }
#guard busGrown.art4Applies
-- Sectoral Union rules (Art. 4(2)) displace the duty.
#guard !({ post with specificUnionRules := true } : AccountsCase).art4Applies

/-! ## Art. 4(1): separate accounts of the postal operator (EUR million figures in cents) -/

def universal : ActivityAccount := ⟨true, 120000000000, 110000000000⟩
def parcels : ActivityAccount := ⟨false, 60000000000, 75000000000⟩
def postAccounts : Accounts := ⟨[universal, parcels], 180000000000, 185000000000, true, true⟩
#guard postAccounts.compliant
#guard coveredCosts postAccounts.activities == 120000000000
#guard otherCosts postAccounts.activities == 60000000000
-- A common overhead of EUR 50m left unallocated: not compliant.
def unallocated : Accounts := { postAccounts with totalCosts := 185000000000 }
#guard !unallocated.compliant
-- A single account for everything: not separated.
def merged : Accounts := ⟨[⟨true, 180000000000, 185000000000⟩], 180000000000, 185000000000, true, true⟩
#guard !merged.compliant

/-! ## Arts. 3 and 5(1): flows to public undertakings -/

def capitalInjection : Flow := ⟨.capital, .direct, false, false⟩
#guard capitalInjection.relation.listed
#guard art1_1Applies airport ⟨.ordinary, 70000000000, 72000000000⟩ capitalInjection
-- A local swimming pool: no appreciable effect on trade.
def poolGrant : Flow := ⟨.grantOrPrivilegedLoan, .direct, true, false⟩
#guard !art1_1Applies airport ⟨.ordinary, 70000000000, 72000000000⟩ poolGrant
-- A public savings bank with a balance sheet total of EUR 650m: excluded.
#guard !art1_1Applies airport ⟨.publicCreditInstitution, 65000000000, 65000000000⟩ capitalInjection
-- The same bank at EUR 900m: covered, except for deposits of public funds on normal terms.
def deposit : Flow := ⟨.other, .viaFinancialInstitution, false, true⟩
#guard art1_1Applies airport ⟨.publicCreditInstitution, 90000000000, 90000000000⟩ capitalInjection
#guard !art1_1Applies airport ⟨.publicCreditInstitution, 90000000000, 90000000000⟩ deposit
-- A central bank.
#guard !art1_1Applies airport ⟨.centralBank, 900000000000, 900000000000⟩ capitalInjection
-- A private undertaking receiving the same injection is outside the Directive.
#guard !art1_1Applies jointVenture ⟨.ordinary, 70000000000, 72000000000⟩ capitalInjection

/-! ## Art. 6: retention -/

-- Funds made available in financial year 2024 (ending 31 December 2024): kept until 31.12.2029.
#guard art6_1End ⟨2024, 12, 31⟩ none == ⟨2029, 12, 31⟩
-- The same funds used in financial year 2026: kept until 31.12.2031.
#guard art6_1End ⟨2024, 12, 31⟩ (some ⟨2026, 12, 31⟩) == ⟨2031, 12, 31⟩
-- An earlier "use" date does not shorten the period.
#guard art6_1End ⟨2024, 12, 31⟩ (some ⟨2023, 12, 31⟩) == ⟨2029, 12, 31⟩
-- Separate accounts for a financial year ending 30 June 2025: kept until 30 June 2030.
#guard art6_2End ⟨2025, 6, 30⟩ == ⟨2030, 6, 30⟩
#guard mustKeep ⟨2025, 6, 30⟩ ⟨2030, 6, 30⟩
#guard !mustKeep ⟨2025, 6, 30⟩ ⟨2030, 7, 1⟩
-- A financial year ending on 29 February 2028 runs to 28 February 2033.
#guard art6_2End ⟨2028, 2, 29⟩ == ⟨2033, 2, 28⟩

/-! ## Art. 7: disclosure -/

#guard !(Info.mk true true).mayPublish
#guard (Info.mk true false).mayPublish
#guard (Info.mk false true).mayPublish

/-! ## State aid link: a capital injection by the airport operator to its handling subsidiary -/

open EuLaw.Competition.StateAidProcedure in
def handlingInjection : Measure :=
  { stateResources := false, imputable := true, undertaking := true,
    advantage := .investor 0 800 false, selectivity := ⟨true, false, false⟩,
    affectsTrade := true, distorts := true, deMinimis := false }

#guard (viaPublicUndertaking airport true handlingInjection).stateResources
#guard !(viaPublicUndertaking jointVenture true handlingInjection).stateResources
-- With imputability (the operator acted on the city's instructions) the injection is aid.
#guard (viaPublicUndertaking airport true handlingInjection).isAid
#guard !(viaPublicUndertaking airport true { handlingInjection with imputable := false }).isAid

end EuLaw.Competition.TransparencyDirectiveTests
