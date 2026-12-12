import EuLawLean.Competition.ResearchAgreements

namespace EuLaw.Competition.ResearchAgreements.Tests

open EuLaw.Time EuLaw.Competition.BlockExemptions

-- Two instrument makers develop an optical sensor. Both receive the resulting patents and
-- know-how when available, with non-obstructive fees. Each can use the other's background.
private def maker : PartyTerms :=
  { kind := .other, furtherResearchAccess := true, exploitationAccess := .full
    resultingIPAndKnowHowIncluded := true, accessAsSoonAsAvailable := true
    resultsFeeNonObstructive := true, needsIndispensableBackground := true
    backgroundAccessGranted := true, backgroundFeeNonObstructive := true }

private def values (parties other market : Nat) : YearData :=
  { salesValue := some ⟨parties, other, market⟩, salesVolume := none, reliableEstimate := none }

private def consortium : Contract :=
  { effectiveFrom := ⟨2024, 1, 1⟩, parties := [maker, maker], mode := .joint
    competingAtResearchConclusion := true, initialRelevantMarkets := [.representative (values 25 0 100)]
    jointExploitation := none, researchEnd := ⟨2028, 6, 30⟩, firstInternalMarketing := none
    postPeriodShares := [] }

private def review : Date := ⟨2026, 12, 12⟩
#guard consortium.protectionOn review == .wholeAgreement
#guard consortium.protectionOn ⟨2023, 12, 31⟩ == .notEstablished
#guard { consortium with effectiveUntil := some ⟨2026, 12, 11⟩ }.protectionOn review == .notEstablished
#guard { consortium with parties := [maker] }.protectionOn review == .notEstablished

-- Art. 3(5)-(6): an academic research partner can agree to research-only use; industry
-- cannot simply be denied exploitation. Lawfully specialised exploitation remains possible.
private def academic : PartyTerms :=
  { maker with kind := .academicBody, exploitationAccess := .researchOnlyByAgreement }
#guard { consortium with parties := [academic, maker] }.protectionOn review == .wholeAgreement
#guard { consortium with parties := [{ academic with kind := .other }, maker] }.protectionOn review
  == .notEstablished
#guard { consortium with parties := [{ academic with kind := .commercialResearchProvider true }, maker]
  }.protectionOn review == .notEstablished
#guard { consortium with parties := [{ academic with kind := .commercialResearchProvider false }, maker]
  }.protectionOn review == .wholeAgreement
#guard { consortium with parties := [{ academic with furtherResearchAccess := false }, maker]
  }.protectionOn review == .notEstablished
#guard { consortium with parties := [{ maker with exploitationAccess := .correspondingToLawfulExploitationRights },
  maker] }.protectionOn review == .wholeAgreement
#guard { consortium with parties := [{ academic with resultsFeeNonObstructive := false }, maker]
  }.protectionOn review == .notEstablished

-- Art. 4: a prohibitive background licence fee defeats access where indispensable for
-- exploitation without joint exploitation. No licence is required for unnecessary know-how.
private def highFee : PartyTerms := { maker with backgroundFeeNonObstructive := false }
#guard { consortium with parties := [maker, highFee] }.protectionOn review == .notEstablished
#guard { consortium with parties := [maker, { highFee with needsIndispensableBackground := false }]
  }.protectionOn review == .wholeAgreement

-- Art. 5 and Art. 8(b)-(c): joint licensing can justify joint licence fees to immediate
-- licensees, but does not excuse a specialised producer from fulfilling others' supply orders.
private def joint : JointTerms :=
  { allResultsIndispensable := true, allResultsProtectedOrKnowHow := true, specialisedProducer := true
    mustFillOtherPartiesOrders := false, distribution := .other, jointProduction := false
    jointLicensingByJointTeamOrEntrusted := true }
private def exploit := { consortium with jointExploitation := some joint, restrictions := [.priceFixing true] }
#guard exploit.protectionOn review == .notEstablished
#guard { exploit with jointExploitation := some { joint with mustFillOtherPartiesOrders := true }
  }.protectionOn review == .wholeAgreement
#guard { exploit with jointExploitation := some { joint with distribution := .jointTeamOrJointlyEntrusted }
  }.protectionOn review == .wholeAgreement
#guard { exploit with jointExploitation := some { joint with distribution := .producerAloneByAgreement }
  }.protectionOn review == .wholeAgreement
#guard { exploit with jointExploitation := some { joint with
    distribution := .producerAloneByAgreement, jointLicensingByJointTeamOrEntrusted := false } }.protectionOn review == .notEstablished
#guard { consortium with restrictions := [.nonCompeteDuringExploitation] }.protectionOn review
  == .notEstablished

-- Arts. 6-7: one agreement is between competitors with 24% market share. If the work was
-- paid for, the financier's other R&D partner for *the same sensor* adds a further 2%.
private def dualFunding := { consortium with initialRelevantMarkets := [.representative (values 24 2 100)] }
#guard dualFunding.protectionOn review == .wholeAgreement
#guard { dualFunding with mode := .paidFor }.protectionOn review == .notEstablished
-- One stricter technology market, even just above 25%, prevents a positive assessment.
#guard { consortium with initialRelevantMarkets :=
  [.representative (values 20 0 100), .representative (values 250001 0 1000000)] }.protectionOn review
  == .notEstablished
-- A prior-year shock: the three annual *shares* average exactly 25%; pooling sales would
-- produce a much higher percentage. If the last year is representative, its 45% applies.
private def shock : ReferenceYears :=
  .unrepresentative (values 450 0 1000) (values 15 0 100) (values 15 0 100)
#guard shock.thresholdBasisPoints .joint == some 2500
#guard { consortium with initialRelevantMarkets := [shock] }.protectionOn review == .wholeAgreement
#guard { consortium with initialRelevantMarkets := [.representative (values 450 0 1000)] }.protectionOn review
  == .notEstablished
private def fallback : YearData :=
  { salesValue := none, salesVolume := some ⟨26, 0, 100⟩, reliableEstimate := some ⟨20, 0, 100⟩ }
#guard { consortium with initialRelevantMarkets := [.representative fallback] }.protectionOn review
  == .notEstablished
#guard { consortium with initialRelevantMarkets := [.representative { fallback with salesVolume := none }]
  }.protectionOn review == .wholeAgreement
#guard { consortium with initialRelevantMarkets := [] }.protectionOn review == .notEstablished
#guard { consortium with competingAtResearchConclusion := false, initialRelevantMarkets := []
  }.protectionOn review == .wholeAgreement

-- Art. 6(3)-(5): follow-on joint exploitation of earlier research between the same parties.
-- The 2020 EU launch gives the seventh anniversary in 2027. The first excess is assessed
-- in 2028 from preceding-year data. Both subsequent calendar years (2029, 2030) count.
private def followOn : Contract :=
  { consortium with
    effectiveFrom := ⟨2023, 7, 1⟩, priorAgreementSameParties := some true
    researchEnd := ⟨2019, 12, 31⟩, firstInternalMarketing := some ⟨2020, 3, 1⟩
    jointExploitation := some { joint with mustFillOtherPartiesOrders := true }
    postPeriodShares := [2400, 2700, 2800, 2900, 3000, 2300] }
#guard followOn.protectionOn ⟨2027, 3, 1⟩ == .wholeAgreement
#guard followOn.protectionOn ⟨2030, 12, 31⟩ == .wholeAgreement
#guard followOn.protectionOn ⟨2031, 1, 1⟩ == .notEstablished
#guard followOn.protectionOn ⟨2032, 1, 1⟩ == .wholeAgreement
#guard { followOn with postPeriodShares := [2501, 2501] }.protectionOn ⟨2027, 3, 1⟩ == .wholeAgreement
#guard { followOn with postPeriodShares := [2501, 2501] }.protectionOn ⟨2027, 3, 2⟩ == .notEstablished
#guard { followOn with postPeriodShares := [] }.protectionOn ⟨2027, 3, 1⟩ == .wholeAgreement
#guard { followOn with postPeriodShares := [] }.protectionOn ⟨2027, 3, 2⟩ == .notEstablished
#guard { followOn with postPeriodShares := [2400] }.protectionOn ⟨2028, 1, 1⟩ == .notEstablished
#guard { followOn with priorAgreementSameParties := some false }.protectionOn review == .notEstablished
#guard { followOn with jointExploitation := none }.protectionOn review == .notEstablished
#guard followOn.protectionOn ⟨2035, 7, 1⟩ == .notEstablished

-- A leap-day launch reaches the end of February 2027. Sunday 28 February rolls to
-- Monday 1 March, protected through its last hour.
private def leapLaunch := { followOn with firstInternalMarketing := some ⟨2020, 2, 29⟩, postPeriodShares := [] }
#guard RnD.jointExploitationLastDay ⟨2020, 2, 29⟩ [] == ⟨2027, 3, 1⟩
#guard leapLaunch.protectionOn ⟨2027, 3, 1⟩ == .wholeAgreement
#guard leapLaunch.protectionOn ⟨2027, 3, 2⟩ == .notEstablished

-- Friday 31 December 2027 is the actual last day. The 24% share at expiry enables
-- grace for the 27% observation in 2028. A 26% share at expiry does not.
private def yearEndLaunch :=
  { followOn with firstInternalMarketing := some ⟨2020, 12, 31⟩, postPeriodShares := [2400, 2700] }
#guard { yearEndLaunch with postPeriodShares := [2600, 2700] }.protectionOn ⟨2027, 12, 31⟩ == .wholeAgreement
#guard { yearEndLaunch with postPeriodShares := [2600, 2700] }.protectionOn ⟨2028, 1, 1⟩ == .notEstablished
#guard yearEndLaunch.protectionOn ⟨2028, 1, 1⟩ == .wholeAgreement

-- Sunday 31 December 2028, followed by a public holiday on Monday 1 January.
-- The first share observation belongs to 2029, the year of the actual last day.
private def rolledLaunch :=
  { followOn with
    firstInternalMarketing := some ⟨2021, 12, 31⟩
    marketingPeriodHolidays := [⟨2029, 1, 1⟩]
    postPeriodShares := [2400] }
#guard RnD.jointExploitationLastDay ⟨2021, 12, 31⟩ [⟨2029, 1, 1⟩] == ⟨2029, 1, 2⟩
#guard { rolledLaunch with postPeriodShares := [] }.protectionOn ⟨2029, 1, 2⟩ == .wholeAgreement
#guard { rolledLaunch with postPeriodShares := [] }.protectionOn ⟨2029, 1, 3⟩ == .notEstablished
#guard rolledLaunch.protectionOn ⟨2029, 1, 3⟩ == .wholeAgreement
#guard rolledLaunch.protectionOn ⟨2030, 1, 1⟩ == .notEstablished

-- Art. 9(3): the agreement containing an inseparable excluded obligation cannot claim
-- the BER. With severability only the remainder qualifies. A hardcore restriction defeats both.
private def patentBan := { consortium with obligations := [noChallengeTerm true true false true false] }
#guard patentBan.protectionOn review == .notEstablished
#guard { patentBan with excludedTermsSeverable := true }.protectionOn review == .severableRemainder
#guard { patentBan with excludedTermsSeverable := true, restrictions := [.otherOutputLimit]
  }.protectionOn review == .notEstablished
#guard { consortium with obligations := [.terminationOnChallenge] }.protectionOn review == .wholeAgreement

-- A ban concerning a party-held results patent after agreement expiry is excluded.
-- A patent held solely outside the internal market falls outside Art. 9(1)(a).
#guard { consortium with obligations := [noChallengeTerm true false true false true] }.protectionOn review
  == .notEstablished
#guard { consortium with obligations := [noChallengeTerm false false true false true] }.protectionOn review
  == .wholeAgreement
-- Merely promising that a party will exploit the results cannot justify a ban on licensing.
#guard { consortium with obligations := [thirdPartyLicenceBan true false] }.protectionOn review
  == .notEstablished
#guard { consortium with obligations := [thirdPartyLicenceBan true true] }.protectionOn review
  == .wholeAgreement

-- Art. 12: an agreement already in force on 30 June 2023 qualifies for transition on proof
-- of the old BER conditions. Preceding-year share was 24%, but the new mandatory
-- unrepresentative-year calculation gives 28% using all three reference years.
private def oldAgreement :=
  { consortium with
    effectiveFrom := ⟨2023, 6, 30⟩, meetsPreviousRegulation := true
    initialRelevantMarkets := [.unrepresentative (values 24 0 100) (values 30 0 100) (values 30 0 100)] }
#guard oldAgreement.protectionOn ⟨2023, 7, 1⟩ == .transition
#guard oldAgreement.protectionOn ⟨2025, 6, 30⟩ == .transition
#guard oldAgreement.protectionOn ⟨2025, 7, 1⟩ == .notEstablished
#guard { oldAgreement with effectiveFrom := ⟨2023, 7, 1⟩ }.protectionOn ⟨2023, 7, 1⟩ == .notEstablished

end EuLaw.Competition.ResearchAgreements.Tests
