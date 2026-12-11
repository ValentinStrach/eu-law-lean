import EuLawLean.Social.WorkLifeBalance

/-!
# Tests: Directive (EU) 2019/1158 (work-life balance)

Stylised national regimes and invented workers. The regimes are not those of any real Member
State; they illustrate the minimum requirements and the options of the Directive.
-/

namespace EuLaw.Social.WorkLifeBalanceTests

open EuLaw.Time EuLaw.Social.WorkLifeBalance

/-! ## Dates (Arts. 16(2) and 18 to 21) -/

-- Art. 21: publication on 12 July 2019, entry into force on 1 August 2019.
#guard entryIntoForce == ⟨2019, 8, 1⟩
-- Arts. 19(1) and 20(1): Directive 2010/18/EU governs until 1 August 2022.
#guard governing ⟨2022, 8, 1⟩ == .dir2010_18
#guard governing ⟨2022, 8, 2⟩ == .dir2019_1158
-- Art. 20(2) and Art. 18(1).
#guard lastTwoWeeksPayDeadline == ⟨2024, 8, 2⟩
#guard reportDataDeadline == ⟨2027, 8, 2⟩

/-! ## Scope and definitions (Arts. 2 and 3) -/

#guard inScope true
#guard !inScope false
-- Art. 3(1)(d) and (e): caring for a mother with a serious illness.
#guard isCarer false ⟨.mother, false, true⟩
-- A civil partner counts only where civil partnerships are recognised.
#guard isCarer true ⟨.civilPartner, false, true⟩
#guard !isCarer false ⟨.civilPartner, false, true⟩
-- A grandparent living in the same household counts; one living elsewhere does not.
#guard isCarer false ⟨.other, true, true⟩
#guard !isCarer false ⟨.other, false, true⟩
-- No significant need for care: not a carer.
#guard !isCarer false ⟨.daughter, true, false⟩
-- Art. 3(2): a half-time worker may get 5 of the 10 days of paternity leave, and a worker at
-- 32 of 40 hours 4 of the 5 days of carers' leave.
#guard proRataDays 10 40 20 == 5
#guard proRataDays 5 40 32 == 4
#guard proRataDays 10 40 40 == 10

/-! ## National regimes -/

-- The minimal regime meets the Directive from 2 August 2022.
#guard decide (minimal.Compliant ⟨2022, 8, 2⟩)
#guard decide (minimal.Compliant ⟨2026, 12, 11⟩)

/-- A generous regime: 20 days of paternity leave paid in full, six months of parental leave
    with three non-transferable and paid months, ten days of carers' leave. -/
def generous : Regime :=
  { paternityDays := 20, paternityPayBp := 10000, sickPayBp := 8000,
    parentalMonths := 6, parentalAgeLimit := 12, nonTransferableMonths := 3,
    paid := ⟨3, 0⟩, carersDays := 10, flexibleChildAge := 12 }
#guard decide (generous.Compliant ⟨2026, 12, 11⟩)

/-- Only one week of paternity leave: fails Art. 4(1). -/
def shortPaternity : Regime := { minimal with paternityDays := 5 }
#guard !decide (shortPaternity.Compliant ⟨2026, 12, 11⟩)

/-- A six-month qualifying period for paternity leave: fails Art. 4(2). -/
def servicePaternity : Regime := { minimal with paternityServiceMonths := 6 }
#guard !decide (servicePaternity.Compliant ⟨2026, 12, 11⟩)

/-- Paternity leave for married fathers only: fails Art. 4(3). -/
def maritalPaternity : Regime := { minimal with paternityMaritalCondition := true }
#guard !decide (maritalPaternity.Compliant ⟨2026, 12, 11⟩)

/-- Parental leave of four months, all transferable: fails Art. 5(2). -/
def transferable : Regime := { minimal with nonTransferableMonths := 0, paid := ⟨0, 0⟩ }
#guard !decide (transferable.Compliant ⟨2026, 12, 11⟩)

/-- An 18-month qualifying period for parental leave: fails Art. 5(4). -/
def longService : Regime := { minimal with parentalServiceMonths := 18 }
#guard !decide (longService.Compliant ⟨2026, 12, 11⟩)

/-- Only one paid non-transferable month: fails Art. 8(1) even during the transition. -/
def onePaidMonth : Regime := { minimal with paid := ⟨1, 0⟩ }
#guard !decide (onePaidMonth.Compliant ⟨2023, 3, 1⟩)

-- Art. 20(2): the last two weeks unpaid are tolerated until 1 August 2024 only.
#guard decide (tailUnpaid.Compliant ⟨2024, 8, 1⟩)
#guard !decide (tailUnpaid.Compliant ⟨2024, 8, 2⟩)
-- Three unpaid weeks were never allowed.
#guard !decide (({ minimal with paid := ⟨2, 3⟩ } : Regime).Compliant ⟨2023, 3, 1⟩)
-- Three paid months with the last two weeks unpaid still pay two full months.
#guard decide (({ minimal with nonTransferableMonths := 3, paid := ⟨3, 2⟩ } : Regime).Compliant
  ⟨2026, 12, 11⟩)

/-- Paternity pay at half the earnings while sick pay is 70 %: fails Art. 8(2). -/
def lowPaternityPay : Regime := { minimal with paternityPayBp := 5000 }
#guard !decide (lowPaternityPay.Compliant ⟨2026, 12, 11⟩)
-- With an Art. 20(7) system the same pay is allowed.
#guard decide (nordic.Compliant ⟨2026, 12, 11⟩)
-- An Art. 20(7) system needs both 65 % and six months: 60 % is not enough.
#guard !decide (({ nordic with parentalPayBp := 6000 } : Regime).Compliant ⟨2026, 12, 11⟩)
#guard !decide (({ nordic with parentalPaidMonthsPerParent := 5 } : Regime).Compliant
  ⟨2026, 12, 11⟩)

/-- A nine-month service condition for the paternity pay: fails Art. 8(2). -/
def longPayCondition : Regime := { minimal with paternityPayPriorMonths := 9 }
#guard !decide (longPayCondition.Compliant ⟨2026, 12, 11⟩)

/-- Carers' leave of three days: fails Art. 6(1). -/
def shortCarers : Regime := { minimal with carersDays := 3 }
#guard !decide (shortCarers.Compliant ⟨2026, 12, 11⟩)
-- Art. 6(2): five days per case is allowed.
#guard decide (({ minimal with carersBasis := .perCase } : Regime).Compliant ⟨2026, 12, 11⟩)

-- Art. 7: no time off for force majeure, or a limit of zero, fails.
#guard !decide (({ minimal with forceMajeure := false } : Regime).Compliant ⟨2026, 12, 11⟩)
#guard !decide (({ minimal with forceMajeureLimit := some 0 } : Regime).Compliant ⟨2026, 12, 11⟩)

-- Art. 9: flexible working only for parents of children under six, or not for carers, or
-- after a year of service, fails.
#guard !decide (({ minimal with flexibleChildAge := 6 } : Regime).Compliant ⟨2026, 12, 11⟩)
#guard !decide (({ minimal with flexibleForCarers := false } : Regime).Compliant ⟨2026, 12, 11⟩)
#guard !decide (({ minimal with flexibleServiceMonths := 12 } : Regime).Compliant ⟨2026, 12, 11⟩)

-- Art. 5(3): an unreasonable notice period fails.
#guard !decide (({ minimal with evals := { noticeReasonable := false } } : Regime).Compliant
  ⟨2026, 12, 11⟩)

/-! ## Workers -/

/-- Contracts of a worker: two successive fixed-term contracts of seven and six months with the
    same employer (number 1), after five months elsewhere. -/
def contracts : List Contract := [⟨2, 5, false⟩, ⟨1, 7, true⟩, ⟨1, 6, true⟩]

-- Arts. 5(4) and 9(4): the fixed-term contracts with employer 1 add up to thirteen months.
#guard serviceWith 1 contracts == 13
-- Neither contract alone reaches the one-year condition, together they do.
#guard !parentalEligible minimal 7 3
#guard parentalEligible minimal (serviceWith 1 contracts) 3
-- The child must be under the specified age: not at eight under the minimal regime.
#guard !parentalEligible minimal 24 8
#guard parentalEligible generous 0 10

-- Art. 4: the new father has paternity leave, but not the pay under a six-month condition.
#guard paternityEligible minimal newFather
#guard !paternityPayEligible minimal newFather
#guard paternityPayEligible generous newFather
-- Art. 4(1): not a father or recognised second parent.
#guard !paternityEligible minimal { newFather with fatherOrSecondParent := false }

-- Art. 8(2): daily earnings of EUR 120, paid at 70 %: EUR 84, or EUR 70 under a EUR 70 ceiling.
#guard paternityAllowance minimal 12000 == 8400
#guard paternityAllowance { minimal with paternityPayCeiling := some 7000 } 12000 == 7000

-- Art. 19(2): one month taken under Directive 2010/18/EU in 2021 may be deducted.
#guard remainingParentalMonths { minimal with deductsOldLeave := true } 1 == 3
#guard remainingParentalMonths minimal 1 == 4

-- Art. 9: a parent of a seven-year-old with six months of service may request flexible
-- working; with five months not; a carer may; a parent of a nine-year-old may under the
-- generous regime only.
#guard mayRequestFlexible minimal (some 7) false 6
#guard !mayRequestFlexible minimal (some 7) false 5
#guard mayRequestFlexible minimal none true 6
#guard !mayRequestFlexible minimal (some 9) false 24
#guard mayRequestFlexible generous (some 9) false 0

/-! ## Dismissal (Art. 12) -/

/-- A father dismissed the week after his parental leave; he shows the timing, the employer
    offers no other ground. -/
def afterParental : DismissalCase :=
  { right := .parental, presumption := true, employerProvesOtherGrounds := false }
#guard afterParental.barredByArt12 {}

-- The employer proves a genuine redundancy of the whole department.
#guard !({ afterParental with employerProvesOtherGrounds := true } : DismissalCase).barredByArt12 {}

-- Inquisitorial proceedings (Art. 12(5)): no shift unless the Member State applies it; the
-- court then decides on its own findings.
#guard !({ afterParental with proceedings := .inquisitorial } : DismissalCase).barredByArt12 {}
#guard ({ afterParental with proceedings := .inquisitorial } : DismissalCase).barredByArt12
  { shiftInInquisitorial := true }
#guard ({ afterParental with proceedings := .inquisitorial, groundFound := true } :
  DismissalCase).barredByArt12 {}

-- A request for flexible working: dismissal ban, but no burden shift; the worker must prove
-- the ground.
#guard !({ afterParental with right := .flexible } : DismissalCase).barredByArt12 {}
#guard ({ afterParental with right := .flexible, groundFound := true } : DismissalCase).barredByArt12 {}

-- Time off for force majeure: outside Art. 12(1).
#guard !({ afterParental with right := .forceMajeure, groundFound := true } :
  DismissalCase).barredByArt12 {}

end EuLaw.Social.WorkLifeBalanceTests
