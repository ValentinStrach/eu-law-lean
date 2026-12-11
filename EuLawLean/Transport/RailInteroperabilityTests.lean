import EuLawLean.Transport.RailInteroperability

/-!
# Directive (EU) 2016/797: concrete cases

Projects, vehicles, applications and dates are realistic illustrations, not real files.
Time limits are computed under Regulation 1182/71 with no public holidays unless stated
(`christmas2025` lists 25 and 26 December 2025 and 1 January 2026).
-/

namespace EuLaw.Transport.RailInteroperabilityTests

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Competition (MemberState)
open EuLaw.Transport.RailInteroperability

/-! ## Arts. 57 to 59: dates and transposition tracks -/

-- Art. 59: published 26 May 2016, in force 15 June 2016.
#guard entryIntoForce == ⟨2016, 6, 15⟩
-- Art. 57(1): no notification, standard track.
#guard track none none == .standard
-- Art. 57(2): notified on 10 December 2018, extended to 16 June 2020.
#guard track (some ⟨2018, 12, 10⟩) none == .extended
#guard (track (some ⟨2018, 12, 10⟩) none).deadline == ⟨2020, 6, 16⟩
-- Art. 57(2a): further notification on 20 May 2020, until 31 October 2020.
#guard track (some ⟨2018, 12, 10⟩) (some ⟨2020, 5, 20⟩) == .furtherExtended
-- Art. 57(2a): a notification on 2 June 2020 is too late; the one-year extension stays.
#guard track (some ⟨2018, 12, 10⟩) (some ⟨2020, 6, 2⟩) == .extended
-- Art. 57(2): a first notification on 20 December 2018 is late: standard track.
#guard track (some ⟨2018, 12, 20⟩) (some ⟨2020, 5, 20⟩) == .standard

/-! ## Art. 54: transitional regime -/

-- Art. 54(1): an authorisation on 3 April 2019 falls under Directive 2008/57/EC.
#guard vehicleRegime .standard ⟨2019, 4, 3⟩ == .dir2008_57
-- Art. 54(4): from 16 June 2019 the Agency's regime applies on the standard track.
#guard vehicleRegime .standard ⟨2019, 6, 16⟩ == .dir2016_797
-- Art. 54(4): an extended Member State's NSA still authorises on 2 March 2020 under 2008/57.
#guard vehicleRegime .extended ⟨2020, 3, 2⟩ == .dir2008_57
#guard vehicleRegime .extended ⟨2020, 6, 16⟩ == .dir2016_797
-- Art. 54(4): further extension: 30 October 2020 still old, 31 October 2020 new.
#guard vehicleRegime .furtherExtended ⟨2020, 10, 30⟩ == .dir2008_57
#guard vehicleRegime .furtherExtended ⟨2020, 10, 31⟩ == .dir2016_797
-- Art. 54(3): a RIV wagon authorised for DE and AT needs Art. 21 for PL, not for AT.
#guard needsArt21ForExtension [.DE, .AT] .PL
#guard !needsArt21ForExtension [.DE, .AT] .AT

/-! ## Art. 1: scope -/

-- Art. 1(3): metros and trams are out; heavy rail and tram-trains are in.
#guard !inScope .metro none false
#guard !inScope .tramOrLightRail none false
#guard !inScope .separateLocalNetwork none false
#guard inScope .heavyRail none false
#guard inScope .tramTrain none false
-- Art. 1(4)(b): a heritage line is out only if the Member State excludes it.
#guard !inScope .heavyRail (some .localHistoricalTouristic) true
#guard inScope .heavyRail (some .localHistoricalTouristic) false
-- Art. 1(5): tram-train without TSI, cross-border (Saarbruecken to Sarreguemines style).
#guard tramTrainRoute true false true == .crossBorderCooperation
#guard tramTrainRoute true false false == .nationalRules
#guard tramTrainRoute true true true == .art21
#guard tramTrainRoute false true false == .outOfScope

/-! ## Art. 2 and Annex II -/

-- Annex II: eight subsystems, five structural.
#guard Subsystem.all.length == 8
#guard (Subsystem.all.filter Subsystem.isStructural).length == 5
-- Art. 18(1) and Art. 2(6): routes.
#guard Subsystem.energy.route == .fixedInstallationAuthorisation
#guard Subsystem.onboardCCS.route == .vehicleAuthorisation
#guard Subsystem.telematics.route == .noAuthorisation
-- Art. 2(14): a refurbishment raising the top speed and changing the technical file.
#guard classifyWorks false true true (some true) == .upgrading
-- Art. 2(15): replacing a bogie design with equal performance.
#guard classifyWorks false true false (some true) == .renewal
-- Art. 2(17): replacing brake pads with identical parts.
#guard classifyWorks true true false none == .maintenanceSubstitution
-- Art. 2(14): no technical file: improving major works are upgrading.
#guard classifyWorks false true true none == .upgrading
-- Assumption: major improving works with an unchanged existing technical file.
#guard classifyWorks false true true (some false) == .otherMajor
-- Art. 2(22): for Art. 15 a railway undertaking is not an applicant; a manufacturer is.
#guard !(Applicant.entity .railwayUndertaking).mayApplyArt15
#guard Applicant.manufacturer.mayApplyArt15

/-! ## Art. 3 and Arts. 13 and 17 -/

-- Art. 3(1): a coach meeting all six general requirements.
#guard meetsEssentialRequirements (fun _ => true) (fun _ => true)
-- Art. 3(1): failing accessibility (Annex III, 1.6), relevant for a passenger coach.
#guard !meetsEssentialRequirements (fun _ => true) (fun r => r != .accessibility)
-- Art. 3(1): an irrelevant requirement does not matter.
#guard meetsEssentialRequirements (fun r => r != .accessibility) (fun r => r != .accessibility)
-- Arts. 13(1) and 17: presumption from declarations or published harmonised standards.
#guard presumedCompliant true false && presumedCompliant false true
#guard !presumedCompliant false false

/-! ## Arts. 4 and 5 -/

/-- Art. 4(3): a TSI with all nine elements (fixture). -/
def fullTSI : TSIContent := ⟨true, true, true, true, true, true, true, true, true⟩

-- Art. 5(11): complete; dropping the implementation strategy (point (f)) is not.
#guard fullTSI.complete
#guard !({ fullTSI with strategy := false } : TSIContent).complete

/-- Art. 4(2): a TSI amendment in force from 28 September 2023 (fixture). -/
def tsi2023 : Rule := ⟨⟨2023, 9, 28⟩, none⟩

-- Art. 4(2): a request filed on 1 March 2024 is assessed against it; one of 1 March 2023 not.
#guard tsi2023.appliesToRequest ⟨2024, 3, 1⟩
#guard !tsi2023.appliesToRequest ⟨2023, 3, 1⟩
-- Art. 4(2): a national rule repealed on 1 January 2024 no longer binds a 2024 request.
#guard !(Rule.mk ⟨2010, 1, 1⟩ (some ⟨2024, 1, 1⟩)).appliesToRequest ⟨2024, 3, 1⟩
-- Art. 5(9): social partners consulted on 3 March 2025 answer by 3 June 2025.
#guard socialPartnersDeadline [] ⟨2025, 3, 3⟩ == ⟨2025, 6, 3⟩
-- Art. 5(6): simultaneous subsystems with the same date of application.
#guard sameApplicationDates [⟨2027, 1, 1⟩, ⟨2027, 1, 1⟩]
#guard !sameApplicationDates [⟨2027, 1, 1⟩, ⟨2027, 6, 1⟩]

/-! ## Art. 7: non-application of TSIs -/

-- Art. 7(3), (4): who communicates and who requests.
#guard Ground.advancedStage.communicatesDecision && Ground.advancedStage.requiresRequest
#guard Ground.restoration.communicatesDecision && !Ground.restoration.requiresRequest
#guard Ground.economicViability.commissionAct == .implementingAct
#guard Ground.isolatedNetwork.commissionAct == .completenessDecision
-- Art. 7(2): TSI in force 28 September 2023; the list is due on Monday 30 September 2024
-- (28 September 2024 is a Saturday).
#guard advancedProjectsListDeadline [] ⟨2023, 9, 28⟩ == ⟨2024, 9, 30⟩
-- Art. 7(7): complete file on 14 January 2025, decision due 14 May 2025.
#guard art7DecisionDeadline [] ⟨2025, 1, 14⟩ == ⟨2025, 5, 14⟩
-- Art. 7(6): pending on 1 April 2025, alternative provisions may apply.
#guard art7Status [] .economicViability ⟨2025, 1, 14⟩ none ⟨2025, 4, 1⟩ == .pending
#guard alternativeProvisionsMayApply .pending
-- Art. 7(7): no decision by 14 May 2025: deemed accepted on 15 May 2025.
#guard art7Status [] .economicViability ⟨2025, 1, 14⟩ none ⟨2025, 5, 15⟩ == .deemedAccepted
-- Art. 7(7): rejection on 30 April 2025 stands.
#guard art7Status [] .thirdCountryGauge ⟨2025, 1, 14⟩ (some (⟨2025, 4, 30⟩, false))
  ⟨2025, 6, 1⟩ == .rejected
-- Assumption: a rejection on 2 June 2025 comes too late.
#guard art7Status [] .thirdCountryGauge ⟨2025, 1, 14⟩ (some (⟨2025, 6, 2⟩, false))
  ⟨2025, 6, 3⟩ == .deemedAccepted
-- Art. 7(3): after a flood (case (b)) only a communication.
#guard art7Status [] .restoration ⟨2025, 1, 14⟩ none ⟨2025, 6, 1⟩ == .communicationOnly

/-! ## Arts. 9 to 11, 14 and 16 -/

/-- Arts. 9 and 10: a proper declaration for a pantograph with both certificates (fixture). -/
def pantograph : ICDeclaration := ⟨true, true, true, true, true, true, false, false⟩

-- Art. 9(2)(b): without the suitability certificate the declaration is improper.
#guard pantograph.proper
#guard !({ pantograph with suitabilityCert := false } : ICDeclaration).proper
-- Art. 10(3): a constituent also under the EMC rules must say so.
#guard !({ pantograph with otherActs := true } : ICDeclaration).proper
-- Art. 10(4): the importer-placer is liable only if the manufacturer did not comply.
#guard bearsDeclarationDuty false .placer && !bearsDeclarationDuty true .placer
#guard bearsDeclarationDuty true .assembler
-- Art. 9(5): spare parts for a 2010 subsystem, TSI from 2014.
#guard !art9_1Applies true ⟨2010, 5, 1⟩ ⟨2014, 1, 1⟩
#guard art9_1Applies true ⟨2015, 5, 1⟩ ⟨2014, 1, 1⟩
-- Art. 11(2): mandate on 3 March 2025; 23 March is a Sunday, so 24 March 2025.
#guard art11ConsultationDeadline [] ⟨2025, 3, 3⟩ == ⟨2025, 3, 24⟩
-- Art. 11(3) and Art. 16(3).
#guard ICCause.inadequateSpecifications.triggersSpecificationMeasures
#guard !ICCause.essentialRequirements.triggersSpecificationMeasures
#guard SubsystemCause.inadequateTSI.amendsTSI && !SubsystemCause.nonCompliance.amendsTSI
-- Art. 14(13): a non-notified braking rule does not apply; a local restriction in the
-- register does (Art. 14(11)).
#guard !(NationalRule.mk .existingSystem false false false).applies
#guard (NationalRule.mk .existingSystem false true true).applies
#guard (NationalRule.mk .tsiGap true false false).applies
-- Art. 14(4), (7).
#guard mayLayDownNewRule false true && !mayLayDownNewRule false false
#guard !mayApplyImmediately false

/-! ## Arts. 15, 18 and 20 -/

-- Art. 15(8): national rules apply but no designated body verification: incomplete.
#guard !(Verification.mk true true false true true).complete
#guard (Verification.mk true false false true true).complete
-- Art. 20: an EMU traction unit with its declaration.
#guard mayPlaceMobileSubsystem true ⟨true, false, false, true, true⟩
-- Art. 18(4)(d): ETCS level 2 trackside without the Agency's approval: incomplete.
#guard !(FixedFile.mk true true true true false).complete
#guard (FixedFile.mk true true true false false).complete
-- Art. 18(5): request on 3 February 2025: completeness by 3 March 2025.
#guard completenessDeadline [] ⟨2025, 2, 3⟩ == ⟨2025, 3, 3⟩
-- Art. 18(5): all information on 10 March 2025: decision by 10 July 2025.
#guard decisionDeadline [] ⟨2025, 3, 10⟩ == ⟨2025, 7, 10⟩
-- Arts. 18(5) and 1182/71: request on 25 November 2025, with Christmas: 29 December 2025.
#guard completenessDeadline christmas2025 ⟨2025, 11, 25⟩ == ⟨2025, 12, 29⟩
-- Art. 18(6): changing the line speed parameter requires a new authorisation.
#guard (FixedChange.mk false false false true).needsNewAuthorisation
#guard !(FixedChange.mk false false false false).needsNewAuthorisation
-- Art. 18(7): negative decision on 15 September 2025: review requested by 15 October 2025;
-- request on 10 October 2025: answer by 10 December 2025.
#guard reviewRequestDeadline [] ⟨2025, 9, 15⟩ == ⟨2025, 10, 15⟩
#guard reviewDecisionDeadline [] ⟨2025, 10, 10⟩ == ⟨2025, 12, 10⟩

/-! ## Art. 19 and Art. 55 -/

-- Art. 19(4): all information on 2 June 2025; 2 August 2025 is a Saturday: 4 August 2025.
#guard ertmsDecisionDeadline [] ⟨2025, 6, 2⟩ == ⟨2025, 8, 4⟩
-- Art. 55(3): tendering completed on 1 March 2019: no Agency approval.
#guard !(ERTMSProject.mk (some ⟨2019, 3, 1⟩) none ⟨2025, 1, 1⟩).needsAgencyApproval
-- Art. 19(2): new call for tenders in 2025: approval needed.
#guard (ERTMSProject.mk none none ⟨2025, 1, 1⟩).needsAgencyApproval
-- Art. 55(4): option in a 2014 contract exercised in 2028: exempt; in 2032: not.
#guard !(ERTMSProject.mk none (some ⟨2014, 7, 1⟩) ⟨2028, 1, 10⟩).needsAgencyApproval
#guard (ERTMSProject.mk none (some ⟨2014, 7, 1⟩) ⟨2032, 1, 10⟩).needsAgencyApproval
-- Art. 55(4): a contract signed on 1 July 2016 gives no exemption.
#guard (ERTMSProject.mk none (some ⟨2016, 7, 1⟩) ⟨2028, 1, 10⟩).needsAgencyApproval

/-! ## Art. 21: vehicle authorisation -/

-- Art. 21(5), (8): an area of use DE and AT: the Agency; DE only, at request: the NSA.
#guard issuingAuthority [.DE, .AT] true == .agency
#guard issuingAuthority [.DE] true == .nsa .DE
#guard issuingAuthority [.DE] false == .agency
#guard issuingAuthority [.FR, .FR] true == .nsa .FR
-- Art. 21(3): a file missing the network compatibility evidence (point (d)).
#guard !(VehicleFile.mk true true true true false).complete
#guard (VehicleFile.mk true true true true true).complete
-- Art. 21(6): request 3 February 2025, completeness 3 March, decision by 10 July 2025.
#guard completenessDeadline [] ⟨2025, 2, 3⟩ == ⟨2025, 3, 3⟩
#guard decisionDeadline [] ⟨2025, 3, 10⟩ == ⟨2025, 7, 10⟩
-- Art. 21(3): test request on 7 April 2025: target 7 July 2025.
#guard testsTarget [] ⟨2025, 4, 7⟩ == ⟨2025, 7, 7⟩
-- Art. 21(7): Agency informs on 5 May 2025; agreement window until 5 June 2025; referral on
-- 6 June 2025, Board by 7 July 2025 (6 July 2025 is a Sunday).
#guard agreementWindowEnd [] ⟨2025, 5, 5⟩ == ⟨2025, 6, 5⟩
#guard boardDeadline [] ⟨2025, 6, 6⟩ == ⟨2025, 7, 7⟩
-- Art. 21(7): the Board sides with the Polish NSA: area DE, CZ without PL.
#guard authorisedArea [.DE, .PL, .CZ] [.PL] .boardWithNSA == [.DE, .CZ]
#guard authorisedArea [.DE, .PL, .CZ] [.PL] .boardWithAgency == [.DE, .PL, .CZ]
-- Art. 21(12): new braking software outside the TSI range: new authorisation.
#guard (VehicleChange.mk true false false).needsNewAuthorisation
#guard !(VehicleChange.mk false false false).needsNewAuthorisation
-- Art. 21(13): a Belgian NSA authorisation extended to NL goes to the Agency.
#guard extensionAuthority (.nsa .BE) [.BE, .NL] == .agency
#guard extensionAuthority (.nsa .BE) [.BE] == .nsa .BE
-- Art. 21(16), (17).
#guard !art21Applies .sharedBroadGauge false
#guard !art21Applies .thirdCountryToBorder true && art21Applies .thirdCountryToBorder false

/-! ## Arts. 22, 23 and 49 -/

-- Art. 22(3): a DE-AT locomotive may be registered in AT, not in IT.
#guard registrationStateOk [.DE, .AT] .AT && !registrationStateOk [.DE, .AT] .IT
-- Art. 22(1): authorised 1 March, registered 10 March, first used 1 April 2025.
#guard registrationTimingOk ⟨2025, 3, 1⟩ ⟨2025, 3, 10⟩ ⟨2025, 4, 1⟩
#guard !registrationTimingOk ⟨2025, 3, 1⟩ ⟨2025, 4, 10⟩ ⟨2025, 4, 1⟩

/-- Art. 21(10)(b): a freight locomotive's parameters, axle load in kg and length in mm
    (fixture). -/
def loco : List (String × Nat) := [("axleLoad", 22500), ("length", 18900)]

-- Art. 49(2): a D4 line (22,5 t) is compatible, a C2 line (20 t) is not.
#guard compatibleWith loco [("axleLoad", 22500)]
#guard !compatibleWith loco [("axleLoad", 20000)]
-- Art. 49(2): a parameter missing from the authorisation fails.
#guard !compatibleWith loco [("gauge", 1435)]
#guard !routeCompatible loco [[("axleLoad", 22500)], [("axleLoad", 20000)]]
-- Art. 23(1).
#guard mayUse true true true true && !mayUse true false true true

/-! ## Arts. 24 to 26 -/

-- Art. 24(5).
#guard typeModules true == [.tsiProcedures]
#guard typeModules false == [.BD, .BF, .H1]
-- Art. 24(3): only the changed noise rule is rechecked.
#guard renewalChecks ["noise", "crashworthiness", "fire"] ["noise"] == ["noise"]
-- Arts. 25 and 26(8).
#guard (TypeVehicle.mk true false true).authorised
#guard !(TypeVehicle.mk true true false).authorised
-- Art. 26(4): revocation on 2 June 2025; review by 2 July 2025; request 20 June 2025,
-- decision by 21 July 2025 (20 July 2025 is a Sunday).
#guard revocationReviewDeadline [] ⟨2025, 6, 2⟩ == ⟨2025, 7, 2⟩
#guard revocationConfirmDeadline [] ⟨2025, 6, 20⟩ == ⟨2025, 7, 21⟩
#guard !revocationInEffect true false && revocationInEffect true true
-- Art. 26(5): notified 1 September 2025: appeal by 3 November 2025 (1 November a Saturday).
#guard nationalAppealDeadline [] ⟨2025, 9, 1⟩ == ⟨2025, 11, 3⟩
-- Art. 26(9).
#guard amendedArea [.FR, .ES] [.ES] true == [.FR]
#guard amendedArea [.FR, .ES] [.ES] false == [.FR, .ES]

/-! ## Arts. 46 to 51 and 57(5) -/

#guard evnHistoryOk ["91 80 6193 001-5"] && !evnHistoryOk ["91 80 6193 001-5", "91 81 1116 001-2"]
#guard (RegisterEntry.mk true true true true true true).complete
#guard !(RegisterEntry.mk true true true true true false).complete
#guard (TypeRegisterEntry.mk true true true).complete
#guard evrOperationalBy == ⟨2021, 6, 16⟩
-- Art. 50(6): notified 6 March 2025: objection until 6 May 2025, or 7 July 2025 if extended
-- (6 July 2025 is a Sunday).
#guard objectionEnd [] ⟨2025, 3, 6⟩ false == ⟨2025, 5, 6⟩
#guard objectionEnd [] ⟨2025, 3, 6⟩ true == ⟨2025, 7, 7⟩
-- Art. 51(3): no opinion, no adoption.
#guard mayAdopt .positive && !mayAdopt .none && !mayAdopt .negative
-- Art. 57(5): an application in Cyprus on 6 March 2026: measures by 6 March 2028.
#guard isCyprusOrMalta .CY && !isCyprusOrMalta .EL
#guard cyMtImplementationDeadline [] (some ⟨2026, 3, 6⟩) == some ⟨2028, 3, 6⟩
#guard cyMtImplementationDeadline [] none == none

end EuLaw.Transport.RailInteroperabilityTests
