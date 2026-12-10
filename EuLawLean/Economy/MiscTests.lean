import EuLawLean.Economy.Misc

/-!
# EEPR (Regulation (EC) No 663/2009) and Regulation (EU) No 55/2013: tests

Worked cases for `Misc.lean`. Amounts checked against the consolidated text 02009R0663-20181224
and the OJ text of 55/2013; changeover dates against the Council decisions in CELLAR.
-/

namespace EuLaw.Economy.MiscTests

open EuLaw.Time EuLaw.Economy.Misc

/-! ## EEPR -/

open EEPR in
section

-- Art. 3(1): the split.
#guard allocation .gasElectricity + allocation .offshoreWind + allocation .ccs == envelope
#guard total offshoreWind == 565
#guard total ccs == 1050

-- Arts. 7 and 9: Estlink-2 (cap EUR 100 m), consortium of TSOs with both States' agreement,
-- EUR 100 m requested on EUR 320 m of eligible costs (31 %): eligible.
#guard eligible {
    sub := .gasElectricity, annexCapM := some 100, applicant := .undertakings,
    allStatesAgree := true, requested := 100000000, eligibleCosts := 320000000 }

-- Same without the agreement of all Member States concerned: ineligible (Art. 7(2)(b)).
#guard !eligible {
    sub := .gasElectricity, annexCapM := some 100, applicant := .undertakings,
    requested := 100000000, eligibleCosts := 320000000 }

-- Above the 50 % ceiling (Art. 9(2)): EUR 100 m on EUR 150 m of costs.
#guard !eligible {
    sub := .gasElectricity, annexCapM := some 100, applicant := .memberStates,
    requested := 100000000, eligibleCosts := 150000000 }

-- Above the Annex cap: EUR 120 m for a EUR 100 m project.
#guard !eligible {
    sub := .gasElectricity, annexCapM := some 100, applicant := .memberStates,
    requested := 120000000, eligibleCosts := 400000000 }

-- Art. 13(1): offshore wind proposal must be led by a commercial undertaking.
#guard eligible {
    sub := .offshoreWind, annexCapM := some 10, applicant := .undertakings,
    ledByCommercial := true, requested := 10000000, eligibleCosts := 20000000 }
#guard !eligible {
    sub := .offshoreWind, annexCapM := some 10, applicant := .memberStates,
    ledByCommercial := true, requested := 10000000, eligibleCosts := 20000000 }

-- Art. 18 and 20: CCS at 80 % of costs, 90 % capture on 858 MW (Belchatow): eligible.
#guard eligible {
    sub := .ccs, annexCapM := some 180, applicant := .undertakings,
    capturePct := 90, powerInstallation := true, outputMW := 858, knowledgeDeclaration := true,
    requested := 180000000, eligibleCosts := 225000000 }

-- CCS with 75 % capture, or without the knowledge declaration: ineligible.
#guard !eligible {
    sub := .ccs, annexCapM := some 180, applicant := .undertakings,
    capturePct := 75, powerInstallation := true, outputMW := 858, knowledgeDeclaration := true,
    requested := 180000000, eligibleCosts := 225000000 }
#guard !eligible {
    sub := .ccs, annexCapM := some 180, applicant := .undertakings,
    capturePct := 90, powerInstallation := true, outputMW := 858,
    requested := 180000000, eligibleCosts := 225000000 }

-- Industrial CCS (Florange steel plant): the 250 MW rule only binds power installations.
#guard eligible {
    sub := .ccs, annexCapM := some 50, applicant := .undertakings,
    capturePct := 80, knowledgeDeclaration := true,
    requested := 50000000, eligibleCosts := 70000000 }

-- Art. 17(3): one CCS proposal per Member State.
#guard ccsSelectionOk ["DE", "NL", "PL", "ES", "UK", "IT"]
#guard !ccsSelectionOk ["DE", "NL", "DE"]

-- Dates.
#guard chapterIIExpenditureEligible ⟨2009, 7, 13⟩
#guard !chapterIIExpenditureEligible ⟨2009, 7, 12⟩
#guard chapterIICommitmentOk ⟨2010, 12, 31⟩
#guard !chapterIICommitmentOk ⟨2011, 1, 3⟩
#guard allocationAllowed ⟨2014, 3, 31⟩
#guard !allocationAllowed ⟨2014, 4, 1⟩
#guard investmentTermOk ⟨2034, 3, 31⟩
#guard !investmentTermOk ⟨2035, 1, 1⟩
#guard phase ⟨2010, 6, 1⟩ == .commitments
#guard phase ⟨2012, 6, 1⟩ == .allocation
#guard phase ⟨2026, 12, 10⟩ == .investmentsRunning
#guard phase ⟨2034, 4, 1⟩ == .spent

-- Facility: technical assistance within 15 % of EUR 146 344 644,50.
#guard technicalAssistanceOk 2195169667
#guard !technicalAssistanceOk 2195169668
#guard unionExposure 20000000000 == facilityContributionCents
#guard unionExposure 100 == 100
#guard beneficiaryOk .localAuthority
#guard !beneficiaryOk .nationalAuthority
#guard beneficiaryOk .nationalAuthority (dulyJustified := true)
#guard !beneficiaryOk .privateCompany
#guard ({
    climateCommitment := true, multiAnnualStrategy := true,
    publicAccountability := true } : AuthorityConditions).ok
#guard !({
    climateCommitment := true, multiAnnualStrategy := false,
    publicAccountability := true } : AuthorityConditions).ok
#guard vatEligible false && !vatEligible true

end

/-! ## Regulation (EU) No 55/2013 -/

open EuroCashExt in
section

-- Lithuania: decision 23 July 2014, euro 1 January 2015.
#guard appliesVia55 lithuania ⟨2014, 7, 23⟩
#guard !appliesVia55 lithuania ⟨2014, 7, 22⟩
#guard !appliesVia55 lithuania ⟨2015, 1, 1⟩
#guard applies1214 lithuania ⟨2015, 1, 1⟩

-- Croatia: decision 12 July 2022, euro 1 January 2023.
#guard appliesVia55 croatia ⟨2022, 10, 1⟩
#guard !applies1214 croatia ⟨2022, 7, 11⟩

-- Latvia: never covered (decision 9 July 2013, euro 1 January 2014, 55/2013 in force from
-- 24 January 2014).
#guard !appliesVia55 latvia ⟨2013, 12, 31⟩
#guard applies1214 latvia ⟨2014, 1, 1⟩

-- A hypothetical future accession: decision 10 July 2027, euro 1 January 2028.
#guard appliesVia55 ⟨"XX", ⟨2027, 7, 10⟩, ⟨2028, 1, 1⟩⟩ ⟨2027, 9, 1⟩
#guard !appliesVia55 ⟨"XX", ⟨2027, 7, 10⟩, ⟨2028, 1, 1⟩⟩ ⟨2026, 12, 10⟩

end

end EuLaw.Economy.MiscTests
