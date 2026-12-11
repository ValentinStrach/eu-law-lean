import EuLawLean.Migration.EmployerSanctions

/-!
# Directive 2009/52/EC (employer sanctions): tests

Invented but realistic cases checked with `#guard`: dates (Arts. 14, 16 to 18), the prohibition
and the obligations of employers (Arts. 3, 4), financial sanctions (Art. 5), back payments
(Art. 6), other measures (Art. 7), subcontracting (Art. 8), criminal offences and liability of
legal persons (Arts. 9, 11) and permits for victims (Art. 13(4)).
-/

namespace EuLaw.Migration.EmployerSanctions.Tests

open EuLaw.Time EuLaw.Migration.EmployerSanctions

/-! ## Dates (Arts. 14, 16, 17 and 18) -/

#guard entryIntoForce == ⟨2009, 7, 20⟩
#guard entryIntoForce < transpositionDeadline
#guard reportDue 0 == ⟨2014, 7, 20⟩ && reportDue 3 == ⟨2023, 7, 20⟩
-- Inspections of 2024 communicated on 30 June 2025 are in time, on 1 July 2025 they are late.
#guard inspectionReportTimely 2024 ⟨2025, 6, 30⟩
#guard !inspectionReportTimely 2024 ⟨2025, 7, 1⟩

/-! ## National laws -/

-- 2 000 plus 5 000 per worker, return costs charged separately, no option used.
def stateA : NationalLaw := { fineBase := 2000, finePerWorker := 5000 }

-- A flat sanction of 10 000 whatever the number of workers, with every option used.
def stateB : NationalLaw :=
  { fineBase := 10000, finePerWorker := 0, exemptPostponedRemoval := true,
    exemptLongTermResidents := true, returnCostsInFine := true, reducedForHouseholds := true,
    measuresSpareHouseholds := true }

#guard stateA.compliant && !stateB.compliant
#guard stateA.fine 1 == 7000 && stateA.fine 4 == 22000
#guard stateB.fine 1 == stateB.fine 4

/-! ## Prohibition and obligations of employers (Arts. 3 and 4) -/

def overstayer : Worker := { illegallyStaying := true }
def postponed : Worker := { illegallyStaying := true, postponedAndAllowedToWork := true }
def resident : Worker := { illegallyStaying := false, longTermResident := true }

#guard prohibited stateA overstayer && prohibited stateA postponed
#guard !prohibited stateB postponed
#guard !prohibited stateA resident

def allChecks : EmployerChecks := { permitPresented := true, copyKept := true, notified := true }
def noNotice : EmployerChecks := { permitPresented := true, copyKept := true, notified := false }

-- Forged permit checked in good faith: no liability (Art. 4(3)).
#guard !employerLiable stateA overstayer allChecks
-- Same, but the employer knew of the forgery.
#guard employerLiable stateA overstayer { allChecks with knewForgery := true }
-- Notification missing.
#guard employerLiable stateA overstayer noNotice
-- Notification is not required for long-term residents where the option is used.
#guard !notificationRequired stateB resident && notificationRequired stateA resident
#guard obligationsFulfilled stateB resident noNotice
#guard !obligationsFulfilled stateA resident noNotice

/-! ## Financial sanctions (Art. 5) -/

#guard returnCostsCharged stateA true && !returnCostsCharged stateA false
#guard !returnCostsCharged stateB true
#guard mayReduce stateB true false && !mayReduce stateB true true && !mayReduce stateB false false
#guard !mayReduce stateA true false

/-! ## Back payments (Art. 6) -/

-- No proof of pay or length: three months at a minimum wage of 1 800.
def caseA : BackPayFacts := { minimumWage := 1800, taxesAndContributions := 2100 }
#guard outstandingRemuneration caseA == 5400
#guard backPayment caseA == 7500

-- The worker proves eight months at 2 000 and received 6 000; sending costs of 50.
def caseB : BackPayFacts :=
  { minimumWage := 1800, provenPay := some 2000, provenMonths := some 8, alreadyPaid := 6000,
    taxesAndContributions := 4000, sendingCost := 50 }
#guard outstandingRemuneration caseB == 10000
#guard backPayment caseB == 14050

-- The employer proves one month only, fully paid.
#guard outstandingRemuneration { caseA with provenMonths := some 1, alreadyPaid := 1800 } == 0

/-! ## Other measures (Art. 7) -/

#guard measureAllowed stateA false false (.benefitsExclusion 60)
#guard !measureAllowed stateA false false (.contractExclusion 61)
-- Aid granted on 1 March 2024, illegal employment detected on 28 February 2025.
#guard measureAllowed stateA false false (.aidRecovery ⟨2024, 3, 1⟩ ⟨2025, 2, 28⟩)
-- Aid granted on 1 March 2024, detection on 2 March 2025: more than 12 months earlier.
#guard !measureAllowed stateA false false (.aidRecovery ⟨2024, 3, 1⟩ ⟨2025, 3, 2⟩)
#guard measureAllowed stateA false true .closure && !measureAllowed stateA false false .closure
-- Private household where Art. 7(2) is used.
#guard !measureAllowed stateB true true (.benefitsExclusion 12)
#guard measureAllowed stateB false true (.benefitsExclusion 12)

/-! ## Subcontracting (Art. 8) -/

#guard mayBeLiable true false false .directContractor
#guard !mayBeLiable true false false .upstreamContractor
#guard mayBeLiable true true false .upstreamContractor
#guard !mayBeLiable true true true .upstreamContractor
#guard !mayBeLiable true false true .directContractor
#guard !mayBeLiable false true false .directContractor
#guard mayBeLiable false false true .employer
-- Sanction of 7 000 for one worker in case B: the contractor answers for 17 050, not the taxes.
#guard contractorAmount (stateA.fine 1) caseB == 17050

/-! ## Criminal offences (Arts. 9, 11 and 13(4)) -/

#guard criminalOffence true { persistent := true }
#guard !criminalOffence false { persistent := true, minor := true }
#guard !criminalOffence true {}
#guard criminalOffence true { knownTraffickingVictim := true }
#guard !criminalOffence true { knownTraffickingVictim := true, chargedWithTrafficking := true }
#guard permitPossible true { exploitative := true } && permitPossible true { minor := true }
#guard !permitPossible true { significantNumber := true }

#guard legalPersonLiable true (some .control) false
#guard legalPersonLiable true none true
#guard !legalPersonLiable false (some .representation) true
#guard !legalPersonLiable true none false

end EuLaw.Migration.EmployerSanctions.Tests
