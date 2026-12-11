import EuLawLean.Social.FixedTermWork

/-!
# Tests: Directive 1999/70/EC (fixed-term work)

Invented cases: a replacement teacher, an apprentice, an agency worker, a bonus paid pro rata,
pension schemes, seniority rules, national regimes under Clause 5 (a cap on renewals, a cap on
total duration, objective reasons alone, a Greek-style 20 working-day definition of
"successive" as in C-212/04 Adeneler), vacancy notices, headcounts and the dates of Arts. 2
and 3. Regimes describe no particular Member State unless stated.
-/

namespace EuLaw.Social.FixedTermWorkTests

open EuLaw.Time EuLaw.Social.FixedTermWork

/-! ## Scope (Clauses 2 and 3) -/

/-- A replacement teacher hired until the return of a colleague (Clause 3(1), specific event). -/
def teacher : Worker := { end_ := some .specificEvent }

#guard teacher.inScope {}
/- A permanent teacher is not a fixed-term worker. -/
#guard !({ teacher with end_ := none } : Worker).inScope {}
/- A worker placed by a temporary-work agency is outside the agreement. -/
#guard !({ teacher with direct := false } : Worker).inScope {}
/- An apprentice: in scope unless the Member State uses Clause 2(2)(a). -/
#guard ({ teacher with initialTraining := true } : Worker).inScope {}
#guard !({ teacher with initialTraining := true } : Worker).inScope
  { excludeInitialTraining := true }
/- The Clause 2(2)(a) option does not reach a public retraining programme (Clause 2(2)(b)). -/
#guard ({ teacher with publicProgramme := true } : Worker).inScope
  { excludeInitialTraining := true }
#guard !({ teacher with publicProgramme := true } : Worker).inScope
  { excludePublicProgrammes := true }

/- Clause 3(2): the comparator. -/
#guard comparator true true == .sameEstablishment
#guard comparator false true == .collectiveAgreement
#guard comparator false false == .nationalLaw

/-! ## Non-discrimination (Clause 4) -/

/-- An annual bonus of 1 200 euros for permanent staff; the fixed-term worker worked 182 of 365
    days and received 500 euros. Pro rata temporis gives 598.35 euros, rounded down. -/
def bonus : Condition :=
  { fixedTerm := 50000, permanent := 120000, proRata := true, daysWorked := 182,
    referenceDays := 365 }

#guard bonus.entitlement == 59835
#guard !bonus.complies
#guard ({ bonus with fixedTerm := 59835 } : Condition).complies
/- Justified on objective grounds: no breach (Clause 4(1)). -/
#guard ({ bonus with objectiveGrounds := true } : Condition).complies
/- A difference not due to the fixed term (for example, a performance criterion). -/
#guard ({ bonus with solelyFixedTerm := false } : Condition).complies

/- Impact (C-268/06): an occupational pension depending on the employment relationship is an
   employment condition, a statutory social security pension is not. -/
#guard !({ kind := .occupationalPension, fixedTerm := 0, permanent := 30000 } : Condition).complies
#guard ({ kind := .statutorySocialSecurityPension, fixedTerm := 0, permanent := 30000 } :
  Condition).complies
/- Impact: Clause 4(1) is directly effective, Clause 5(1) is not. -/
#guard Clause.clause4_1.directlyEffective && !Clause.clause5_1.directlyEffective

/- Clause 4(4): a seniority step after 24 months for permanent staff and 36 for fixed-term
   staff breaches the clause without objective grounds; 24 and 24 complies; a shorter period
   for fixed-term staff is more favourable (Clause 8(1)). -/
#guard !({ permanentMonths := 24, fixedTermMonths := 36 } : ServiceQualification).complies
#guard ({ permanentMonths := 24, fixedTermMonths := 36, objectiveGrounds := true } :
  ServiceQualification).complies
#guard ({ permanentMonths := 24, fixedTermMonths := 24 } : ServiceQualification).complies
#guard ({ permanentMonths := 24, fixedTermMonths := 12 } : ServiceQualification).complies

/-! ## Successive contracts (Clause 5) -/

/- No measure at all: never compliant (Clause 5(1)). -/
#guard !({ converts := true } : Regime).complies
/- Equivalent legal measures already in national law. -/
#guard ({ equivalentMeasures := true, converts := true } : Regime).complies

/-- At most two years in total and three renewals, no gap limit, conversion on abuse. -/
def capRegime : Regime := { maxTotalDays := some 730, maxRenewals := some 3, converts := true }

#guard capRegime.complies

/-- Six-month contracts from 1 January 2024, back to back. -/
def sixMonths : List Contract :=
  [⟨⟨2024, 1, 1⟩, ⟨2024, 6, 30⟩, .none⟩, ⟨⟨2024, 7, 1⟩, ⟨2024, 12, 31⟩, .none⟩,
   ⟨⟨2025, 1, 1⟩, ⟨2025, 6, 30⟩, .none⟩, ⟨⟨2025, 7, 1⟩, ⟨2025, 12, 31⟩, .none⟩,
   ⟨⟨2026, 1, 1⟩, ⟨2026, 6, 30⟩, .none⟩]

/- Four contracts (three renewals, 731 days in 2024 and 2025) already exceed 730 days. -/
#guard capRegime.abusive (sixMonths.take 4)
#guard !capRegime.abusive (sixMonths.take 3)
/- With a 1 000-day cap the fifth contract (a fourth renewal) breaches the renewal limit. -/
#guard !({ capRegime with maxTotalDays := some 1000 } : Regime).abusive (sixMonths.take 4)
#guard ({ capRegime with maxTotalDays := some 1000 } : Regime).abusive sixMonths
#guard capRegime.convertsToIndefinite sixMonths
/- Without conversion or another effective sanction, the regime fails Adeneler, operative
   part 3. -/
#guard !({ capRegime with converts := false } : Regime).complies

/- Objective reasons alone: renewals on concrete circumstances are never abusive, however many;
   a renewal on a general statutory authorisation is (Adeneler, operative part 1). -/
def reasonsRegime : Regime := { objectiveReasons := true, converts := true }

#guard reasonsRegime.complies
#guard !reasonsRegime.abusive (sixMonths.map fun c => { c with reason := .concreteCircumstances })
#guard reasonsRegime.abusive (sixMonths.map fun c => { c with reason := .generalStatute })
/- The first contract needs no reason: only renewals do. -/
#guard !reasonsRegime.abusive (sixMonths.take 1)
/- A national law that accepts general statutory authorisations finds no abuse, but has no
   valid Clause 5(1) measure. -/
#guard !({ reasonsRegime with generalStatuteSuffices := true } : Regime).abusive
  (sixMonths.map fun c => { c with reason := .generalStatute })
#guard !({ reasonsRegime with generalStatuteSuffices := true } : Regime).complies

/-! ## The definition of "successive" (Clause 5(2)(a), Adeneler) -/

/- A contract ending on Friday 30 January 2026 and one starting on Monday 2 March 2026: 30
   calendar days and 20 working days (2 to 27 February) in between. Starting on Tuesday 3 March
   makes 21 working days. -/
#guard gap .calendarDays ⟨2026, 1, 30⟩ ⟨2026, 3, 2⟩ == 30
#guard gap .workingDays ⟨2026, 1, 30⟩ ⟨2026, 3, 2⟩ == 20
#guard gap .workingDays ⟨2026, 1, 30⟩ ⟨2026, 3, 3⟩ == 21
/- Back to back: no gap. -/
#guard gap .workingDays ⟨2026, 1, 30⟩ ⟨2026, 1, 31⟩ == 0

/-- A Greek-style rule as in Adeneler: successive only if separated by at most 20 working days,
    with at most three renewals. -/
def greek : Regime :=
  { maxRenewals := some 3, maxGap := some 20, gapUnit := .workingDays, converts := true }

#guard greek.successive ⟨2026, 1, 30⟩ ⟨2026, 3, 2⟩
#guard !greek.successive ⟨2026, 1, 30⟩ ⟨2026, 3, 3⟩
#guard !greek.complies
#guard !({ greek with maxGap := some 28, gapUnit := .calendarDays } : Regime).complies
#guard ({ greek with maxGap := some 90, gapUnit := .calendarDays } : Regime).complies

/-- Five eight-month contracts, each followed by a break of 21 working days or more (as in the
    facts of Adeneler, para 24, where breaks were of at least 22 days). -/
def eightMonths : List Contract :=
  [⟨⟨2021, 5, 3⟩, ⟨2021, 12, 31⟩, .none⟩, ⟨⟨2022, 2, 1⟩, ⟨2022, 9, 30⟩, .none⟩,
   ⟨⟨2022, 11, 1⟩, ⟨2023, 6, 30⟩, .none⟩, ⟨⟨2023, 8, 1⟩, ⟨2024, 3, 31⟩, .none⟩,
   ⟨⟨2024, 5, 2⟩, ⟨2024, 12, 31⟩, .none⟩]

/- Every break escapes the Greek-style definition, so five years of contracts are not abusive;
   with a 90-day definition the four renewals breach the limit of three. -/
#guard !greek.abusive eightMonths
#guard ({ greek with maxGap := some 90, gapUnit := .calendarDays } : Regime).abusive eightMonths

/-! ## Clauses 6 to 8 -/

#guard VacancyNotice.generalAnnouncement.complies
#guard !VacancyNotice.none.complies
#guard trainingComplies false false
#guard !trainingComplies false true
/- Clause 7(1): 45 permanent and 6 fixed-term workers reach a threshold of 50. -/
#guard thresholdReached 50 45 6
#guard !thresholdReached 50 45 4
#guard informationComplies false false
/- Clause 8(3): lowering protection to implement the agreement is not allowed; for another
   reason, or raising it (Clause 8(1)), it is. -/
#guard !changeComplies 10 8 .implementationOfAgreement
#guard changeComplies 10 8 .other
#guard changeComplies 8 10 .implementationOfAgreement

/-! ## Dates (Arts. 2 and 3) -/

#guard inForce == ⟨1999, 7, 10⟩
#guard transpositionDeadline false true == ⟨2001, 7, 10⟩
#guard transpositionDeadline true false == ⟨2001, 7, 10⟩
#guard transpositionDeadline true true == ⟨2002, 7, 10⟩

end EuLaw.Social.FixedTermWorkTests
