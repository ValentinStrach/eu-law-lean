import EuLawLean.Trade.FDIScreening2026

/-!
# Tests for Regulation (EU) 2026/1386 on the screening of foreign investments in the Union

Realistic cases for Arts. 1 to 31: staged dates, scope exclusions, definitions, notification routes
and clocks, thresholds, the last-resort decision hierarchy and the transitional partition of Art. 30.
Names are fictitious.
-/

namespace EuLaw.Trade.FDIScreening2026.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Trade.FDIScreening2026
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

-- Fixtures

/-- Art. 2(5)(b): a state-owned port operator organised under the laws of a third country. -/
def thirdCountryOperator : ForeignInvestor := ⟨false, false, true⟩

/-- Art. 2(5)(a): a natural person of a Member State is not a foreign investor. -/
def euNational : ForeignInvestor := ⟨true, true, false⟩

/-- Art. 2(1): a third-country operator takes control of a Greek container terminal, completed
Monday 2 March 2026. -/
def portDeal : ForeignInvestment :=
  { investor := thirdCountryOperator, lastingDirectLinks := true, economicActivity := true,
    effectiveParticipation := true, newFacilities := false, opaqueOwnership := false,
    memberStatesScreening := 1, completion := some ⟨2026, 3, 2⟩ }

/-- Art. 2(2), (18): a greenfield semiconductor plant screened in three Member States. -/
def greenfieldChipPlant : ForeignInvestment :=
  { portDeal with newFacilities := true, memberStatesScreening := 3 }

/-- Art. 2(1): a 2 % portfolio stake, no lasting link, no participation. -/
def portfolioStake : ForeignInvestment :=
  { portDeal with lastingDirectLinks := false, effectiveParticipation := false }

-- Art. 31: dates
#guard entryIntoForce published none == inForce
#guard inForce == (⟨2026, 7, 16⟩ : Date)
#guard applicationDate == (⟨2028, 1, 17⟩ : Date)
#guard repealDate == (⟨2028, 1, 17⟩ : Date)
#guard earlyApplicationDate == inForce
example : entryIntoForce published none = ⟨2026, 7, 16⟩ := by decide
example := timeline_ordered
example := inForce_eq
example := art31_order

-- Art. 23(1): three months after the Art. 3(2) deadline is 17 April 2028
#guard screeningListDue == (⟨2028, 4, 17⟩ : Date)
example := screeningListDue_eq

-- Art. 24: reporting dates from 2029
#guard reportFormDue == (⟨2029, 1, 1⟩ : Date)
#guard annualReportDue 2029 == (⟨2029, 3, 31⟩ : Date)
#guard commissionReportDue 2029 == (⟨2029, 10, 31⟩ : Date)

-- Art. 26(1): first evaluation 17 January 2031, next 17 January 2036
#guard evaluationDue 0 == (⟨2031, 1, 17⟩ : Date)
#guard evaluationDue 1 == (⟨2036, 1, 17⟩ : Date)
#guard (evaluationDue 7).year == 2066
example := evaluationDue_spacing 3

-- Art. 3(2): an amendment adopted Friday 2 October 2026 is notified within 30 days; 1 November
-- 2026 is a Sunday, so the period ends Monday 2 November 2026
#guard amendmentNotifyDeadline [] ⟨2026, 10, 2⟩ == (⟨2026, 11, 2⟩ : Date).toDays

-- Art. 4(2)(a): filing received Monday 5 January 2026, initial review within 45 calendar days,
-- ending Thursday 19 February 2026
#guard initialReviewDays == 45
#guard periodEnd [] ⟨2026, 1, 5⟩ (.days 45) == (⟨2026, 2, 19⟩ : Date).toDays
example := art4_4_window
example := art4_5_longer_window

-- Art. 1(5)(a): a bank-resolution write-down investment is excluded
#guard excluded ⟨true, false, false⟩
-- Art. 1(5)(b): internal restructuring stays excluded without a new third-country entity, and is
-- back in scope once one is introduced
#guard excludedInternalRestructuring ⟨false, true, false⟩
#guard !excludedInternalRestructuring ⟨false, true, true⟩
#guard !excluded ⟨false, true, true⟩
example := art1_5b_carveout

-- Art. 2: definitions
#guard thirdCountryOperator.isForeign
#guard !euNational.isForeign
#guard portDeal.isForeignInvestment
#guard !portfolioStake.isForeignInvestment
#guard !portDeal.isGreenfield
#guard greenfieldChipPlant.isGreenfield
#guard !portDeal.isMultiCountry
#guard greenfieldChipPlant.isMultiCountry
#guard internalRestructuringNoBeneficialOwnerChange false
#guard !internalRestructuringNoBeneficialOwnerChange true
example := art2_1_portfolio_not_foreign portfolioStake rfl rfl

-- Art. 4(15), 4(17): prior authorisation in the mandatory sectors, greenfield excluded
#guard priorAuthorisationRequired (fun _ => true) false
#guard priorAuthorisationRequired (fun s => s == .dualUse) false
#guard priorAuthorisationRequired (fun s => s == .electoralSystems) false
#guard priorAuthorisationRequired (fun _ => true) true == false
#guard priorAuthorisationRequired (fun s => s == .semiQuantumAI) false
#guard priorAuthorisationRequired (fun s => s == .semiQuantumAI) true == false
example := art4_17_greenfield_excluded (fun _ => true)
example := art4_15c_semi false
example := art4_15c_semi true

-- Arts. 5(4) and 6: notification routes and clocks
#guard !validNotification [.art5_1, .art5_2]
#guard !validNotification [.art5_1, .art5_3]
#guard validNotification [.art5_1, .art5_5]
#guard validNotification [.art5_2, .art5_3]
#guard validNotification [.art5_5]
#guard notifyClockArt5_1 == 15
#guard notifyClockArt5_2 == 45
example := art5_4_excludes_5_2
example := art5_4_excludes_5_3
example := art5_4_allows_5_5
example := art5_4_allows_5_2_5_3
example : notifyClockArt5_1 < notifyClockArt5_2 := by decide
example := art6_clock_order

-- Art. 7: multi-country alignment
#guard multiCountryAligned true true
#guard !multiCountryAligned false true
example := art7_alignment_needs_both

-- Arts. 9 to 12: intention and substantive clocks
#guard msIntentionDays == 15
#guard commissionIntentionDays == 20
#guard msCommentDaysNoInfo == 20
#guard commissionOpinionDaysNoInfo == 30
#guard msCommentDaysInfo == 15
#guard commissionOpinionDaysInfo == 25
#guard extensionMaxDays == 20
#guard decisionNoticeDays == 7
example := art9_order
example := art11_ms_lt_commission_noInfo
example := art11_ms_lt_commission_info
-- Art. 10(3): all four proportionality conditions needed
example := art10_all_four_needed
-- Art. 11(5): notification received Monday 5 January 2026, comments due within 20 calendar days;
-- 25 January 2026 is a Sunday, so the deadline is Monday 26 January 2026, and the decision may
-- not be adopted on 20 January
#guard periodEnd [] ⟨2026, 1, 5⟩ (.days 20) == (⟨2026, 1, 26⟩ : Date).toDays
#guard standstillRespected (periodEnd [] ⟨2026, 1, 5⟩ (.days 20))
  (periodEnd [] ⟨2026, 1, 5⟩ (.days 20))
#guard !standstillRespected (periodEnd [] ⟨2026, 1, 5⟩ (.days 20)) (⟨2026, 1, 20⟩ : Date).toDays
-- Art. 11(6): no urgency procedure for purely commercial interests
#guard !urgencyException true true true false
#guard urgencyException true true true true
example := art11_6_not_commercial

-- Art. 13: non-notified investments
#guard art13CommentDays == 20
#guard art13CommissionExtensionDays == 10
#guard art13CommissionDays == 30
example : art13CommentDays + art13CommissionExtensionDays = 30 := by decide
example := art13_clock_math
-- Art. 13(13): completed Monday 30 June 2025, the 15-month window ends Wednesday 30 September 2026
#guard art13WindowEnd [] ⟨2025, 6, 30⟩ == (⟨2026, 9, 30⟩ : Date).toDays
#guard art13Available [] ⟨2025, 6, 30⟩ ⟨2026, 9, 30⟩
#guard !art13Available [] ⟨2025, 6, 30⟩ ⟨2026, 10, 1⟩

-- Arts. 14 to 17
#guard contactPointDesignated true true
#guard !contactPointDesignated true false
#guard infoResponseDays == 15
#guard assistanceProvided true true
#guard !assistanceProvided true false
#guard !declassificationAllowed false
#guard declassificationAllowed true
example := art17_no_unilateral_declassification

-- Art. 15(1)(g): the EUR 750 000 Union-grant boundary
#guard !unionGrantTrigger 749999
#guard unionGrantTrigger 750000
#guard unionGrantTrigger 1000000
example := art15_1g_boundary

-- Art. 18: the online EU portal
#guard portalRequestThreshold == 9
#guard !portalRequested 8
#guard portalRequested 9
#guard portalRequested 27
#guard secureSystemDue == (⟨2027, 7, 17⟩ : Date)
#guard technicalGuidanceDue == (⟨2027, 10, 17⟩ : Date)
#guard msUploadDue == (⟨2028, 1, 17⟩ : Date)
example := art18_2_portal_threshold
-- Art. 18(2): requested Friday 15 January 2027, operational within 12 months; 15 January 2028 is a
-- Saturday, so the period ends Monday 17 January 2028
#guard portalOperationalDeadline [] ⟨2027, 1, 15⟩ == (⟨2028, 1, 17⟩ : Date).toDays

-- Art. 19: risk criteria
#guard farmlandTrigger 10001
#guard !farmlandTrigger 10000
#guard !farmlandTrigger 9999
example := art19_1i_farmland_boundary

-- Art. 20(3): prohibition or unwinding is a last resort
#guard !prohibitionAllowed true
#guard prohibitionAllowed false
example (h : addressableByOtherMeans = true) : prohibitionAllowed addressableByOtherMeans = false :=
  art20_3_last_resort h

-- Arts. 21 to 25
#guard expertsDiscussionsConfidential
#guard internationalCooperationAllowed
#guard jointControllers true true
#guard !jointControllers false true

-- Arts. 27 to 29: delegation and the advisory procedure
#guard delegationStart == (⟨2026, 7, 16⟩ : Date)
#guard delegationYears == 5
#guard delegationEnd == (⟨2031, 7, 16⟩ : Date)
#guard delegationReportDue == (⟨2030, 10, 16⟩ : Date)
#guard extensionOppositionDue == (⟨2031, 4, 16⟩ : Date)
#guard objectionMonths == 2
#guard objectionMonthsExtended == 4
#guard art29procedure == .advisory
example := delegationEnd_eq
example := art29_advisory
example := art29_not_examination

-- Arts. 30 and 31: repeal, transitional partition, early application
#guard completedBy (some ⟨2028, 1, 17⟩)
#guard completedBy (some ⟨2027, 12, 31⟩)
#guard !completedBy (some ⟨2028, 1, 18⟩)
#guard !completedBy none
#guard transitional true none
#guard transitional false (some ⟨2028, 1, 17⟩)
#guard !transitional false none
#guard governingRegime true == .reg2019_452
#guard governingRegime false == .reg2026_1386
#guard earlyApplies 3
#guard earlyApplies 15
#guard earlyApplies 18
#guard earlyApplies 27
#guard earlyApplies 28
#guard earlyApplies 29
#guard !earlyApplies 1
#guard !earlyApplies 4
#guard !earlyApplies 30
example := art30_transitional_old
example := art30_new_regime
example := art31_early_set

end EuLaw.Trade.FDIScreening2026.Tests
