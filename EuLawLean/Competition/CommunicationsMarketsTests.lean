import EuLawLean.Competition.CommunicationsMarkets

/-!
# Tests for competition in electronic communications networks and services
-/

namespace EuLaw.Competition.CommunicationsMarkets.Tests

-- Arts. 1, 2: infrastructure, transmission services and content activities are distinct.
private def publicFibre : Network := ⟨true, true, none⟩
private def factoryDataNetwork : Network := ⟨true, false, none⟩
private def electricityOnly : Network := ⟨true, false, some false⟩
private def paidCarriage : Service := ⟨true, true, false, true⟩
private def privateCarriage := { paidCarriage with availableToPublic := false }
private def broadcasterContent : Service := ⟨true, false, true, true⟩
-- The webmail provider in C-193/18 did not supply the internet access and its service
-- was not mainly signal carriage. The paid PSTN calling feature in C-142/18 did
-- qualify even though transmission/termination were contracted to authorised carriers.
private def webmailOnly : Service := ⟨true, false, false, true⟩
#guard !webmailOnly.inScope && paidCarriage.inScope && !broadcasterContent.inScope
#guard publicFibre.isPublic && !factoryDataNetwork.isPublic
#guard !electricityOnly.isPublic
#guard !electricityOnly.inScope && { electricityOnly with electricityCableSignalUse := some true }.inScope
#guard entryEntitlement (.extendNetwork factoryDataNetwork)
#guard !entryEntitlement (.establishNetwork electricityOnly)
#guard entryEntitlement (.provideService privateCarriage)
#guard !{ paidCarriage with normallyRemunerated := false }.inScope

private def fair : Criteria := ⟨true, true, true, true⟩
private def favoursIncumbents := { fair with nonDiscriminatory := false }
private def noPrivilege : Grant := { byMemberStateInstrument := false }
private def statutoryMonopoly : Grant := { byMemberStateInstrument := true, soleMarketReservation := true }
private def incumbents : Grant := {
  byMemberStateInstrument := true, limitedBeneficiaries := true,
  designatesOrCapsAtLeastTwo := some favoursIncumbents }
private def selectiveDiscount : Grant := {
  byMemberStateInstrument := true, limitedBeneficiaries := true,
  materialAdvantage := some favoursIncumbents }

-- Arts. 1(5), (6), 2(1): a State-granted material advantage is enough in its own right.
-- A private exclusivity agreement or a selection on the three statutory criteria differs.
#guard prohibitedByArt2Para1 (.establishNetwork factoryDataNetwork) statutoryMonopoly
#guard prohibitedByArt2Para1 (.provideNetwork publicFibre) selectiveDiscount
#guard prohibitedByArt2Para1 (.provideService paidCarriage) incumbents
#guard !prohibitedByArt2Para1 (.provideService privateCarriage) incumbents
#guard !prohibitedByArt2Para1 (.provideService broadcasterContent) statutoryMonopoly
#guard !{ statutoryMonopoly with byMemberStateInstrument := false }.exclusive
#guard !{ incumbents with designatesOrCapsAtLeastTwo := some fair }.special
#guard !{ incumbents with limitedBeneficiaries := false }.special
#guard !{ incumbents with designatesOrCapsAtLeastTwo := some { fair with transparent := false } }.special
#guard prohibitedByArt2Para1 (.extendNetwork publicFibre true) statutoryMonopoly

-- Art. 2(3): an entrant is protected when it uses its own network, leases a competitor's
-- fibre or shares facilities or sites, subject to the applicable communications framework.
#guard restrictionProhibited paidCarriage .ownNetwork false
#guard restrictionProhibited paidCarriage .thirdPartyInfrastructure false
#guard restrictionProhibited paidCarriage .sharedNetwork false
#guard restrictionProhibited paidCarriage .sharedFacility false
#guard restrictionProhibited paidCarriage .sharedSite false
#guard !restrictionProhibited paidCarriage .sharedSite true
#guard !restrictionProhibited webmailOnly .ownNetwork false
-- Art. 2(4), (5): one unpublished condition defeats the authorisation test. Direct access
-- to an independent court suffices; review by the ministry alone does not.
#guard authorisationComplies fair [fair]
#guard !authorisationComplies fair [fair, { fair with transparent := false }]
#guard preventionProcedureComplies true (.directCourt true)
#guard preventionProcedureComplies true (.initialBody true true)
#guard !preventionProcedureComplies true (.initialBody true false)
#guard !preventionProcedureComplies true (.initialBody false true)
#guard !preventionProcedureComplies false (.directCourt true)
-- Art. 3: dominant vertically integrated public network provider preferring its own activity.
#guard ownActivityDiscriminationProhibited factoryDataNetwork true true true
#guard !ownActivityDiscriminationProhibited publicFibre false true true
#guard !ownActivityDiscriminationProhibited publicFibre true true false

-- Art. 4: a licence for a particular frequency does not by itself reserve the entire market.
-- Protecting broadcast pluralism can justify a distinct procedure, not a discriminatory
-- reservation or a disproportionate blanket FM renewal bar of the kind ruled on in C-92/23.
private def pluralism : BroadcastProcedure := ⟨true, true, true⟩
private def formalQuotaBreaches : QuotaReportingRefusal := ⟨true, true, true⟩
#guard frequencyAwardComplies noPrivilege fair
#guard frequencyAwardComplies noPrivilege fair (some pluralism)
#guard !frequencyAwardComplies statutoryMonopoly fair (some pluralism)
#guard !frequencyAwardComplies noPrivilege favoursIncumbents (some pluralism)
#guard !frequencyAwardComplies noPrivilege fair (some { pluralism with generalInterestObjective := false })
#guard !frequencyAwardComplies noPrivilege fair (some pluralism) (some formalQuotaBreaches)
#guard !frequencyAwardComplies noPrivilege { fair with proportionate := false } none
  (some { formalQuotaBreaches with finesAlreadyProducedFullCompliance := false })
-- Art. 5 also covers a privilege in telephone directory enquiries, separate from carriage.
#guard directoryRightMustEnd .directoryPublication statutoryMonopoly
#guard directoryRightMustEnd .directoryEnquiries selectiveDiscount
#guard !directoryRightMustEnd .directoryPublication noPrivilege

-- Art. 6: a public provider serves part of the universal-service obligation. Financing
-- that neglects its assigned part fails even with transparent rates and Commission notice.
private def fund : NetCostScheme := ⟨fair, true, true, true, true, true⟩
#guard fund.complies
#guard !{ fund with publicObligationTakenIntoAccount := false }.complies
#guard { fund with dutyOnPublicOperator := false, publicObligationTakenIntoAccount := false }.complies
#guard !{ fund with communicatedToCommission := false }.complies
#guard !{ fund with leastMarketDistortion := false }.complies

-- Art. 7: an authorised operator of two interworking stations may receive capacity offers.
-- A space-segment supplier may verify conformity for its own capacity. The verification
-- limb is not made conditional on the network operator already having an authorisation.
private def offer : SpaceSegment := ⟨2, true, true, false, true, true, true⟩
#guard !earthStationNetwork 1 true && !earthStationNetwork 2 false
#guard offer.complies
#guard !{ offer with regulatoryObstacleToOffer := true }.complies
#guard !{ offer with operatorAuthorised := false, verificationAllowed := false }.complies
#guard { offer with forUseWithSupplierSegment := false, verificationAllowed := false }.complies
#guard conventionStepsRequired true true && !conventionStepsRequired false true

-- Art. 8: the controlled incumbent dominates both markets and operates a cable TV
-- network established with privileges in the same area. Separate divisions do not meet
-- the requirement of distinct legal entities. Change one statutory condition at a time.
private def incumbent : CableOperator := {
  otherNetwork := publicFibre, cable := ⟨true, true⟩,
  controlledByThatMemberState := true, benefitsFromSpecialRights := false,
  substantialPartOfInternalMarket := true, dominantInPublicNetworks := true,
  dominantServiceMarket := some .publiclyAvailableTelephone,
  cableEstablishedUnderSpecialOrExclusiveRightInSameArea := true }
#guard incumbent.separationRequired false
#guard !incumbent.operationComplies false false && incumbent.operationComplies false true
#guard incumbent.operationComplies true false
#guard { incumbent with controlledByThatMemberState := false, benefitsFromSpecialRights := true }.separationRequired false
#guard !{ incumbent with controlledByThatMemberState := false }.separationRequired false
#guard !{ incumbent with otherNetwork := factoryDataNetwork }.separationRequired false
#guard !{ incumbent with cable := ⟨true, false⟩ }.separationRequired false
#guard !{ incumbent with cable := ⟨false, true⟩ }.separationRequired false
#guard !{ incumbent with dominantServiceMarket := some .otherService }.separationRequired false
#guard { incumbent with dominantServiceMarket := some .publicVoiceTelephony }.separationRequired false
#guard !{ incumbent with substantialPartOfInternalMarket := false }.separationRequired false
#guard !{ incumbent with cableEstablishedUnderSpecialOrExclusiveRightInSameArea := false }.separationRequired false

-- Art. 8(3), (4): complete notification and proper disclosure are distinct from an effective
-- Commission decision ending separation. There is no unilateral opt-out or fixed waiting time.
private def localLoop : LocalLoopNotice := ⟨true, true, true, true, true, true⟩
#guard localLoop.complies && incumbent.separationRequired false
#guard !{ localLoop with notifiedCommission := false }.complies
#guard !{ localLoop with detailedMarketDescription := false }.complies
#guard !{ localLoop with informationMadeAvailableWithDueRegardToBusinessSecrets := false }.complies
#guard (SeparationReview.pending true).complies && !(SeparationReview.pending false).complies
#guard !(SeparationReview.decided true false).complies && (SeparationReview.decided true true).complies

-- Arts. 8(5), 9, 10, 11 and 12: historical review, information and repeal dates differ.
#guard inForce == ⟨2002, 10, 7⟩
#guard !addresses ⟨2002, 10, 6⟩ true && addresses ⟨2002, 10, 7⟩ true
#guard !addresses ⟨2026, 12, 12⟩ false
#guard reviewDeadline == ⟨2004, 12, 31⟩
#guard complianceInformationTimely ⟨2003, 7, 24⟩ true
#guard !complianceInformationTimely ⟨2003, 7, 25⟩ true
#guard !complianceInformationTimely ⟨2003, 7, 24⟩ false
#guard correspondingArticle ⟨2003, 7, 24⟩ .cableNetworks == none
#guard correspondingArticle ⟨2003, 7, 25⟩ .cableNetworks == some 8
#guard correspondingArticle ⟨2026, 12, 12⟩ .satellites94_46 == some 7
#guard Predecessor.dir94_46.preservedDeadline == ⟨1995, 8, 8⟩
#guard Predecessor.dir1999_64.preservedDeadline == ⟨2000, 4, 30⟩

end EuLaw.Competition.CommunicationsMarkets.Tests
