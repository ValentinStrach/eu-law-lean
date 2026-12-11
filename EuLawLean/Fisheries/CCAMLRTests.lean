import EuLawLean.Fisheries.CCAMLR

/-!
# Tests for Regulation (EC) No 601/2004 (CCAMLR control measures)

Realistic cases for `EuLaw.Fisheries.CCAMLR`. Positions are approximate coordinates of real
islands; vessels, dates and catches are illustrative.
-/

namespace EuLaw.Fisheries.CCAMLR.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Fisheries.CCAMLR

-- Art. 39: entry into force
#guard entryIntoForce == ⟨2004, 4, 8⟩
#guard chapterVSections1And2Apply ⟨2009, 12, 31⟩
#guard !chapterVSections1And2Apply ⟨2010, 1, 1⟩

-- Art. 2(a) and (b): the Convention area and the Antarctic convergence
def southGeorgia : Position := ⟨54 * 60 + 17, -(36 * 60 + 30)⟩
def kerguelen : Position := ⟨49 * 60 + 15, 69 * 60 + 30⟩
def heardIsland : Position := ⟨53 * 60 + 6, 73 * 60 + 30⟩
def falklands : Position := ⟨51 * 60 + 42, -(57 * 60 + 51)⟩
def macquarie : Position := ⟨54 * 60 + 30, 158 * 60 + 57⟩
def rossSea : Position := ⟨75 * 60, -(175 * 60)⟩
#guard inConventionArea southGeorgia
#guard inConventionArea kerguelen
#guard inConventionArea heardIsland
#guard inConventionArea rossSea
#guard !inConventionArea falklands
#guard !inConventionArea macquarie
-- on the meridian segment at 30 E between 45 S and 50 S
#guard inConventionArea ⟨47 * 60, 30 * 60⟩
#guard !inConventionArea ⟨47 * 60, 29 * 60⟩

-- Art. 2(e) and (f): new and exploratory fisheries
def neverFished : FisheryRecord := ⟨false, false, false, false, false, false, false⟩
def toothfish881 : FisheryRecord := ⟨true, true, true, true, true, false, true⟩
def icefish483 : FisheryRecord := ⟨true, true, true, false, true, true, true⟩
def lapsed : FisheryRecord := ⟨true, true, false, true, true, true, true⟩
#guard kind neverFished == .new
#guard kind toothfish881 == .exploratory
#guard kind icefish483 == .assessed
#guard kind lapsed == .new

-- Art. 2(l): sightings
#guard isSighting .contractingPartyAircraft true
#guard !isSighting .contractingPartyVessel false
#guard isSighting .inspector false
#guard !isSighting .other true

-- Art. 20 and Art. 21(2)
#guard chapterIVApplies .otherContractingParty
#guard !chapterIVApplies .nonContractingParty
#guard checksCommunityMeasures .community

-- Art. 3(2): vessel information and photographs
#guard (requiredInfo true true).length == 14
#guard (requiredInfo false false).length == 12
def sentNoImo : List VesselInfo :=
  [.name, .vesselType, .length, .placeAndDateBuilt, .callSign, .owners, .photographs,
   .authorisedPeriod, .fishingAreas, .targetSpecies, .gear, .vmsTamperProofing]
#guard infoComplete false false sentNoImo
#guard !infoComplete true false sentNoImo
def photos : List Photo := [⟨.starboard, 150, 100⟩, ⟨.port, 70, 120⟩, ⟨.stern, 130, 80⟩]
def smallPhotos : List Photo := [⟨.starboard, 150, 100⟩, ⟨.port, 100, 60⟩, ⟨.stern, 130, 80⟩]
#guard photosComplete photos
#guard !photosComplete smallPhotos
#guard !photosComplete (photos.take 2)

-- Art. 3(2): three days from the issue of the permit (Friday 11 December 2026: the period must
-- include two working days, Reg 1182/71 Art. 3(5))
#guard Date.ofDays (permitInfoDeadline [] ⟨2026, 12, 11⟩) == ⟨2026, 12, 15⟩
#guard Date.ofDays (permitInfoDeadline [] ⟨2026, 12, 7⟩) == ⟨2026, 12, 10⟩

-- Art. 3(1), (5) and Art. 4(1)
#guard !mayIssuePermit true false
#guard mayIssuePermit false false
#guard mayCarryOut .tranship true true true
#guard !mayCarryOut .land true true false

-- Art. 4(3): VMS data within two days of receipt
#guard Date.ofDays (vmsDeadline [] ⟨2026, 12, 9⟩) == ⟨2026, 12, 11⟩
#guard Date.ofDays (vmsDeadline christmas2025 ⟨2025, 12, 24⟩) == ⟨2025, 12, 30⟩
#guard notifiable.length == 5

-- Art. 5: crab in subarea 48.3, fishery starting 1 December 2026
#guard crabNoticeTimely ⟨2026, 8, 1⟩ ⟨2026, 12, 1⟩
#guard !crabNoticeTimely ⟨2026, 8, 2⟩ ⟨2026, 12, 1⟩
#guard commissionCrabNoticeTimely ⟨2026, 9, 1⟩ ⟨2026, 12, 1⟩
#guard !commissionCrabNoticeTimely ⟨2026, 9, 15⟩ ⟨2026, 12, 1⟩
-- findings notified Monday 7 December 2026: 10 working days end Monday 21 December
#guard Date.ofDays (crabPermitLatest [] ⟨2026, 12, 7⟩) == ⟨2026, 12, 21⟩
#guard crabPermitTimely [] ⟨2026, 12, 7⟩ ⟨2026, 12, 21⟩
#guard !crabPermitTimely [] ⟨2026, 12, 7⟩ ⟨2026, 12, 22⟩
#guard !crabPermitTimely [] ⟨2026, 12, 7⟩ ⟨2026, 12, 4⟩

-- Art. 5a: krill, annual meeting opening 19 October 2026
#guard krillNoticeTimely ⟨2026, 6, 1⟩ ⟨2026, 10, 19⟩
#guard !krillNoticeTimely ⟨2026, 7, 1⟩ ⟨2026, 10, 19⟩

-- Art. 6: new fisheries
def proposal : NewFishery :=
  ⟨true, false, ⟨2026, 5, 15⟩, ⟨2026, 10, 19⟩, true, true, false⟩
def proposalWithMeasure : NewFishery := { proposal with conservationMeasure := true }
def lateProposal : NewFishery := { proposal with notice := ⟨2026, 7, 1⟩ }
def iuuProposal : NewFishery := { proposal with onIUUList := true }
#guard newFisheryMayStart proposal
#guard newFisheryAuthority proposal == some .commission
#guard newFisheryAuthority proposalWithMeasure == some .councilQMV
#guard !newFisheryMayStart lateProposal
#guard !newFisheryMayStart iuuProposal
#guard newFisheryAuthority { proposal with approved := false } == none

-- Art. 7: exploratory fisheries
def longliner : ExploratoryCase :=
  ⟨true, false, true, false, false, true, ⟨2026, 7, 1⟩, ⟨2026, 10, 19⟩, ⟨2026, 10, 30⟩,
   ⟨2026, 11, 2⟩, ⟨2026, 9, 1⟩, ⟨2026, 12, 1⟩⟩
#guard exploratoryAllowed longliner
#guard !exploratoryAllowed { longliner with authorisation := ⟨2026, 10, 30⟩ }
#guard !exploratoryAllowed { longliner with joinNotice := ⟨2026, 7, 20⟩ }
#guard !exploratoryAllowed { longliner with vesselNotice := ⟨2026, 9, 2⟩ }
#guard !exploratoryAllowed { longliner with dataMissing := true }
#guard exploratoryAllowed { longliner with dataMissing := true, dataCured := true }

-- Art. 7a: discharges, birds and the Balleny Islands
#guard dischargeProhibited .garbage
#guard !dischargeProhibited (.foodWaste 20)
#guard dischargeProhibited (.foodWaste 30)
#guard dischargeProhibited (.sewage 100 80)
#guard dischargeProhibited (.sewage 200 30)
#guard !dischargeProhibited (.sewage 200 80)
#guard !dischargeProhibited (.oil true)
#guard liveBirdsProhibited .s88_1
#guard !liveBirdsProhibited .s48_3
#guard ballenyProhibited .s88_1 95
#guard !ballenyProhibited .s88_1 105

-- Art. 7b: tagging
#guard mayStopTagging 500 false
#guard !mayStopTagging 499 false
#guard !mayRelease true true
#guard tagSourceOk false ⟨2007, 8, 31⟩
#guard !tagSourceOk false ⟨2007, 9, 1⟩
#guard Date.ofDays (tagReportDeadline [] ⟨2026, 2, 10⟩) == ⟨2026, 5, 11⟩
#guard countedAgainstLimit [⟨800, false⟩, ⟨20, true⟩, ⟨500, false⟩] == 1300

-- Art. 8: scientific research
def smallSurvey : ResearchCatch := ⟨40000, 40000, 8000, [(10, 100000)]⟩
def bigSurvey : ResearchCatch := ⟨60000, 60000, 8000, []⟩
def krillHeavy : ResearchCatch := ⟨45000, 55000, 8000, [(10000, 620000000)]⟩
#guard researchRegime smallSurvey == .notification
#guard researchRegime bigSurvey == .programme
#guard researchRegime krillHeavy == .programme
#guard researchRegime ⟨50000, 50000, 0, []⟩ == .neither
#guard exempt smallSurvey .meshSize
#guard !exempt bigSurvey .closedArea
#guard programmeTimely ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩
#guard !programmeTimely ⟨2026, 3, 2⟩ ⟨2026, 9, 1⟩
-- completion 1 June 2026: 180 days end Saturday 28 November, moved to Monday 30 November
#guard Date.ofDays (summaryDeadline [] ⟨2026, 6, 1⟩) == ⟨2026, 11, 30⟩
#guard Date.ofDays (fullReportDeadline [] ⟨2026, 6, 1⟩) == ⟨2027, 6, 1⟩

-- Arts. 10 to 12: reporting periods
#guard tenDayPeriod 10 == 0 && tenDayPeriod 11 == 1 && tenDayPeriod 31 == 2
#guard fiveDayPeriod 5 == 0 && fiveDayPeriod 26 == 5
#guard periodLetter (fiveDayPeriod 17) == 'D'
#guard periodLastDay .fiveDay ⟨2026, 2, 27⟩ == ⟨2026, 2, 28⟩
#guard periodLastDay .fiveDay ⟨2026, 2, 12⟩ == ⟨2026, 2, 15⟩
#guard periodLastDay .tenDay ⟨2026, 12, 15⟩ == ⟨2026, 12, 20⟩
#guard periodLastDay .monthly ⟨2028, 2, 3⟩ == ⟨2028, 2, 29⟩

-- Arts. 10 to 12: which system applies
#guard reportingSystem ⟨.krill, .s48_other, false, false⟩ == some .monthly
#guard reportingSystem ⟨.krill, .d58_4_1, false, false⟩ == some .monthly
#guard reportingSystem ⟨.dissostichusEleginoides, .s48_3, false, false⟩ == some .fiveDay
#guard reportingSystem ⟨.champsocephalusGunnari, .d58_5_2, false, false⟩ == some .tenDay
#guard reportingSystem ⟨.crabParalomis, .s48_3, true, true⟩ == none
#guard reportingSystem ⟨.crabParalomis, .s48_3, true, false⟩ == some .tenDay
#guard reportingSystem ⟨.dissostichusEleginoides, .s88_1, true, false⟩ == some .fiveDay
#guard reportingSystem ⟨.dissostichusEleginoides, .d58_5_2, true, false⟩ == some .fiveDay

-- Art. 9(3) and (4): period C of November 2026 ends Monday 30 November
#guard Date.ofDays (masterDeadline [] ⟨2026, 11, 30⟩) == ⟨2026, 12, 1⟩
#guard Date.ofDays (stateDeadline [] ⟨2026, 11, 30⟩) == ⟨2026, 12, 3⟩
#guard (reportItems true).length == 6
#guard (reportItems false).length == 5
#guard researchReportable 5001
#guard !researchReportable 5000

-- Art. 12(3) and Art. 15
#guard !mayFishAfterClosure true false
#guard mayFishAfterClosure true true

-- Arts. 13 and 14: fine-scale data
#guard fineScaleApplies ⟨.dissostichusEleginoides, .d58_5_2, false, false⟩
#guard !fineScaleApplies ⟨.krill, .s48_3, false, false⟩
#guard fineScaleUnit ⟨.crabParalomis, .s48_3, false, false⟩ == .potLaying
#guard fineScaleUnit ⟨.champsocephalusGunnari, .s48_3, false, false⟩ == .haul
#guard fineScaleDue 2026 12 == ⟨2027, 1, 15⟩
#guard fineScaleDue 2026 3 == ⟨2026, 4, 15⟩
#guard lengthCm 437 == 43
#guard !sampleSizeOk ⟨.electronaCarlsbergi, .s48_3, false, false⟩ 450
#guard sampleSizeOk ⟨.champsocephalusGunnari, .s48_3, false, false⟩ 120

-- Arts. 16 to 19: annual reporting
#guard totalCatchDue 2026 == ⟨2027, 7, 31⟩
#guard krillVesselDue 2027 == ⟨2027, 1, 1⟩
#guard krillStateDue 2027 == ⟨2027, 3, 1⟩
#guard crabDataDue [] ⟨2026, 8, 15⟩ ⟨2026, 10, 15⟩ == ⟨2026, 9, 25⟩
#guard crabDataDue [] ⟨2026, 9, 10⟩ ⟨2026, 10, 15⟩ == ⟨2026, 12, 15⟩
#guard crabDataDue [] ⟨2026, 8, 31⟩ ⟨2026, 10, 15⟩ == ⟨2026, 12, 15⟩
#guard squidDue 2026 == ⟨2026, 9, 25⟩

-- Arts. 21 to 26: inspection at sea
def christmas2026 : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]
#guard Date.ofDays (inspectorNamesDeadline [] ⟨2026, 12, 11⟩) == ⟨2026, 12, 25⟩
#guard Date.ofDays (inspectorNamesDeadline christmas2026 ⟨2026, 12, 11⟩) == ⟨2026, 12, 28⟩
#guard Inspector.valid ⟨true, true, true⟩
#guard !Inspector.valid ⟨false, true, true⟩
#guard activityPresumed ⟨false, false, true, false, false⟩
#guard !activityPresumed ⟨true, true, false, false, true⟩
#guard !activityPresumed ⟨false, false, false, false, false⟩
#guard requiredResponse true == .asSoonAsPracticable
#guard requiredResponse false == .immediately
#guard !mustRespond true false
#guard Date.ofDays (inspectorReportDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 3, 17⟩
#guard Date.ofDays (commissionReportDeadline [] ⟨2026, 3, 17⟩) == ⟨2026, 3, 24⟩
#guard Date.ofDays (ccamlrReportDeadline [] ⟨2026, 3, 17⟩) == ⟨2026, 4, 1⟩
#guard reportComplete true false
#guard Date.ofDays (proceedingsNoticeDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 3, 16⟩
#guard !mayFishAfterBreach true false

-- Art. 27 and Arts. 32 to 34: ports and non-Contracting Party vessels
def euLongliner : PortCall := ⟨true, false, true, false, false, false⟩
def noDeclaration : PortCall := { euLongliner with declaredNoIUU := false }
def distressed : PortCall := { noDeclaration with emergency := true }
def breach : PortCall := { euLongliner with evidenceOfBreach := true }
def ncpCarrier : PortCall := ⟨false, true, true, false, false, false⟩
def ncpProved : PortCall := { ncpCarrier with establishedCompliance := true }
def reefer : PortCall := ⟨false, false, false, false, false, false⟩
#guard portOutcome euLongliner == .landingAllowed
#guard portOutcome noDeclaration == .entryRefused
#guard portOutcome distressed == .landingAllowed
#guard portOutcome breach == .landingRefused
#guard portOutcome ncpCarrier == .landingRefused
#guard portOutcome ncpProved == .landingAllowed
#guard portOutcome reefer == .outOfScope
#guard mustNotifyRefusal (portOutcome breach)
#guard !mustNotifyRefusal (portOutcome euLongliner)
#guard inspectionTimely 48
#guard !inspectionTimely 49
#guard ncpPresumedIUU ⟨false, false, true⟩
#guard !ncpPresumedIUU ⟨false, false, false⟩
#guard informedRecipients.length == 3

-- Arts. 36 to 38
#guard implementedArticles.length == 21
#guard committeePeriodMonths == 1
#guard readReference "66/98" == "601/2004"
#guard readReference "1224/2009" == "1224/2009"

end EuLaw.Fisheries.CCAMLR.Tests
