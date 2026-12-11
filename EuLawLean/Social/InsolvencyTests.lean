import EuLawLean.Social.Insolvency

/-!
# Directive 2008/94/EC: tests

Illustrative cases (not taken from a national scheme unless stated). Amounts in cents, days as
`Date.toDays`. Pay claims are monthly: the pay of a calendar month unpaid in full.
-/

namespace EuLaw.Social.InsolvencyTests

open EuLaw.Time EuLaw.Social.Insolvency
open EuLaw.Institutions (MemberState)

/-- Day number of a date. -/
def day (y m d : Nat) : Nat := (Date.mk y m d).toDays

/-- The unpaid pay of the calendar month `m` of year `y`. -/
def month (y m amount : Nat) : PayClaim :=
  let s : Date := ⟨y, m, 1⟩
  ⟨s.toDays, (s.addMonths 1).toDays, amount⟩

/-- A monthly salary of EUR 3 000 unpaid from January to April 2026. -/
def unpaid : List PayClaim :=
  [month 2026 1 300000, month 2026 2 300000, month 2026 3 300000, month 2026 4 300000]

/-! ## Scope: Arts. 1 and 2 -/

#guard versionOn ⟨2015, 10, 8⟩ == .original
#guard versionOn ⟨2015, 10, 9⟩ == .amended2015
#guard (amendmentTransposition.toDays - amendmentInForce.toDays) == 732
-- Art. 2(2): an equivalent guarantee does not allow excluding fixed-term employees.
#guard !groundPermitted .amended2015 (.category .fixedTerm true true)
-- Art. 1(2): another category with an equivalent guarantee (for example civil servants).
#guard groundPermitted .amended2015 (.category .other true false)
#guard !groundPermitted .amended2015 (.category .other false true)
-- Art. 1(3) before and after Directive 2015/1794.
#guard groundPermitted (versionOn ⟨2014, 1, 1⟩) (.category .shareFisherman false true)
#guard !groundPermitted (versionOn ⟨2018, 1, 1⟩) (.category .shareFisherman false true)
#guard groundPermitted (versionOn ⟨2018, 1, 1⟩) (.category .domesticServant false true)
-- Art. 2(3): a six-month qualifying period is forbidden.
#guard !groundPermitted .amended2015 (.minimumDuration 183)
-- Tümer: lack of a residence permit is no ground.
#guard !groundPermitted .amended2015 .irregularResidence

/-- A request to open liquidation proceedings in Austria, with a liquidator. -/
def austrian (d : Decision) : Proceedings := ⟨.austria, true, true, true, d⟩

#guard insolvent (austrian .opened)
-- Art. 2(1)(b): closed down, assets insufficient to open proceedings.
#guard insolvent (austrian .closedInsufficientAssets)
#guard !insolvent (austrian .pending)
#guard !insolvent (austrian .rejected)
-- A restructuring procedure without divestment of assets is not Art. 2(1) insolvency.
#guard !insolvent ⟨.austria, true, false, false, .opened⟩
#guard basis (austrian .opened) none == .directive
-- Art. 2(4): a national extension to a de facto stop of payments.
#guard basis (austrian .pending) (some .belgium) == .nationalExtension .belgium
#guard basis (austrian .pending) none == .none

/-! ## Arts. 3 and 4: the claims met -/

#guard total unpaid == 1200000
-- A whole month window gives the whole month's pay.
#guard claimsIn unpaid (day 2026 1 1) (day 2026 2 1) == 300000
-- Pro rata: 14 of the 28 days of February 2026.
#guard claimsIn unpaid (day 2026 2 1) (day 2026 2 15) == 150000
-- 10 of the 31 days of January: 300000 * 10 / 31, rounded down.
#guard claimsIn unpaid (day 2026 1 22) (day 2026 2 1) == 96774

/-- Reference date: the opening decision of 1 April 2026. Three months before it. -/
def threeBefore : Limit := .period ⟨2026, 1, 1⟩ ⟨2026, 4, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 4, 1⟩

#guard threeBefore.lawful ⟨2026, 4, 1⟩
#guard guaranteedPay unpaid threeBefore == 900000
-- The April pay, after the reference date, is not met (Mustafa: a Member State may guarantee
-- only claims arising before the decision, even though the activity continues).
#guard guaranteedPay unpaid threeBefore < total unpaid

/-- Two months before and one after the reference date (first subparagraph, "and/or"). -/
def around : Limit := .period ⟨2026, 2, 1⟩ ⟨2026, 5, 1⟩ ⟨2026, 2, 1⟩ ⟨2026, 5, 1⟩

#guard around.lawful ⟨2026, 4, 1⟩
#guard guaranteedPay unpaid around == 900000

-- A two-month period is too short; so is a period that does not reach the reference date.
#guard !(Limit.period ⟨2026, 2, 1⟩ ⟨2026, 4, 1⟩ ⟨2026, 2, 1⟩ ⟨2026, 4, 1⟩).lawful
  ⟨2026, 4, 1⟩
#guard !(Limit.period ⟨2025, 9, 1⟩ ⟨2025, 12, 1⟩ ⟨2025, 9, 1⟩ ⟨2025, 12, 1⟩).lawful
  ⟨2026, 4, 1⟩

/-- Second subparagraph: three months inside a reference period of six months before the
reference date. -/
def inSix : Limit := .period ⟨2025, 10, 1⟩ ⟨2026, 4, 1⟩ ⟨2025, 12, 1⟩ ⟨2026, 3, 1⟩

#guard inSix.lawful ⟨2026, 4, 1⟩
-- January and February 2026 only: December 2025 was paid, and March 2026, the most recent
-- unpaid month, falls outside the window chosen by the Member State.
#guard guaranteedPay unpaid inSix == 600000
-- The other reading of "the last three months": January to March 2026.
#guard guaranteedPay unpaid (.period ⟨2025, 10, 1⟩ ⟨2026, 4, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 4, 1⟩) ==
  900000
-- A reference period of five months is too short.
#guard !(Limit.period ⟨2025, 11, 1⟩ ⟨2026, 4, 1⟩ ⟨2025, 12, 1⟩ ⟨2026, 3, 1⟩).lawful
  ⟨2026, 4, 1⟩

/-- Third subparagraph: the eight best weeks of the 18 months before 1 April 2026. -/
def eightWeeks : Limit := .bestWeeks ⟨2024, 10, 1⟩ ⟨2026, 4, 1⟩ 8

#guard eightWeeks.lawful ⟨2026, 4, 1⟩
#guard (weeks (day 2024 10 1) (day 2026 4 1)).length == 79
-- The best eight weeks are the February weeks (EUR 750 a week at 28 days) and their neighbours.
-- Eight weeks (56 days) give less than three months of pay: a real derogation.
#guard guaranteedPay unpaid eightWeeks == 570963
#guard guaranteedPay unpaid eightWeeks < guaranteedPay unpaid threeBefore
-- Seven weeks, or a twelve-month reference period, are not allowed.
#guard !(Limit.bestWeeks ⟨2024, 10, 1⟩ ⟨2026, 4, 1⟩ 7).lawful ⟨2026, 4, 1⟩
#guard !(Limit.bestWeeks ⟨2025, 4, 1⟩ ⟨2026, 4, 1⟩ 8).lawful ⟨2026, 4, 1⟩

/-- Unpaid weeks scattered over the reference period: the best weeks need not be consecutive. -/
def scattered : List PayClaim :=
  [⟨day 2025 1 6, day 2025 1 13, 70000⟩, ⟨day 2025 6 2, day 2025 6 9, 70000⟩,
   ⟨day 2026 3 2, day 2026 3 9, 70000⟩]

#guard bestSumFast 8 (weeklyClaims scattered (day 2024 10 7) (day 2026 4 6)) == 210000
#guard bestRun 8 (weeklyClaims scattered (day 2024 10 7) (day 2026 4 6)) == 70000

/-! ## Ceilings and severance pay -/

/-- Three months before the reference date, severance pay included, ceiling EUR 7 500. -/
def scheme : Scheme :=
  { referenceDate := ⟨2026, 4, 1⟩, limit := threeBefore, severanceCovered := true,
    ceiling := some 750000, ceilingSociallyCompatible := true,
    ceilingMethodsCommunicated := true }

#guard scheme.lawful
#guard payment scheme unpaid 450000 == 750000
#guard payment { scheme with ceiling := none } unpaid 450000 == 1350000
#guard payment { scheme with ceiling := none, severanceCovered := false } unpaid 450000 == 900000
-- Art. 4(3), second subparagraph: the methods were not communicated.
#guard !{ scheme with ceilingMethodsCommunicated := false }.lawful

/-! ## Art. 5 -/

def fund : Institution := ⟨true, true, .employerContributions, false⟩

#guard fund.complies
#guard fund.pays false 900000 == 900000
#guard !({ fund with liabilityDependsOnContributions := true } : Institution).complies
#guard ({ fund with liabilityDependsOnContributions := true } : Institution).pays false 900000 == 0
#guard ({ fund with financing := .fullyPublic } : Institution).complies

/-! ## Chapter III -/

-- Art. 6: the option takes contributions out of the guarantee institution.
#guard contributionsGuaranteed true 120000 == 0
#guard contributionsGuaranteed false 120000 == 120000
-- Art. 7: twelve months unpaid by the employer, eight deducted at source.
#guard creditedPeriods (List.replicate 8 ⟨false, true⟩ ++ List.replicate 4 ⟨false, false⟩) == 8

/-- Hampshire: accrued entitlement worth 40 000, 20 % received. -/
def hampshire : PensionCase :=
  { accrued := 4000000, received := 800000, statePension := 1000000, resources := 2500000,
    povertyThreshold := 1600000, underfunded := true, employerCannotMakeUp := true,
    formerEmployee := true }

#guard !hampshire.protectedEnough
#guard ({ hampshire with received := 2000000 } : PensionCase).protectedEnough
-- C-168/18: half received, but the resources fall below the threshold.
#guard !({ hampshire with received := 2000000, resources := 1500000 } :
  PensionCase).protectedEnough
-- Full benefits: the poverty test does not bite.
#guard ({ hampshire with received := 4000000, resources := 1500000 } : PensionCase).protectedEnough
-- Hogan, point 3: no underfunding, Art. 8 does not apply.
#guard ({ hampshire with underfunded := false } : PensionCase).protectedEnough

/-! ## Chapter IV -/

/-- A Swedish haulier delivering to Germany (Holmqvist). -/
def haulier : Undertaking := ⟨.sweden, [(.germany, .occasional)]⟩

#guard competentState haulier .directive .germany == some .sweden

/-- A Luxembourg undertaking with a staffed site in Belgium. -/
def lux : Undertaking := ⟨.luxembourg, [(.belgium, .stableWithStaff)]⟩

#guard lux.transnational
#guard competentState lux .directive .belgium == some .belgium
#guard governingLaw lux .directive .luxembourg == some .luxembourg
-- Art. 2(4): a Belgian extension binds only the Belgian institution.
#guard competentState lux (.nationalExtension .belgium) .belgium == some .belgium
#guard competentState lux (.nationalExtension .belgium) .luxembourg == none
-- Art. 10(1): proceedings opened in Luxembourg, Belgian institution competent.
#guard informationFlow ⟨.luxembourg, true, true, true, .opened⟩ lux .belgium ==
  some (.luxembourg, .belgium)
#guard informationFlow ⟨.luxembourg, true, true, true, .opened⟩ lux .luxembourg == none
#guard (ContactNotification.mk true true true).complete

/-! ## Chapter V -/

#guard meetsMinimum 1000000 900000
#guard changeAllowed 900000 1200000 true
#guard !changeAllowed 900000 600000 true
-- Art. 12(b): collusion.
#guard mayRefuse ⟨true, false, false⟩ .art3
#guard mayRefuse ⟨true, false, false⟩ .art7
#guard !mayRefuse ⟨true, false, false⟩ .art8
-- Art. 12(c): owner of an essential part with considerable influence.
#guard mayRefuse ⟨false, true, true⟩ .art3
-- Walcher: a presumption of resignation after two months of arrears is too short.
#guard !walcherPresumptionLawful 2
#guard walcherPresumptionLawful 3
#guard (ProceedingsNotification.mk true true true true).complete
#guard art14Complied ["Insolvency Act"] ["Insolvency Act", "Wage Guarantee Act"]
#guard !art14Complied ["Insolvency Act", "Wage Guarantee Act"] ["Insolvency Act"]
#guard reportDate == ⟨2010, 10, 8⟩
#guard reportCovers.contains "12c"
#guard entryIntoForce == ⟨2008, 11, 17⟩
#guard oldDirectiveInForce ⟨2008, 11, 16⟩
#guard !oldDirectiveInForce ⟨2008, 11, 17⟩
#guard annexIPartC.length == 3
#guard correlation "8b" == some "10"
#guard correlation "12" == none
#guard addressees == [.memberStates]

end EuLaw.Social.InsolvencyTests
