import EuLawLean.CriminalProcedure.Trafficking

/-!
# Directive 2011/36/EU: tests

Worked cases for `Trafficking.lean`. The cases are invented and typical of the situations the
Directive addresses (labour exploitation through debt bondage, a child recruited for begging, a
forced marriage, a newborn transferred after a surrogacy, a client of a trafficked person, a
company profiting from forced labour).
-/

namespace EuLaw.CriminalProcedure.TraffickingTests

open EuLaw.Time EuLaw.CriminalProcedure.Trafficking
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)

/-! ## Dates, versions and addressees (Arts. 21 to 25) -/

-- Art. 24: in force on publication, 15 April 2011; Art. 22(1): transposition 6 April 2013.
#guard entryIntoForce == ⟨2011, 4, 15⟩
#guard transpositionDeadline == ⟨2013, 4, 6⟩
-- Directive 2024/1712: in force 14 July 2024, transposition 15 July 2026.
#guard amendmentInForce == ⟨2024, 7, 14⟩
#guard obligationsVersion ⟨2013, 4, 5⟩ == none
#guard obligationsVersion ⟨2013, 4, 6⟩ == some .original
#guard obligationsVersion ⟨2026, 7, 14⟩ == some .original
#guard obligationsVersion ⟨2026, 7, 15⟩ == some .amended2024
#guard obligationsVersion ⟨2026, 12, 11⟩ == some .amended2024
-- Art. 23: reports.
#guard amendedReportDue == ⟨2030, 7, 15⟩
-- Art. 25 and the recitals: Denmark not bound, Ireland bound; Art. 21.
#guard !bound .denmark
#guard bound .ireland
#guard frameworkDecisionReplaced .otherMemberState

/-! ## Art. 2: the offence -/

-- Debt bondage: a worker recruited abroad, deceived about pay, who accepted the job.
def debtBondage : Conduct :=
  { act := some .recruitment, intentional := true, means := [.deception, .otherCoercion],
    noRealAlternative := false, purpose := .forcedLabourOrServices, victimAge := 34,
    surrogateMotherAge := none, victimConsent := true }

#guard mustBePunishable .amended2024 debtBondage
#guard consentIrrelevant .amended2024 debtBondage
-- A general consent defence would acquit; the Directive requires punishment.
#guard !withConsentDefence (mustBePunishable .amended2024) debtBondage

-- An undocumented worker with no real alternative, abused: a means under Art. 2(2).
def vulnerableWorker : Conduct :=
  { debtBondage with means := [.abuseOfVulnerability], noRealAlternative := true }

#guard mustBePunishable .amended2024 vulnerableWorker
#guard !mustBePunishable .amended2024 { vulnerableWorker with noRealAlternative := false }

-- A 15-year-old recruited for begging with no means at all: Art. 2(5).
def childBegging : Conduct :=
  { act := some .recruitment, intentional := true, means := [], noRealAlternative := false,
    purpose := .forcedLabourOrServices, victimAge := 15, surrogateMotherAge := none,
    victimConsent := true }

#guard mustBePunishable .original childBegging
#guard mustBePunishable .amended2024 childBegging
-- The same facts with an adult: no means, nothing the Directive requires.
#guard !mustBePunishable .amended2024 { childBegging with victimAge := 18 }

-- An adult transported to a forced marriage by threats.
def forcedMarriage : Conduct :=
  { debtBondage with act := some .transportation, means := [.threatOfForce], purpose := .forcedMarriage, victimAge := 22 }

#guard mustBePunishable .amended2024 forcedMarriage
-- The original wording does not list forced marriage as such (recital 6 of 2024/1712: it could
-- fall under a form listed in 2011, which would then be charged).
#guard !mustBePunishable .original forcedMarriage

-- Illegal adoption by payment to the person having control over a child.
def illegalAdoption : Conduct :=
  { act := some .exchangeOfControl, intentional := true, means := [.paymentsToControllingPerson],
    noRealAlternative := false, purpose := .illegalAdoption, victimAge := 1,
    surrogateMotherAge := none, victimConsent := false }

#guard mustBePunishable .amended2024 illegalAdoption

-- Surrogacy: adult surrogate mother deceived; newborn transferred without means.
def deceivedSurrogate : Conduct :=
  { debtBondage with purpose := .surrogacy, victimAge := 27, surrogateMotherAge := some 27, means := [.deception] }

#guard mustBePunishable .amended2024 deceivedSurrogate
#guard !mustBePunishable .amended2024 newbornSurrogacy
#guard !mustBePunishable .amended2024 { deceivedSurrogate with means := [] }
-- A 17-year-old surrogate mother: no means needed.
#guard mustBePunishable .amended2024 { deceivedSurrogate with means := [], victimAge := 17, surrogateMotherAge := some 17 }

-- A form added by national law only is not required by the Directive.
#guard !mustBePunishable .amended2024 { debtBondage with purpose := .other }
-- No act, no intent: not required.
#guard !mustBePunishable .amended2024 { debtBondage with act := none }
#guard !mustBePunishable .amended2024 { debtBondage with intentional := false }

/-! ## Arts. 3 and 4: participation and penalties -/

#guard participationPunishable .attempt
#guard minMaxYears .trafficking [] false == some 5
#guard minMaxYears .trafficking [] true == some 10
#guard minMaxYears .trafficking [.criminalOrganisation] false == some 10
#guard minMaxYears .ancillary [] false == none
#guard minMaxYears .useOfServices [] false == none
-- A national maximum of 8 years: fine for the basic offence, too low with a gang.
#guard nationalMaxCompliant .trafficking [] false 8
#guard !nationalMaxCompliant .trafficking [.criminalOrganisation] false 8
#guard nationalMaxCompliant .trafficking [.endangeredLife, .seriousViolenceOrHarm] true 12
-- Art. 4(3): the ICT circumstance only since 2024/1712.
#guard nationalAggravating .original == [.publicOfficial]
#guard (nationalAggravating .amended2024).length == 2

/-! ## Arts. 5 and 6: a company profiting from forced labour -/

def farmCompany : EntityCase :=
  { hasLegalPersonality := true, stateAuthority := false, internationalOrganisation := false,
    offence := .trafficking, forBenefit := true, leader := some .decisions,
    lackOfSupervision := false }

#guard legalPersonLiable .amended2024 farmCompany
-- Art. 5(2): a foreman acting under lax supervision.
#guard legalPersonLiable .amended2024 { farmCompany with leader := none, lackOfSupervision := true }
#guard !legalPersonLiable .amended2024 { farmCompany with leader := none }
-- Art. 5(4): a municipality exercising public authority is excluded.
#guard !legalPersonLiable .amended2024 { farmCompany with stateAuthority := true }
-- Art. 18a(1) offence: liability only under the amended wording.
#guard legalPersonLiable .amended2024 { farmCompany with offence := .useOfServices }
#guard !legalPersonLiable .original { farmCompany with offence := .useOfServices }
-- Art. 6(2): fines mandatory, the rest optional.
#guard art6Compliant [.fine, .closure]
#guard !art6Compliant [.closure, .windingUp]
#guard art6Compliant [.fine, .publication]
#guard (listedOptional .original).length == 5
#guard (listedOptional .amended2024).length == 8

/-! ## Arts. 8 to 10 -/

-- Art. 8: a victim forced to transport drugs.
#guard mayRefrainFromProsecuting true true
#guard !mayRefrainFromProsecuting true false
#guard art9_1Compliant false true
#guard !art9_1Compliant true true
-- Art. 9(2): a child born on 3 March 2010 comes of age on 3 March 2028.
#guard majorityDate ⟨2010, 3, 3⟩ == ⟨2028, 3, 3⟩
-- Art. 10: offence partly in the territory, or by a national abroad.
#guard jurisdictionRequired .amended2024 .trafficking [.territory]
#guard jurisdictionRequired .amended2024 .useOfServices [.offenderNational]
#guard !jurisdictionRequired .original .useOfServices [.offenderNational]
#guard !jurisdictionRequired .amended2024 .trafficking [.victimNationalOrResident]
#guard mustInformCommission .victimNationalOrResident true
#guard !mustInformCommission .offenderNational true
#guard art10_3Rule .trafficking .offenderNational == .mustBeWaived
#guard art10_3Rule .ancillary .offenderResident == .mayBeWaived
#guard art10_3Rule .useOfServices .offenderNational == .notAddressed

/-! ## Arts. 11 to 17: victims -/

#guard assistanceProvided true false true
#guard !assistanceProvided false true true
#guard !assistanceProvided true true false
#guard art11_5Compliant true [.accommodation, .materialAssistance, .medicalTreatment, .counsellingAndInformation, .translationInterpretation]
#guard !art11_5Compliant false [.accommodation, .medicalTreatment]
#guard art11aCompliant false
#guard adultLegalAidFree false
#guard !childLegalAidFree true
-- Art. 13(2): age unknown, appears to be 16.
#guard presumedChildForAssistance none true
#guard !presumedChildForAssistance (some 19) true
#guard guardianRequired true true true
#guard representativeRequired true false true
#guard !representativeRequired false true true

def goodInterviews : ChildInterviews := ⟨true, true, true, true, true, true⟩

#guard goodInterviews.compliant
#guard !({ goodInterviews with limitedNumber := false }).compliant
#guard unaccompaniedGuardian true true
#guard compensationAccess true

/-! ## Art. 18a: a client who knew -/

def client : ServiceUse := ⟨true, true, true, true⟩

#guard userOffence .amended2024 client
#guard !userOffence .amended2024 { client with knowsVictim := false }
#guard !userOffence .original client

/-! ## Arts. 19, 19a and 19b -/

#guard art19Compliant true true [.trendAssessment, .measuringResults, .reporting, .programmes]
#guard !art19Compliant true true [.trendAssessment, .reporting]
#guard !art19Compliant true false mandatoryTasks
-- Art. 19a(3): statistics for 2026 by 30 September 2027, at the latest 31 December 2027.
#guard statisticsDue 2026 == ⟨2027, 9, 30⟩
#guard statisticsOnTime 2026 true ⟨2027, 9, 30⟩
#guard !statisticsOnTime 2026 true ⟨2027, 10, 15⟩
#guard statisticsOnTime 2026 false ⟨2027, 12, 31⟩
#guard !statisticsOnTime 2026 false ⟨2028, 1, 1⟩
-- Art. 19b: plan adopted 1 March 2028, communicated by 1 June 2028, reviewed by 1 March 2033.
#guard actionPlanCommunicationDue ⟨2028, 3, 1⟩ == ⟨2028, 6, 1⟩
#guard actionPlanReviewDue ⟨2028, 3, 1⟩ == ⟨2033, 3, 1⟩
#guard decide (⟨2028, 3, 1⟩ ≤ actionPlanDeadline)

end EuLaw.CriminalProcedure.TraffickingTests
