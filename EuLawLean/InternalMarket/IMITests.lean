import EuLawLean.InternalMarket.IMI

/-!
# Regulation (EU) No 1024/2012 (IMI Regulation): tests

Realistic cases run through `EuLaw.InternalMarket.IMI`: the Annex and its amendments, the roles
and access rights of IMI actors, the retention schedule of Arts. 14, 15 and 29, the 30 days of
Art. 19 compared with the GDPR month, national use and exchanges with third countries.
-/

namespace EuLaw.InternalMarket.IMITests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.InternalMarket.IMI

/-! ## Dates (Arts. 27, 30, Annex point 16) -/

-- Art. 30: published on 14 November 2012, in force on 4 December 2012.
#guard inForce == ⟨2012, 12, 4⟩
#guard decision2008_49RepealedFrom == ⟨2012, 12, 4⟩
-- Regulation (EU) 2026/2697 enters into force on 10 March 2027.
#guard point16From == ⟨2027, 3, 10⟩

/-! ## Scope and the Annex (Art. 3) -/

-- Today the Annex has 15 points; point 16 is added on 10 March 2027.
#guard (annexOn ⟨2026, 12, 11⟩).length == 15
#guard (annexOn ⟨2027, 3, 10⟩).length == 16
-- Annex point 1: mutual assistance under Chapter VI of the Services Directive goes through IMI.
#guard inScope ⟨2026, 12, 11⟩ (.annex .servicesDirective "Chapter VI")
-- Annex point 1: a new requirement under Art. 15(7) goes through IMI unless it is notified
-- under Directive 98/34/EC.
#guard inScope ⟨2026, 12, 11⟩ (.annex .servicesDirective "Art. 15(7)")
#guard !inScope ⟨2026, 12, 11⟩ (.annex .servicesDirective "Art. 15(7)" true)
-- Annex point 2: the alert mechanism of Art. 56a of Directive 2005/36/EC and the European
-- professional card (Arts. 4a to 4e) go through IMI; Art. 4f is not listed.
#guard inScope ⟨2026, 12, 11⟩ (.annex .professionalQualifications "Art. 56a")
#guard inScope ⟨2026, 12, 11⟩ (.annex .professionalQualifications "Art. 4c")
#guard !inScope ⟨2026, 12, 11⟩ (.annex .professionalQualifications "Art. 4f")
-- Annex point 11: the GDPR one-stop-shop and consistency procedures, but not Art. 67.
#guard inScope ⟨2026, 12, 11⟩ (.annex .gdpr "Art. 60")
#guard inScope ⟨2026, 12, 11⟩ (.annex .gdpr "Art. 70(1)")
#guard !inScope ⟨2026, 12, 11⟩ (.annex .gdpr "Art. 67")
-- Annex point 15: Art. 18(8) of Regulation 1071/2009 on road transport operators.
#guard inScope ⟨2026, 12, 11⟩ (.annex .roadTransportOperators "Art. 18(8)")
-- Annex point 16: posting declarations through the public interface, from 10 March 2027.
#guard !inScope ⟨2027, 1, 15⟩ (.annex .postingPublicInterface "Art. 6")
#guard inScope ⟨2027, 4, 1⟩ (.annex .postingPublicInterface "Art. 6")
-- Arts. 3(1)(b) and 4(1): a pilot project needs its implementing act.
#guard inScope ⟨2026, 12, 11⟩ (.pilot true)
#guard !inScope ⟨2026, 12, 11⟩ (.pilot false)
-- Art. 29(3): the e-commerce pilot needs no implementing act under Art. 4(1).
#guard inScope ⟨2026, 12, 11⟩ .ecommercePilot
-- Art. 3(2): the SOLVIT Recommendation stays non-binding.
#guard !mandatoryThroughIMI .solvitRecommendation
#guard mandatoryThroughIMI .postingEnforcement
-- Art. 29(3): e-commerce pilot launched on 31 March 2026, evaluation by 31 March 2028.
#guard ecommercePilotEvaluationDue ⟨2026, 3, 31⟩ == ⟨2028, 3, 31⟩

/-! ## IMI actors (Arts. 5 to 8, 21) -/

-- Art. 8(1)(c): the Commission registers the national IMI coordinator.
#guard registeredBy .nationalCoordinator == some .commission
-- Art. 6(1)(a): a regional chamber of architects is registered by the national coordinator.
#guard registeredBy .competentAuthority == some .nationalCoordinator
-- Art. 8(1)(f): the European Labour Authority gets access from the Commission.
#guard registeredBy .unionBody == some .commission
-- Art. 6(1), (2): one national coordinator plus a regional coordinator is valid; none, or two
-- national coordinators, is not.
#guard appointmentsValid [.nationalCoordinator, .additionalCoordinator, .additionalCoordinator]
#guard !appointmentsValid [.additionalCoordinator]
#guard !appointmentsValid [.nationalCoordinator, .competentAuthority]
-- Arts. 6(4), 7(3): coordinators and competent authorities are controllers.
#guard declaredController .competentAuthority && declaredController .additionalCoordinator
-- Art. 6(4): a coordinator acting as competent authority.
#guard accessRole .nationalCoordinator true == .competentAuthority
#guard accessRole .nationalCoordinator false == .nationalCoordinator
#guard accessRole .commission true == .commission
-- Art. 8(3): the Commission stays out of a request on a doctor's qualifications.
#guard !commissionMayParticipate true false false
-- Art. 29(2): it may continue to handle SOLVIT cases.
#guard commissionMayParticipate true false true
-- Art. 21: the EDPS supervises the Commission, a national authority supervises a ministry.
#guard supervisor .commission == .edps
#guard supervisor .competentAuthority == .nationalSupervisoryAuthority

/-! ## Access rights and purpose (Arts. 9, 12, 13) -/

-- Art. 9: an official of the requested authority reads the data of a nurse in the procedure.
def nurseRequest : AccessCase := { accessor := .user .competentAuthority }
#guard mayAccess nurseRequest
-- Art. 9(6): an authority that does not take part in the procedure cannot.
#guard !mayAccess { nurseRequest with participates := false }
-- Art. 9(4): no need to know.
#guard !mayAccess { nurseRequest with needToKnow := false }
-- Art. 9(3): no access rights in the internal market area concerned.
#guard !mayAccess { nurseRequest with areaGranted := false }
-- Art. 5(j): data blocked after closure are no longer visible.
#guard !mayAccess { nurseRequest with blocked := true }
-- Art. 9(1): a person not registered as IMI user.
#guard !mayAccess { nurseRequest with registered := false }
-- Arts. 9(1), 12: a posting undertaking filing a declaration is an external actor.
#guard !mayAccess { accessor := .external }
-- Art. 12: external interaction for an access request by a data subject is allowed.
#guard externalInteractionAllowed [.dataSubjectRequest]
#guard !externalInteractionAllowed []
-- Art. 29(2): the SOLVIT facility for citizens and businesses continues.
#guard externalInteractionAllowed [.solvitFacility]
-- Art. 9(5): use for an incompatible purpose only where national law provides for it.
#guard !useAllowed false false false false
#guard useAllowed false false true false
-- Art. 13: data submitted by a data subject only for the purpose of submission.
#guard !useAllowed false true true true

/-! ## Retention (Arts. 14, 15, 29) -/

-- Art. 14(1): request on a pharmacist's diploma, closed on 15 January 2026.
def diplomaCheck : Procedure := { closure := ⟨2026, 1, 15⟩ }
-- Blocked at the latest after 15 July 2026, deleted after 15 January 2029.
#guard Date.ofDays (blockDay diplomaCheck) == ⟨2026, 7, 15⟩
#guard statusAt diplomaCheck ⟨2026, 7, 15⟩ == .active
#guard statusAt diplomaCheck ⟨2026, 7, 16⟩ == .blocked
#guard statusAt diplomaCheck ⟨2029, 1, 15⟩ == .blocked
#guard statusAt diplomaCheck ⟨2029, 1, 16⟩ == .deleted
-- Art. 14(1): no longer necessary on 1 March 2026, blocked from 2 March 2026.
def diplomaEarly : Procedure := { diplomaCheck with noLongerNecessary := some ⟨2026, 3, 1⟩ }
#guard statusAt diplomaEarly ⟨2026, 3, 2⟩ == .blocked
-- Art. 29(2): a SOLVIT case closed on 31 August 2026: 18 months end on 29 February 2028.
def solvitCase : Procedure := { closure := ⟨2026, 8, 31⟩, period := .solvit }
#guard Date.ofDays (blockingCap solvitCase) == ⟨2028, 2, 29⟩
#guard statusAt solvitCase ⟨2028, 2, 29⟩ == .active
#guard statusAt solvitCase ⟨2028, 3, 1⟩ == .blocked
-- Art. 14(1) second subparagraph: an act listed in the Annex provides for 24 months: capped
-- at 18; one providing for 12 months gives 12.
#guard (ExtendedPeriod.annexAct 24).capMonths == 18
#guard (ExtendedPeriod.annexAct 12).capMonths == 12
-- Art. 29(4): a period of three months decided under Art. 36 of the Services Directive.
#guard (ExtendedPeriod.servicesDirectiveArt36 3).capMonths == 3
-- Art. 14(5): early deletion on 1 June 2026 at the request of the authority, with consent.
def erased : Procedure :=
  { diplomaCheck with
    earlyDeletion := some { requested := ⟨2026, 6, 1⟩, dataSubjectConsent := true } }
#guard statusAt erased ⟨2026, 6, 2⟩ == .deleted
-- Without the data subject's consent the request has no effect.
def notErased : Procedure :=
  { diplomaCheck with
    earlyDeletion := some { requested := ⟨2026, 6, 1⟩, dataSubjectConsent := false } }
#guard statusAt notErased ⟨2026, 6, 2⟩ == .active
-- Art. 14(2): a repository of the SOLVIT Recommendation is not lawful: normal schedule.
def solvitRepository : Procedure :=
  { solvitCase with
    repository := some
      { act := .solvitRecommendation, dataSubjectConsent := true, providedByAct := false,
        neededUntil := ⟨2035, 1, 1⟩ } }
#guard statusAt solvitRepository ⟨2030, 1, 1⟩ == .deleted
-- Art. 14(2): a binding act providing for a repository keeps the data while needed.
#guard statusAt repositoryExample ⟨2034, 12, 31⟩ == .inRepository
#guard statusAt repositoryExample ⟨2035, 1, 2⟩ == .deleted
-- Art. 14(3): blocked data used as proof of an exchange.
#guard blockedUseAllowed .proofOfExchange true false
#guard blockedUseAllowed .proofOfExchange false true
#guard !blockedUseAllowed .proofOfExchange false false
#guard blockedUseAllowed .storage false false
-- Art. 14(7): last activity on 1 September 2026; on 1 November not yet more than two months,
-- on 2 November it is.
#guard !mayInvolveCoordinator ⟨2026, 9, 1⟩ ⟨2026, 11, 1⟩ false
#guard mayInvolveCoordinator ⟨2026, 9, 1⟩ ⟨2026, 11, 2⟩ false
#guard !mayInvolveCoordinator ⟨2026, 9, 1⟩ ⟨2026, 11, 2⟩ true
-- Art. 15: an official leaves on 30 June 2026; data blocked until 30 June 2029.
def leaver : UserRecord := { ceased := some ⟨2026, 6, 30⟩ }
#guard userStatus leaver ⟨2026, 6, 29⟩ == .active
#guard userStatus leaver ⟨2026, 6, 30⟩ == .blocked
#guard userStatus leaver ⟨2029, 6, 30⟩ == .blocked
#guard userStatus leaver ⟨2029, 7, 1⟩ == .deleted
-- Art. 15(3): blocked user data only for storage and proof.
#guard userBlockedUseAllowed .proofOfExchange && !userBlockedUseAllowed .other

/-! ## Special categories (Art. 16) -/

-- Art. 16(1): health data of a doctor exchanged on a ground of Art. 9(2)(g) GDPR.
#guard specialCategoriesAllowed [.g_substantialPublicInterest] true
#guard !specialCategoriesAllowed [.g_substantialPublicInterest] false
-- Art. 16(2): a disciplinary sanction exchanged under the alert mechanism of a Union act.
#guard criminalDataAllowed true false true
#guard !criminalDataAllowed false false true

/-! ## Rights of data subjects (Art. 19) -/

-- Art. 19(1): access, correction, deletion; portability is not part of Art. 19.
#guard art19Right .rectification && art19Right .erasure && !art19Right .portability
-- Received on Wednesday 1 July 2026: 30 days end on Friday 31 July; the GDPR month would end
-- on Saturday 1 August and roll to Monday 3 August.
#guard Date.ofDays (correctionDeadline [] ⟨2026, 7, 1⟩) == ⟨2026, 7, 31⟩
#guard Date.ofDays (gdprOneMonth [] ⟨2026, 7, 1⟩) == ⟨2026, 8, 3⟩
-- Received on Monday 31 January 2028: 30 days end on Wednesday 1 March, later than the GDPR
-- month (Tuesday 29 February).
#guard Date.ofDays (correctionDeadline [] ⟨2028, 1, 31⟩) == ⟨2028, 3, 1⟩
#guard Date.ofDays (gdprOneMonth [] ⟨2028, 1, 31⟩) == ⟨2028, 2, 29⟩
#guard correctionOnTime [] ⟨2026, 7, 1⟩ ⟨2026, 7, 31⟩
#guard !correctionOnTime [] ⟨2026, 7, 1⟩ ⟨2026, 8, 3⟩
-- Art. 19(2): a contested blocked record must show the corrected information.
#guard !contestRecorded true true false
#guard contestRecorded false false false

/-! ## National use and third countries (Arts. 22, 23) -/

-- Art. 22(1): occasional national use, all conditions met.
def nationalUse : NationalUse :=
  { noSubstantialChanges := true, notifiedWhereRequired := true, noNegativeImpact := true }
#guard nationalUseAllowed nationalUse
-- Art. 22(2): systematic use without the Commission's approval.
#guard !nationalUseAllowed { nationalUse with systematic := true }
#guard nationalUseAllowed { nationalUse with systematic := true, commissionApproval := true }
-- Art. 23(1): exchange with Switzerland under an agreement providing for IMI, on 11 December
-- 2026 (adequacy decision 2000/518/EC).
def swissExchange : ThirdCountryExchange :=
  { annexProvision := true, equivalentProvision := true, agreementApplication := true,
    agreementUseOfIMI := true, agreementModalities := true, destination := .switzerland,
    date := ⟨2026, 12, 11⟩ }
#guard thirdCountryAllowed swissExchange
-- Art. 23(1)(b)(ii): the agreement does not provide for the use of IMI.
#guard !thirdCountryAllowed { swissExchange with agreementUseOfIMI := false }
-- Art. 23(1)(c): no adequacy decision.
#guard !thirdCountryAllowed { swissExchange with destination := .other "Ruritania" }

/-! ## Committee, reports, costs (Arts. 24 to 26) -/

#guard comitologyFor .pilotProject == .examination
#guard comitologyFor .procedureArrangements == .advisory
-- Art. 25(2): EDPS reports on 5 December 2017, 2022 and 2027.
#guard edpsReportDue 0 == ⟨2017, 12, 5⟩
#guard edpsReportDue 2 == ⟨2027, 12, 5⟩
#guard costBearer .centralSystem false false == .unionBudget
#guard costBearer .memberStateOperations false false == .memberState
#guard costBearer .memberStateOperations false true == .asAgreed

end EuLaw.InternalMarket.IMITests
