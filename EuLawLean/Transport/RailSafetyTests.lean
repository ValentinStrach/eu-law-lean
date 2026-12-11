import EuLawLean.Transport.RailSafety

/-!
# Directive (EU) 2016/798: concrete cases

Undertakings, accidents and dates are realistic illustrations; amounts in cents. Public holidays
are given explicitly where they matter (25 December 2026, a Friday).
-/

namespace EuLaw.Transport.RailSafetyTests

open EuLaw.Time
open EuLaw.Transport.RailSafety

/-! ## Arts. 31, 33, 34 and 35: dates -/

-- Art. 35: published 26 May 2016, in force 15 June 2016.
#guard entryIntoForce == ⟨2016, 6, 15⟩
-- Art. 27(2): first delegation period ends five years later.
#guard delegationFirstPeriodEnd == ⟨2021, 6, 15⟩
-- Art. 27(2): the second period ends 15 June 2026, report by 15 September 2025.
#guard delegationPeriodEnd 1 == ⟨2026, 6, 15⟩ && delegationReportDue 1 == ⟨2025, 9, 15⟩
#guard oppositionDeadline 1 == ⟨2026, 3, 15⟩
-- Art. 33(1), (2), (2a): the three transposition deadlines.
#guard Track.standard.deadline == ⟨2019, 6, 16⟩
#guard Track.extended.deadline == ⟨2020, 6, 16⟩
#guard Track.furtherExtended.deadline == ⟨2020, 10, 31⟩
#guard Track.furtherExtended.notificationDeadline == some ⟨2020, 5, 29⟩
-- Art. 31(2), (3): legacy certificates under Directive 2004/49/EC.
#guard legacyCertification .standard ⟨2019, 6, 15⟩
#guard !legacyCertification .standard ⟨2019, 6, 16⟩
#guard legacyCertification .extended ⟨2020, 1, 10⟩
#guard !legacyCertification .extended ⟨2020, 6, 16⟩
#guard legacyCertification .furtherExtended ⟨2020, 10, 30⟩
#guard !legacyCertification .furtherExtended ⟨2020, 10, 31⟩
-- Art. 33(4): Malta without a rail system is not bound; Germany is.
#guard !transpositionBinding .malta false
#guard transpositionBinding .malta true
#guard transpositionBinding .germany false
-- Art. 33(4): application received Monday 15 March 2027; two years later, Thursday.
#guard cyprusMaltaDeadline [] ⟨2027, 3, 15⟩ == ⟨2029, 3, 15⟩
-- Art. 27(7): the Art. 6a power existed in summer 2020, not in 2021.
#guard art6aPowerOn ⟨2020, 7, 1⟩
#guard !art6aPowerOn ⟨2021, 1, 1⟩
-- Art. 27(6): two months, or four if extended.
#guard objectionPeriodMonths false == 2 && objectionPeriodMonths true == 4
-- Art. 29(1): reports in 2021 and 2026.
#guard implementationReport 0 == ⟨2021, 6, 16⟩
#guard implementationReport 1 == ⟨2026, 6, 16⟩

/-! ## Art. 2: scope -/

-- Art. 2(1), (2), (4): main line in scope; a metro only if the State extends the Directive.
#guard inScope .mainline false
#guard !inScope .metro false
#guard inScope .metro true
-- Art. 2(3)(b): a heritage line excluded by the State.
/-- Art. 2(3)(b): a Member State that excludes heritage and tourist lines only. -/
def heritageExcluded : OptionalExclusion → Bool := fun e => e == .heritageOrTourist
#guard !measuresApply .mainline false (some .heritageOrTourist) heritageExcluded
#guard measuresApply .mainline false (some .privateInfrastructure) heritageExcluded
#guard measuresApply .mainline false none heritageExcluded

/-! ## Art. 3(12): serious accidents -/

-- A passenger train derails, one passenger killed.
/-- Art. 3(12): a passenger train derailment with one death. -/
def derailment : Accident :=
  { type := .derailment, trainInvolved := true, deaths := 1, seriousInjuries := 0,
    damageCents := 50_000_000, obviousImpact := false }
#guard derailment.isSerious
-- A freight train collision, four seriously injured, damage EUR 1.9 million: not serious.
/-- Art. 3(12): a freight train collision, four seriously injured, EUR 1.9 million damage. -/
def freightCollision : Accident :=
  { type := .collision, trainInvolved := true, deaths := 0, seriousInjuries := 4,
    damageCents := 190_000_000, obviousImpact := false }
#guard !freightCollision.isSerious
-- The same with damage of EUR 2 million: serious (extensive damage).
/-- Art. 3(12): the same collision with EUR 2 million damage. -/
def freightCollisionCostly : Accident := { freightCollision with damageCents := 200_000_000 }
#guard freightCollisionCostly.isSerious
-- Five seriously injured: serious.
/-- Art. 3(12): the same collision with five seriously injured. -/
def freightCollisionFive : Accident := { freightCollision with seriousInjuries := 5 }
#guard freightCollisionFive.isSerious
-- A fatal level crossing accident: serious only with an obvious impact on safety regulation.
/-- Art. 3(12): a level crossing accident with two deaths, no obvious regulatory impact. -/
def levelCrossing : Accident :=
  { type := .levelCrossing, trainInvolved := true, deaths := 2, seriousInjuries := 0,
    damageCents := 0, obviousImpact := false }
#guard !levelCrossing.isSerious
/-- Art. 3(12): the same accident with an obvious impact on safety regulation. -/
def levelCrossingImpact : Accident := { levelCrossing with obviousImpact := true }
#guard levelCrossingImpact.isSerious
-- A shunting collision without a train: not serious without obvious impact.
/-- Art. 3(12): a fatal collision in which no train is involved. -/
def shunting : Accident := { freightCollision with trainInvolved := false, deaths := 1 }
#guard !shunting.isSerious
-- Art. 9(5): victim assistance after the derailment.
#guard mustAssistVictims derailment
#guard !mustAssistVictims freightCollision

/-! ## Arts. 4, 8 and 9 -/

-- Art. 4(1)(d), (4): only railway undertakings and infrastructure managers run an SMS.
#guard Actor.railwayUndertaking.establishesSMS && Actor.infrastructureManager.establishesSMS
#guard !Actor.keeper.establishesSMS && Actor.keeper.isOtherActor
-- Art. 7(1): societal risk is not an individual risk.
#guard !RiskGroup.societal.individual && RiskGroup.trespassers.individual
-- Art. 8: a notified Annex II rule on company rules applies; an unnotified one does not.
/-- Art. 8(1) and Annex II, point 4: a notified company-rules requirement. -/
def companyRule : NationalRule :=
  { notified := true, annexIIType := some .companyRules, compliesWithUnionLaw := true,
    nonDiscriminatory := true, strictlyLocalPublished := false }
#guard companyRule.applies
#guard !({ companyRule with notified := false } : NationalRule).applies
-- Art. 8(8): a strictly local rule listed in the register applies without notification.
#guard ({ companyRule with notified := false, strictlyLocalPublished := true } : NationalRule).applies
-- Art. 8(1)(b): a rule redundant with a TSI does not.
#guard !({ companyRule with compliesWithUnionLaw := false } : NationalRule).applies
-- Art. 8(5): urgent preventive measures apply immediately.
#guard NewRuleGround.urgentPreventive.appliesImmediately
#guard !NewRuleGround.revision.appliesImmediately
-- Art. 9(3): a full SMS, and one without internal audit.
/-- Art. 9(3)(a) to (k): a safety management system with every basic element. -/
def fullSMS : SMS := ⟨true, true, true, true, true, true, true, true, true, true, true⟩
#guard fullSMS.complete
#guard !({ fullSMS with internalAudit := false } : SMS).complete
-- Art. 9(6): the 2025 report is due before 31 May 2026.
#guard annualSafetyReportOnTime 2025 ⟨2026, 5, 30⟩
#guard !annualSafetyReportOnTime 2025 ⟨2026, 5, 31⟩

/-! ## Art. 10: single safety certificate -/

-- Art. 10(8): a domestic operator in Germany may ask the German authority.
#guard ({ area := [.germany], requestsNSA := true } : Application).issuer == .nsa .germany
#guard ({ area := [.germany], requestsNSA := false } : Application).issuer == .agency
-- Art. 10(5): a cross-border operator France-Germany goes to the Agency.
#guard ({ area := [.france, .germany], requestsNSA := true } : Application).issuer == .agency
-- Art. 10(1), (9): access with a certificate; a third-country operator at a border station.
#guard safetyAccess true false false
#guard safetyAccess false true true
#guard !safetyAccess false true false
#guard mayRunServices true true true
#guard !mayRunServices true true false
#guard !mayRunServices false true true
-- Art. 10(4): file complete on Monday 2 March 2026; decision by Thursday 2 July 2026.
#guard certificateDecisionDeadline [] ⟨2026, 3, 2⟩ == ⟨2026, 7, 2⟩
-- Art. 10(4): complete on 4 March 2026; 4 July is a Saturday, so Monday 6 July.
#guard certificateDecisionDeadline [] ⟨2026, 3, 4⟩ == ⟨2026, 7, 6⟩
-- Art. 10(6): application received 2 February 2026; completeness check by 2 March 2026.
#guard completenessDeadline [] ⟨2026, 2, 2⟩ == ⟨2026, 3, 2⟩
-- Art. 10(12): decision received 31 January 2026; one month gives Saturday 28 February,
-- so the review request is possible until Monday 2 March 2026.
#guard reviewRequestDeadline [] ⟨2026, 1, 31⟩ == ⟨2026, 3, 2⟩
-- Art. 10(12): review request received 2 March 2026; decision by 4 May 2026 (2 May is a
-- Saturday).
#guard reviewDecisionDeadline [] ⟨2026, 3, 2⟩ == ⟨2026, 5, 4⟩
-- Art. 10(7): disagreement notified 15 June 2026; agreement or Board referral by 15 July.
#guard disagreementDeadline [] ⟨2026, 6, 15⟩ == ⟨2026, 7, 15⟩
#guard boardOfAppealDeadline [] ⟨2026, 7, 15⟩ == ⟨2026, 8, 17⟩
-- Art. 10(7): Germany positive; Austria negative upheld by the Board; Czechia negative but not
-- referred, so the Agency's view prevails.
/-- Art. 10(5)(b): a positive German assessment the Agency agrees with. -/
def deAssessment : PartAssessment :=
  { state := .germany, nsaPositive := true, agencyAgrees := true, agreed := none,
    referred := false, boardSidesWithNSA := false }
/-- Art. 10(7): a negative Austrian assessment upheld by the Board of Appeal. -/
def atAssessment : PartAssessment :=
  { state := .austria, nsaPositive := false, agencyAgrees := false, agreed := none,
    referred := true, boardSidesWithNSA := true }
/-- Art. 10(7): a negative Czech assessment, disputed by the Agency and not referred. -/
def czAssessment : PartAssessment :=
  { state := .czechia, nsaPositive := false, agencyAgrees := false, agreed := none,
    referred := false, boardSidesWithNSA := false }
#guard grantedArea [deAssessment, atAssessment, czAssessment] == [.germany, .czechia]
-- Art. 10(7): the Board agrees with the Agency: Austria included.
#guard ({ atAssessment with boardSidesWithNSA := false } : PartAssessment).included
-- Art. 10(7): a mutually acceptable negative assessment excludes the part.
#guard !({ czAssessment with agreed := some false } : PartAssessment).included
-- Art. 10(7): the Agency disagrees with a positive assessment and decides alone.
#guard !({ deAssessment with agencyAgrees := false } : PartAssessment).included
-- Art. 10(13): issued 1 March 2021, renewal due by 1 March 2026.
#guard renewalDue ⟨2021, 3, 1⟩ == ⟨2026, 3, 1⟩
#guard mustUpdateOrRenew ⟨2021, 3, 1⟩ ⟨2026, 3, 1⟩ false
#guard !mustUpdateOrRenew ⟨2021, 3, 1⟩ ⟨2025, 3, 1⟩ false
#guard mustUpdateOrRenew ⟨2021, 3, 1⟩ ⟨2025, 3, 1⟩ true
-- Art. 10(14): a Polish NSA certificate extended to Czechia goes to the Agency.
#guard extensionIssuer (.nsa .poland) .czechia == .agency
#guard extensionIssuer (.nsa .poland) .poland == .nsa .poland
#guard consultedOnExtension [.germany] [.germany, .austria] == [.austria]
-- Art. 10(16): issued Monday 1 June 2026; information within two weeks.
#guard issueInformationDeadline [] ⟨2026, 6, 1⟩ == ⟨2026, 6, 15⟩

/-! ## Art. 12: safety authorisation -/

-- Art. 12(2): issued 1 July 2021, valid until 30 June 2026.
#guard authorisationValidOn ⟨2021, 7, 1⟩ ⟨2026, 6, 30⟩
#guard !authorisationValidOn ⟨2021, 7, 1⟩ ⟨2026, 7, 1⟩
#guard !authorisationValidOn ⟨2021, 7, 1⟩ ⟨2021, 6, 30⟩
-- Art. 12(3) and Art. 18(1): four months, as for certificates.
#guard authorisationDecisionDeadline [] ⟨2026, 3, 4⟩ == ⟨2026, 7, 6⟩
#guard art18DecisionDeadline [] ⟨2026, 3, 2⟩ == ⟨2026, 7, 2⟩

/-! ## Arts. 14 to 17 -/

-- Art. 14(1): no registered ECM, no use.
#guard mayBeUsed true true
#guard !mayBeUsed true false
-- Art. 14(4): passenger vehicles need ECM certification only once Art. 14(8)(b) acts apply.
#guard ecmCertificateRequired .freightWagon false
#guard !ecmCertificateRequired .other false
#guard ecmCertificateRequired .other true
-- Art. 14(3): the management function stays with the ECM.
#guard !MaintenanceFunction.management.outsourceable
#guard MaintenanceFunction.delivery.outsourceable
-- Art. 15(1)(d): at most five years.
#guard derogationDurationOk .specialPermit 60
#guard !derogationDurationOk .specialPermit 61
#guard derogationDurationOk .thirdCountryRegistered 120
-- Art. 16(3): no transfer of NSA tasks to an infrastructure manager; a keeper is not listed.
#guard prohibitedTaskRecipient .infrastructureManager
#guard !prohibitedTaskRecipient .keeper
-- Art. 17(5): the Austrian authority restricts its own certificate; for an Agency one it asks.
#guard nsaRestrictsItself (.nsa .austria) .austria
#guard !nsaRestrictsItself .agency .austria
-- Art. 17(2): service starting 10 March 2026 announced on 10 January: on time; 11 January: late.
#guard newOperationNoticeOk ⟨2026, 1, 10⟩ ⟨2026, 3, 10⟩
#guard !newOperationNoticeOk ⟨2026, 1, 11⟩ ⟨2026, 3, 10⟩
-- Art. 17(6): a suspension from 15 January 2026 exceeds 3 months on 16 April.
#guard !mustAskAgency ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩
#guard mustAskAgency ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩
-- Art. 19 and Art. 24(3): reports on 2025 by 30 September 2026.
#guard annualReportOnTime 2025 ⟨2026, 9, 30⟩
#guard !annualReportOnTime 2025 ⟨2026, 10, 1⟩

/-! ## Arts. 20 to 25: investigation -/

-- Art. 20(1), (2), Art. 22(6).
#guard investigationDuty derailment.isSerious false == .mandatory
#guard investigationDuty freightCollision.isSerious true == .discretionary
#guard investigationDuty false false == .nationalOption
-- Art. 22(1): functional independence from the NSA, full independence from operators.
#guard Party.nsa.independence == .functional
#guard Party.railwayUndertaking.independence == .full
-- Art. 22(3): notified 31 October 2025; decision by Wednesday 31 December 2025.
#guard openingDecisionDeadline [] ⟨2025, 10, 31⟩ == ⟨2025, 12, 31⟩
-- Art. 25(1): decision Friday 18 December 2026; 25 December is a holiday, so Monday 28.
/-- Art. 25(1) with Art. 3(4) of Regulation 1182/71: public holidays at Christmas 2026. -/
def christmas2026 : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩]
#guard agencyInformedDeadline christmas2026 ⟨2026, 12, 18⟩ == ⟨2026, 12, 28⟩
#guard agencyInformedDeadline [] ⟨2026, 12, 18⟩ == ⟨2026, 12, 25⟩
-- Art. 23(1): an accident in Germany with a Polish undertaking and a Czech wagon.
#guard competentBody (.within .germany) == some .germany
#guard competentBody (.border .germany .poland) == none
#guard invitedStates .germany [.poland, .germany] [.czechia] == [.poland, .czechia]
-- Art. 24(2): occurrence 4 February 2025; final report 1 May 2026, so an interim statement on
-- 4 February 2026; a report on 20 January 2026 needs none.
#guard finalReportTarget ⟨2025, 2, 4⟩ == ⟨2026, 2, 4⟩
#guard interimStatementDue ⟨2025, 2, 4⟩ (some ⟨2026, 5, 1⟩) 1
#guard !interimStatementDue ⟨2025, 2, 4⟩ (some ⟨2026, 1, 20⟩) 1
#guard !interimStatementDue ⟨2025, 2, 4⟩ (some ⟨2026, 5, 1⟩) 2
#guard interimStatementDue ⟨2025, 2, 4⟩ none 2
-- Art. 24(2): an accident on 29 February 2024 has its first anniversary on 28 February 2025.
#guard anniversary ⟨2024, 2, 29⟩ 1 == ⟨2025, 2, 28⟩

end EuLaw.Transport.RailSafetyTests
