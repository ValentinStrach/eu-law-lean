import EuLawLean.Citizenship.FamilyMembers
import EuLawLean.Citizenship.Residence
import EuLawLean.Citizenship.PermanentResidence
import EuLawLean.Citizenship.EqualTreatment
import EuLawLean.Citizenship.Expulsion

/-!
# Directive 2004/38/EC: tests

Realistic personal histories with dates. Names and facts are invented; where a case of the
Court of Justice inspired the facts, it is named.
-/

namespace EuLaw.Citizenship.Tests

open EuLaw.Time EuLaw.Citizenship
open Continuity PermanentResidence Residence EqualTreatment Expulsion

/-! ## Family members (Arts. 2(2), 3(2), 7(4)) -/

section Family
open FamilyMembers

-- Coman / C-713/23: a same-sex spouse is a spouse.
#guard status { relation := .spouse } == .core
-- A registered partner in a host State that does not equate partnerships with marriage is only
-- facilitated (Art. 3(2)(b)); where it does, a family member.
#guard status { relation := .registeredPartner } == .facilitated
#guard status { relation := .registeredPartner, hostEquatesPartnership := true } == .core
-- Banger: a durable partner is facilitated, never core.
#guard status { relation := .durablePartner } == .facilitated
-- A child of 20 is core; at 22 only if dependent (Reyes: a dependent 25-year-old is core).
#guard status { relation := .descendant, age := 20 } == .core
#guard status { relation := .descendant, age := 22 } == .none
#guard status { relation := .descendant, age := 25, dependent := true } == .core
-- A stepchild of 17 through a registered partnership the host State does not recognise: only
-- if dependent or in the household (Art. 3(2)(a)).
#guard status { relation := .partnerDescendant, age := 17, viaRegisteredPartner := true,
                household := true } == .facilitated
-- A parent who is not dependent is outside the Directive; a dependent parent is core.
#guard status { relation := .ascendant, age := 70 } == .none
#guard status { relation := .ascendant, age := 70, dependent := true } == .core
-- Rahman: a dependent brother is facilitated.
#guard status { relation := .otherRelative, dependent := true } == .facilitated
-- Art. 7(4): the dependent parent of a student is facilitated only; a student's child of 19 who
-- is not dependent falls outside.
#guard statusForStudent { relation := .ascendant, dependent := true } == .facilitated
#guard statusForStudent { relation := .descendant, age := 19 } == .none
#guard statusForStudent { relation := .spouse } == .core

end Family

/-! ## Residence (Arts. 6, 7, 7(3), 10, 11, 13) -/

-- Dano: arrived 10 November 2010, economically inactive without resources.
#guard basis ⟨2010, 11, 10⟩ ⟨2011, 1, 15⟩ {} == .initial
#guard basis ⟨2010, 11, 10⟩ ⟨2011, 2, 10⟩ {} == .none
#guard basis ⟨2010, 11, 10⟩ ⟨2011, 6, 1⟩ { jobseekerWithChance := true } == .jobseeker
-- A student with insurance and a declaration; without insurance, no Art. 7(1)(c) right.
#guard basis ⟨2025, 9, 1⟩ ⟨2026, 3, 1⟩
  { enrolledStudent := true, sicknessInsurance := true, resourcesDeclaration := true } == .student
#guard basis ⟨2025, 9, 1⟩ ⟨2026, 3, 1⟩
  { enrolledStudent := true, resourcesDeclaration := true } == .none

-- G.M.A. (C-710/19): arrived on 1 January and registered on 1 February. In this example
-- the host State's reasonable period runs through 1 August. Regular job applications
-- establish a continuing search; there is not yet evidence of a genuine chance of engagement.
private def registeredSearch : RegisteredJobSearch := {
  registeredOn := ⟨2026, 2, 1⟩, reasonableThrough := ⟨2026, 8, 1⟩,
  continuingSearch := true, genuineChance := false }
private def jobseekerBasis (d : Date) (r : RegisteredJobSearch) (s : Situation := {}) :=
  basis ⟨2026, 1, 1⟩ d s (some r)

#guard !registeredSearch.protectedOn ⟨2026, 1, 31⟩
#guard registeredSearch.protectedOn ⟨2026, 2, 1⟩
#guard jobseekerBasis ⟨2026, 2, 1⟩ registeredSearch == .initial
#guard jobseekerBasis ⟨2026, 2, 1⟩ registeredSearch { unreasonableBurden := true } == .jobseeker
#guard jobseekerBasis ⟨2026, 4, 15⟩ registeredSearch == .jobseeker
#guard jobseekerBasis ⟨2026, 7, 31⟩ registeredSearch == .jobseeker
#guard jobseekerBasis ⟨2026, 8, 1⟩ registeredSearch == .jobseeker
#guard jobseekerBasis ⟨2026, 8, 2⟩ registeredSearch == .none
#guard jobseekerBasis ⟨2026, 8, 2⟩ { registeredSearch with genuineChance := true } == .jobseeker
#guard jobseekerBasis ⟨2026, 4, 15⟩ { registeredSearch with continuingSearch := false } == .none
#guard jobseekerBasis ⟨2026, 8, 2⟩ { registeredSearch with continuingSearch := false, genuineChance := true } == .none
-- A longer reasonable period may apply. The model does not cut it off at six months.
#guard jobseekerBasis ⟨2026, 8, 2⟩ { registeredSearch with reasonableThrough := ⟨2026, 9, 1⟩ } == .jobseeker
-- Supplying dated facts preserves the priority of retained worker status and family residence.
#guard jobseekerBasis ⟨2026, 4, 15⟩ registeredSearch { retainedStatus := true } == .economicallyActive
#guard jobseekerBasis ⟨2026, 4, 15⟩ registeredSearch { familyOfQualifyingCitizen := true } == .familyMember
-- Art. 24(2): the jobseeker's protection from removal does not itself require granting social assistance.
#guard socialAssistance { arrival := ⟨2026, 1, 1⟩, basis := jobseekerBasis ⟨2026, 4, 15⟩ registeredSearch }
  ⟨2026, 4, 15⟩ == .mayRefuse

-- Tarola: two weeks of work (1 to 14 July 2025), then involuntary unemployment: status kept
-- until 15 January 2026 (excluded).
def tarola : Employment := { firstDay := ⟨2025, 7, 1⟩, lastDay := ⟨2025, 7, 14⟩,
                             cessation := .unemployment }
#guard retention tarola == .untilDate ⟨2026, 1, 15⟩
#guard retainedOn tarola ⟨2026, 1, 14⟩
#guard !retainedOn tarola ⟨2026, 1, 15⟩
-- Not registered as a job-seeker: lost.
#guard retention { tarola with registered := false } == .lost
-- Two and a half years of work: retained without a time limit.
#guard retention { firstDay := ⟨2023, 1, 1⟩, lastDay := ⟨2025, 6, 30⟩,
                   cessation := .unemployment } == .indefinite
-- Exactly one year (1 January to 31 December 2024) is not "more than one year": point (c).
#guard retention { firstDay := ⟨2024, 1, 1⟩, lastDay := ⟨2024, 12, 31⟩,
                   cessation := .unemployment } == .untilDate ⟨2025, 7, 1⟩
-- One day more: point (b).
#guard retention { firstDay := ⟨2024, 1, 1⟩, lastDay := ⟨2025, 1, 1⟩,
                   cessation := .unemployment } == .indefinite
-- Saint Prix (pregnancy) and illness: retained; unrelated training after voluntary quitting: lost.
#guard retention { firstDay := ⟨2022, 1, 1⟩, lastDay := ⟨2022, 8, 31⟩, cessation := .illness }
  == .indefinite
#guard retention { firstDay := ⟨2022, 1, 1⟩, lastDay := ⟨2022, 8, 31⟩, cessation := .training }
  == .lost
#guard retention { firstDay := ⟨2022, 1, 1⟩, lastDay := ⟨2022, 8, 31⟩, cessation := .training,
                   relatedTraining := true } == .indefinite

-- Arts. 8(2), 9(2): a deadline of two months after arrival on 1 March 2026 is unlawful.
#guard !registrationDeadlineLawful ⟨2026, 3, 1⟩ ⟨2026, 5, 1⟩
#guard registrationDeadlineLawful ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩
-- Art. 10(1): application on Monday 12 January 2026; six months end Sunday 12 July 2026, so the
-- card must be issued by Monday 13 July 2026.
#guard Date.weekday ⟨2026, 7, 12⟩ == .sunday
#guard residenceCardDeadline [] ⟨2026, 1, 12⟩ == ⟨2026, 7, 13⟩
-- Art. 11(1): five years, or the citizen's shorter envisaged residence.
#guard residenceCardExpiry ⟨2026, 2, 3⟩ none == ⟨2031, 2, 3⟩
#guard residenceCardExpiry ⟨2026, 2, 3⟩ (some ⟨2028, 8, 31⟩) == ⟨2028, 8, 31⟩

-- Art. 13(2)(a): married 10 May 2020, in the host State from 1 January 2021.
#guard Divorce.retains { marriage := ⟨2020, 5, 10⟩, hostResidenceStart := ⟨2021, 1, 1⟩,
                         proceedings := ⟨2023, 6, 1⟩ }
#guard !Divorce.retains { marriage := ⟨2020, 5, 10⟩, hostResidenceStart := ⟨2021, 1, 1⟩,
                          proceedings := ⟨2023, 5, 1⟩ }
-- Domestic violence: retained whatever the duration.
#guard Divorce.retains { marriage := ⟨2022, 5, 10⟩, hostResidenceStart := ⟨2022, 6, 1⟩,
                         proceedings := ⟨2023, 5, 1⟩, difficultCircumstances := true }

/-! ## Permanent residence (Arts. 16, 17, 20) -/

/-- An absence, first and last day away included. -/
def away (a b : Date) (r : Reason := .ordinary) : Absence := ⟨a, b, r⟩

/-- An interruption of continuity. -/
def cut (a b : Date) (k : InterruptionKind) : Interruption := ⟨a, b, k⟩

-- Maria arrives in Belgium on 2 September 2019 and never leaves.
def maria : History := { arrival := ⟨2019, 9, 2⟩ }
#guard !maria.hasPR ⟨2024, 9, 1⟩
#guard maria.hasPR ⟨2024, 9, 2⟩

-- Jan arrives in the Netherlands on 15 March 2018: two holidays in year 2 (63 days in all) and
-- an Erasmus year (10 January to 20 December 2021, 345 days, an important reason).
def janAbsences : List Absence :=
  [away ⟨2019, 7, 1⟩ ⟨2019, 8, 15⟩,
   away ⟨2019, 12, 20⟩ ⟨2020, 1, 5⟩,
   away ⟨2021, 1, 10⟩ ⟨2021, 12, 20⟩ .important]
def jan : History := { arrival := ⟨2018, 3, 15⟩, absences := janAbsences }
#guard absentDays janAbsences none (yearStart ⟨2018, 3, 15⟩ 1) (yearStart ⟨2018, 3, 15⟩ 2)
  == 63
#guard jan.hasPR ⟨2023, 3, 15⟩
-- A second long absence for an important reason (posting, 1 February to 30 September 2022,
-- 242 days): only one may be disregarded, so the period from arrival is broken. A new period
-- runs from the return of the first one (21 December 2021) and is completed on 21 December
-- 2026.
def jan2 : History :=
  { arrival := ⟨2018, 3, 15⟩,
    absences := janAbsences ++ [away ⟨2022, 2, 1⟩ ⟨2022, 9, 30⟩ .important] }
#guard !jan2.hasPR ⟨2023, 3, 15⟩
#guard !jan2.hasPR ⟨2026, 12, 10⟩
#guard jan2.hasPR ⟨2026, 12, 21⟩

-- Ana arrives on 10 January 2015 and leaves for 7 months (1 March to 30 September 2017,
-- 214 days): continuity is broken; a new period from 1 October 2017 ends 1 October 2022.
def ana : History := { arrival := ⟨2015, 1, 10⟩, absences := [away ⟨2017, 3, 1⟩ ⟨2017, 9, 30⟩] }
#guard !ana.hasPR ⟨2020, 1, 10⟩
#guard !ana.hasPR ⟨2022, 9, 30⟩
#guard ana.hasPR ⟨2022, 10, 1⟩
-- A year of compulsory military service does not break it.
def anaMilitary : History :=
  { arrival := ⟨2015, 1, 10⟩, absences := [away ⟨2017, 3, 1⟩ ⟨2018, 2, 28⟩ .military] }
#guard anaMilitary.hasPR ⟨2020, 1, 10⟩
-- An illness abroad of 13 months is longer than 12 consecutive months: broken; a new period
-- runs from 1 April 2018.
def anaIllness : History :=
  { arrival := ⟨2015, 1, 10⟩, absences := [away ⟨2017, 3, 1⟩ ⟨2018, 3, 31⟩ .important] }
#guard !anaIllness.hasPR ⟨2020, 1, 10⟩
#guard anaIllness.hasPR ⟨2023, 4, 1⟩

-- Onuekwere: arrival 1 May 2010, imprisonment 1 February 2013 to 30 June 2014; the five years
-- run again from release.
def onuekwere : History :=
  { arrival := ⟨2010, 5, 1⟩,
    interruptions := [cut ⟨2013, 2, 1⟩ ⟨2014, 6, 30⟩ .imprisonment] }
#guard !onuekwere.hasPR ⟨2015, 5, 1⟩
#guard !onuekwere.hasPR ⟨2019, 6, 30⟩
#guard onuekwere.hasPR ⟨2019, 7, 1⟩

-- Art. 16(4): Pierre acquires permanent residence on 1 January 2013, then leaves from 1 June
-- 2014 to 31 December 2016: the right is lost on 1 June 2016 (two years away), and acquired
-- again on 1 January 2022 after five new years.
def pierre : History := { arrival := ⟨2008, 1, 1⟩, absences := [away ⟨2014, 6, 1⟩ ⟨2016, 12, 31⟩] }
#guard pierre.hasPR ⟨2013, 1, 1⟩
#guard pierre.hasPR ⟨2016, 5, 31⟩
#guard !pierre.hasPR ⟨2016, 6, 1⟩
#guard !pierre.hasPR ⟨2021, 12, 31⟩
#guard pierre.hasPR ⟨2022, 1, 1⟩
-- Back on 1 June 2016 exactly (two years, not more): kept.
def pierre2 : History := { arrival := ⟨2008, 1, 1⟩, absences := [away ⟨2014, 6, 1⟩ ⟨2016, 5, 31⟩] }
#guard pierre2.hasPR ⟨2017, 1, 1⟩

-- Art. 17(1)(a): retirement on 31 March 2026 after working since 1 January 2024 and residing
-- since 1 March 2022: permanent residence. Residing only since 1 June 2023: no, unless the
-- spouse is a national of the host State (Art. 17(2)).
#guard art17Retirement true ⟨2024, 1, 1⟩ ⟨2022, 3, 1⟩ ⟨2026, 3, 31⟩ false
#guard !art17Retirement true ⟨2024, 1, 1⟩ ⟨2023, 6, 1⟩ ⟨2026, 3, 31⟩ false
#guard art17Retirement true ⟨2024, 1, 1⟩ ⟨2023, 6, 1⟩ ⟨2026, 3, 31⟩ true
-- Art. 17(1)(b): incapacity after 26 months of residence; an accident at work after 3 months.
#guard art17Incapacity ⟨2024, 1, 15⟩ ⟨2026, 3, 20⟩ false false
#guard art17Incapacity ⟨2026, 1, 15⟩ ⟨2026, 4, 20⟩ true false
#guard !art17Incapacity ⟨2025, 1, 15⟩ ⟨2026, 4, 20⟩ false false
-- Art. 17(1)(c): a frontier worker after three years.
#guard art17Frontier ⟨2022, 9, 1⟩ ⟨2025, 9, 1⟩ true
#guard !art17Frontier ⟨2022, 9, 1⟩ ⟨2025, 8, 31⟩ true
-- Art. 17(4): death of a worker after two years of residence.
#guard art17Death ⟨2024, 5, 1⟩ ⟨2026, 5, 1⟩ false false
#guard !art17Death ⟨2024, 5, 1⟩ ⟨2026, 4, 30⟩ false false
-- Art. 20(1): permanent residence card applied for on 30 June 2026; 30 December 2026 is a
-- Wednesday.
#guard permanentCardDeadline [] ⟨2026, 6, 30⟩ == ⟨2026, 12, 30⟩
#guard permanentCardRenewal ⟨2026, 12, 30⟩ == ⟨2036, 12, 30⟩

/-! ## Equal treatment (Art. 24) -/

-- Alimanovic: a job-seeker after the retained status expired.
#guard socialAssistance { arrival := ⟨2010, 6, 1⟩, basis := .jobseeker } ⟨2012, 1, 1⟩
  == .mayRefuse
-- García-Nieto: first three months.
#guard socialAssistance { arrival := ⟨2026, 9, 1⟩, basis := .initial } ⟨2026, 11, 1⟩
  == .mayRefuse
-- Brey: a pensioner residing under Art. 7(1)(b): individual assessment.
#guard socialAssistance { arrival := ⟨2011, 3, 1⟩, basis := .selfSufficient } ⟨2012, 3, 1⟩
  == .individualAssessment
-- Vatsouras: a worker from day one; the spouse of a worker too.
#guard socialAssistance { arrival := ⟨2026, 11, 1⟩, basis := .economicallyActive }
  ⟨2026, 11, 20⟩ == .grant
#guard socialAssistance { arrival := ⟨2026, 11, 1⟩, basis := .familyMember,
                          familyOfWorker := true } ⟨2026, 11, 20⟩ == .grant
-- Förster: a student grant may be refused before permanent residence, not after.
#guard studentAid { arrival := ⟨2023, 9, 1⟩, basis := .student } == .mayRefuse
#guard studentAid { arrival := ⟨2018, 9, 1⟩, basis := .student, permanent := true } == .grant

/-! ## Expulsion (Arts. 27 to 32) -/

/-- A Union citizen with the given history. -/
def citizen (h : History) : Expulsion.Person := { unionCitizen := true, history := h }

-- Tsakouridis-like: a Greek national living in Germany since 1 August 1990, decision on
-- 15 June 2026.
def kostas : Expulsion.Person := citizen { arrival := ⟨1990, 8, 1⟩ }
#guard required kostas ⟨2026, 6, 15⟩ 40 == .imperative
-- With a four-month stay abroad in 2021, the overall assessment decides.
def kostasAbroad : Expulsion.Person :=
  citizen { arrival := ⟨1990, 8, 1⟩, absences := [away ⟨2021, 3, 1⟩ ⟨2021, 6, 30⟩] }
#guard required kostasAbroad ⟨2026, 6, 15⟩ 40 == .serious
#guard required { kostasAbroad with linksMaintained := true } ⟨2026, 6, 15⟩ 40 == .imperative
-- An absence more than 10 years before the decision is irrelevant.
#guard required (citizen { arrival := ⟨1990, 8, 1⟩, absences := [away ⟨2015, 3, 1⟩ ⟨2015, 6, 30⟩] })
  ⟨2026, 6, 15⟩ 40 == .imperative

-- B and Vomero (B): arrived 1 May 2004, permanent residence 1 May 2009, imprisoned from
-- 1 March 2014 to the decision on 1 June 2017: the 10 years need the overall assessment.
def bCase : Expulsion.Person :=
  citizen { arrival := ⟨2004, 5, 1⟩,
            interruptions := [cut ⟨2014, 3, 1⟩ ⟨2017, 5, 31⟩ .imprisonment] }
#guard bCase.history.hasPR ⟨2017, 6, 1⟩
#guard required bCase ⟨2017, 6, 1⟩ 35 == .serious
#guard required { bCase with linksMaintained := true } ⟨2017, 6, 1⟩ 35 == .imperative
-- B and Vomero (Vomero): more than 10 years of presence without permanent residence (here
-- residence from 1999 to 2007 did not meet Art. 7(1), Ziolkowski, so the five years only run
-- from 1 January 2008): no Art. 28(3)(a) protection, general level.
def vomero : Expulsion.Person :=
  citizen { arrival := ⟨1999, 1, 1⟩,
            interruptions := [cut ⟨1999, 1, 1⟩ ⟨2007, 12, 31⟩ .unlawfulResidence] }
#guard !vomero.history.hasPR ⟨2011, 6, 1⟩
#guard required vomero ⟨2011, 6, 1⟩ 50 == .general
#guard vomero.history.hasPR ⟨2013, 1, 1⟩

-- A third-country spouse with 12 years and permanent residence: serious grounds only.
def tcnSpouse : Expulsion.Person := { unionCitizen := false, history := { arrival := ⟨2014, 6, 1⟩ } }
#guard required tcnSpouse ⟨2026, 6, 1⟩ 40 == .serious
-- A Union citizen of 15 who arrived 2 years ago: imperative, unless expulsion is in the best
-- interests of the child; at 18, the day before the fifth anniversary, only general; on the
-- fifth anniversary, serious grounds (Art. 28(2)).
def teen : Expulsion.Person := citizen { arrival := ⟨2024, 9, 1⟩ }
#guard required teen ⟨2026, 9, 1⟩ 15 == .imperative
#guard required { teen with bestInterestsOfChild := true } ⟨2026, 9, 1⟩ 15 == .general
#guard required teen ⟨2029, 8, 31⟩ 18 == .general
#guard required teen ⟨2029, 9, 1⟩ 18 == .serious

-- P.I.: imperative grounds of public security allow the expulsion of a long-term resident.
#guard allowed kostas ⟨2026, 6, 15⟩ 40 { ground := .imperative, genuinePresentThreat := true }
#guard !allowed kostas ⟨2026, 6, 15⟩ 40 { ground := .serious, genuinePresentThreat := true }
-- Previous convictions alone (no present threat): never.
#guard !allowed teen ⟨2029, 8, 31⟩ 18 { ground := .imperative, genuinePresentThreat := false }

-- Art. 29(2), 30(3), 32(1).
#guard diseaseGround ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩
#guard !diseaseGround ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩
#guard !timeToLeaveLawful ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ false
#guard timeToLeaveLawful ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ false
#guard liftingApplicationFrom ⟨2023, 2, 28⟩ == ⟨2026, 2, 28⟩
#guard liftingDecisionDeadline [] ⟨2026, 3, 2⟩ == ⟨2026, 9, 2⟩

end EuLaw.Citizenship.Tests
