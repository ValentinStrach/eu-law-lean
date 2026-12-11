import EuLawLean.Sanctions.IranYemenLibya

/-!
# Iran, Yemen and Libya sanctions: tests

Stylised cases. Every person and company is fictional; listed persons are placeholders. Amounts
are in euro cents. Holidays: none unless stated (`[]`), so working days are Monday to Friday.
-/

namespace EuLaw.Sanctions.IranYemenLibyaTests

open EuLaw.Time EuLaw.Sanctions EuLaw.Sanctions.Regime

/-! ## Shared skeleton -/

/-- Notified to the Sanctions Committee on Monday 2 November 2026: five working days end on
    Monday 9 November. -/
def committeeNov : CommitteeFacts := { notifiedOn := some ⟨2026, 11, 2⟩ }

#guard workingDaysEnd [] ⟨2026, 11, 2⟩ 5 = (⟨2026, 11, 9⟩ : Date).toDays
-- granted on the last day of the period: premature
#guard stepCleared [] ⟨2026, 11, 9⟩ committeeNov (.noObjection 5) = false
-- granted on Tuesday 10 November: cleared
#guard stepCleared [] ⟨2026, 11, 10⟩ committeeNov (.noObjection 5) = true
-- an objection on 6 November blocks
#guard stepCleared [] ⟨2026, 11, 10⟩ { committeeNov with objectionOn := some ⟨2026, 11, 6⟩ }
  (.noObjection 5) = false
-- a late objection (12 November) does not
#guard stepCleared [] ⟨2026, 11, 13⟩ { committeeNov with objectionOn := some ⟨2026, 11, 12⟩ }
  (.noObjection 5) = true
-- ten working days in advance: from 2 November, grant possible from 16 November
#guard stepCleared [] ⟨2026, 11, 13⟩ committeeNov (.advanceNotice 10) = false
#guard stepCleared [] ⟨2026, 11, 16⟩ committeeNov (.advanceNotice 10) = true

#guard humanitarianCarveOut .responsePlanNgo true = true
#guard humanitarianCarveOut .other true = false
#guard untilDay ⟨2026, 1, 1⟩ ⟨2025, 12, 31⟩ = true
#guard untilDay ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = false
#guard untilDayInclusive ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = true

/-! ## Yemen -/

/-- A listed person designated by the Committee on 7 November 2014 asks for basic needs. -/
def yemenApp : Application :=
  { listedOn := ⟨2014, 11, 7⟩, grantOn := ⟨2026, 11, 10⟩, authorised := true,
    committee := committeeNov }

#guard Yemen.permitted [] .basicNeeds yemenApp = true
#guard Yemen.permitted [] .basicNeeds { yemenApp with grantOn := ⟨2026, 11, 5⟩ } = false
-- extraordinary expenses need the Committee's approval
#guard Yemen.permitted [] .extraordinary yemenApp = false
#guard Yemen.permitted [] .extraordinary
  { yemenApp with committee := { committeeNov with approved := true } } = true
-- a 2012 lien qualifies under Art. 6; a 2015 judgment does not
#guard Yemen.permitted [] .priorLien
  { yemenApp with decision := some ⟨.judicialUnion, ⟨2012, 3, 1⟩⟩ } = true
#guard Yemen.permitted [] .priorLien
  { yemenApp with decision := some ⟨.judicialUnion, ⟨2015, 3, 1⟩⟩ } = false
#guard Yemen.claimBarred true .targetNational = false
#guard Yemen.claimBarred true .listed = true
#guard Yemen.includedInAnnexI false .humanRights = false

/-! ## Libya -/

/-- An Annex III person (Council listing on 28 February 2011) asks for extraordinary expenses;
    notice to the other Member States on 1 October 2026. -/
def libyaApp : Application :=
  { listedOn := ⟨2011, 2, 28⟩, grantOn := ⟨2026, 10, 15⟩, authorised := true,
    msNotifiedOn := some ⟨2026, 10, 1⟩ }

#guard Libya.permitted [] .extraordinary .III libyaApp ⟨2026, 10, 15⟩ = true
-- 13 days' notice is not two weeks
#guard Libya.permitted [] .extraordinary .III { libyaApp with grantOn := ⟨2026, 10, 14⟩ }
  ⟨2026, 10, 14⟩ = false
-- for a UN-designated (Annex II) person, Committee approval is needed instead
#guard Libya.permitted [] .extraordinary .II libyaApp ⟨2026, 10, 15⟩ = false
-- Art. 9(2): a Union judgment of 2020 can be relied on for an Annex III person
#guard Libya.permitted [] .lienOrDecision .III
  { libyaApp with decision := some ⟨.judicialUnion, ⟨2020, 5, 4⟩⟩ } ⟨2026, 10, 15⟩ = true
-- ... but under Art. 9(1) (Annex II) only a judgment before listing qualifies
#guard Libya.permitted [] .lienOrDecision .II
  { libyaApp with decision := some ⟨.judicialUnion, ⟨2020, 5, 4⟩⟩,
                  committee := { notifiedOn := some ⟨2026, 10, 1⟩ } } ⟨2026, 10, 15⟩ = false
-- Art. 14 port contracts: spent
#guard Libya.permitted [] .portAuthorities .III
  { libyaApp with contractOn := some ⟨2011, 5, 1⟩ } ⟨2011, 7, 14⟩ = true
#guard Libya.permitted [] .portAuthorities .III
  { libyaApp with contractOn := some ⟨2011, 5, 1⟩ } ⟨2026, 10, 15⟩ = false
#guard Libya.annexVIFrozen true true = true
#guard Libya.annexVIFrozen false true = false
-- arms: a non-lethal donation for humanitarian use is exempt; a rifle sale is not
#guard Libya.exportLawful [] { goods := .military, nonLethalHumanitarian := true } = true
#guard Libya.exportLawful [] { goods := .military, authorised := true } = false
#guard Libya.exportLawful [] { goods := .smugglingItems, authorised := true } = true
#guard Libya.exportLawful [] { goods := .smugglingItems, authorised := true, smugglingRisk := true }
  = false
#guard Libya.art11aMustAuthorise true true (.timeDeposit true) = true
#guard Libya.art11aMustAuthorise true false .fixedIncome = false
#guard Libya.art22aApplies ⟨2026, 10, 12⟩ = true
#guard Libya.art22aApplies ⟨2026, 10, 13⟩ = false
#guard Libya.claimBarred true .targetNational = true

/-! ## Iran (Regulation 267/2012) -/

-- An EU bank pays EUR 25 000 for medicines to an Iranian bank: notify only.
#guard Iran.art30Requirement .humanitarian 2500000 = .notify
-- EUR 120 000 for medicines: authorisation.
#guard Iran.art30Requirement .humanitarian 12000000 = .authorise
-- A EUR 45 000 family remittance: authorisation.
#guard Iran.art30Requirement .remittance 4500000 = .authorise
-- EUR 9 000 for a trade contract: nothing.
#guard Iran.art30Requirement .trade 900000 = .nothing
-- An equity investment through an Iranian bank: prohibited at any amount.
#guard Iran.art30Requirement .other 50000 = .prohibited
-- Transfers with a non-bank Iranian company: EUR 39 999.99 notify, EUR 40 000 authorise.
#guard Iran.art30aRequirement false 3999999 = .notify
#guard Iran.art30aRequirement false 4000000 = .authorise
-- Four linked payments of EUR 12 000 for one obligation: EUR 48 000, authorisation.
#guard Iran.art30aRequirement false (Iran.linkedAmount [1200000, 1200000, 1200000, 1200000])
  = .authorise
-- Art. 30b(4): request received Monday 7 December 2026, deemed granted absent objection within
-- four weeks (to Monday 4 January 2027)
#guard Iran.deemedGranted [] ⟨2026, 12, 7⟩ (some ⟨2027, 1, 4⟩) = false
#guard Iran.deemedGranted [] ⟨2026, 12, 7⟩ (some ⟨2027, 1, 5⟩) = true

-- wind-down: a contract of 15 September 2025 executed on 20 December 2025 vs 5 January 2026
#guard Iran.windDown ⟨2025, 9, 15⟩ ⟨2025, 12, 20⟩ = true
#guard Iran.windDown ⟨2025, 9, 15⟩ ⟨2026, 1, 5⟩ = false
#guard Iran.windDown ⟨2025, 10, 1⟩ ⟨2025, 12, 20⟩ = false

-- dual-use goods (Annex I) for a hospital in Iran: humanitarian authorisation
#guard Iran.supplyLawful []
    ({ goods := .annexI, humanitarian := true, authorised := true,
       committeeDetermination := true } : Iran.Supply) = true
-- the same without the Committee's determination (Annex I is an NSG item)
#guard Iran.supplyLawful [] { goods := .annexI, humanitarian := true, authorised := true } = false
-- Annex I goods for an EU embassy's visa section (Art. 7(1)(b), Regulation 2026/1867)
#guard Iran.supplyLawful []
    ({ goods := .annexI, diplomatic := true, authorised := true,
       committeeDetermination := true } : Iran.Supply) = true
-- MTCR item: never
#guard Iran.supplyLawful [] { goods := .annexIII, humanitarian := true, authorised := true } = false
-- gold sold to a private Iranian jeweller (not the government): not caught by Art. 15
#guard Iran.supplyLawful [] { goods := .gold } = true
#guard Iran.supplyLawful [] { goods := .gold, toGovernment := true } = false

-- crude oil: cargo exported from Iran in August 2025, notified 20 working days ahead
#guard Iran.purchaseLawful []
    ({ product := .crudeOil, exportedOn := some ⟨2025, 8, 20⟩,
       notifiedOn := some ⟨2025, 10, 1⟩, executedOn := ⟨2025, 11, 3⟩ } : Iran.Purchase) = true
#guard Iran.purchaseLawful []
    ({ product := .crudeOil, exportedOn := some ⟨2025, 8, 20⟩,
       notifiedOn := some ⟨2025, 10, 20⟩, executedOn := ⟨2025, 11, 3⟩ } : Iran.Purchase) = false
#guard Iran.purchaseLawful [] { product := .naturalGas, gasException := true } = true

-- freeze: basic needs of a UN-designated person; Committee no objection in 5 working days
def iranApp : Iran.FreezeApp :=
  { listedOn := ⟨2025, 9, 29⟩, grantOn := ⟨2026, 11, 10⟩, authorised := true,
    committee := committeeNov }
#guard Iran.permitted [] [] .basicNeeds .VIII iranApp = true
-- prior contract for an Annex VIII person: 10 working days without objection
#guard Iran.permitted [] [] .priorContract .VIII
  { iranApp with contractOn := some ⟨2025, 6, 1⟩, noContribution := true } = false
#guard Iran.permitted [] [] .priorContract .VIII
  { iranApp with contractOn := some ⟨2025, 6, 1⟩, noContribution := true,
                 grantOn := ⟨2026, 11, 17⟩ } = true
#guard Iran.permitted [] [] .diplomatic .VIII iranApp = false
#guard Iran.permitted [] [] .diplomatic .IX iranApp = true
#guard Iran.exemptionApplies .IX (.psa ⟨2004, 1, 1⟩ true) = true
#guard Iran.exemptionApplies .VIII (.psa ⟨2004, 1, 1⟩ true) = false

-- insurance
#guard Iran.insuranceProhibited { insured := .iranianEntity } = true
#guard Iran.insuranceProhibited { insured := .iranianEntity, unionCompulsoryOrMission := true }
  = false
#guard Iran.insuranceProhibited { insured := .agent, privateIndividual := true } = false
#guard Iran.insuranceProhibited { insured := .agent, privateIndividual := true, listed := true }
  = true
#guard Iran.bondDealingProhibited true ⟨2025, 10, 1⟩ = true
#guard Iran.bondDealingProhibited true ⟨2025, 9, 30⟩ = false
#guard Iran.classificationProhibited true ⟨2025, 12, 31⟩ = false
#guard Iran.classificationProhibited true ⟨2026, 1, 1⟩ = true

-- investment: a 2024 loan agreement with an Iranian refinery, informed 20 working days ahead
#guard Iran.investmentLawful []
  { sector := .oilGas, kind := .loanOrCredit, counterpart := { registeredInIran := true },
    contractOn := some ⟨2024, 3, 1⟩, informedOn := some ⟨2026, 11, 2⟩,
    transactionOn := ⟨2026, 11, 30⟩ } = true
-- a new joint venture with that refinery
#guard Iran.investmentLawful []
  { sector := .oilGas, kind := .jointVenture, counterpart := { registeredInIran := true },
    contractOn := some ⟨2024, 3, 1⟩, informedOn := some ⟨2026, 11, 2⟩,
    transactionOn := ⟨2026, 11, 30⟩ } = false
-- a PSA holder (Art. 39) is not Iranian for Art. 17(2)(b)
#guard Iran.investmentLawful []
  { sector := .oilGas, kind := .jointVenture,
    counterpart := { registeredInIran := true, psaHolder := true } } = true

-- Art. 43a: licence 2010, designation 2012, derogation of 72 months with subrogation: refused
#guard Iran.art43aPermitted []
  { licenceOn := ⟨2010, 1, 1⟩, designatedOn := ⟨2012, 1, 1⟩, necessary := true,
    derogationMonths := 72, licenceMonthsLeft := 120, subrogation := true,
    notifiedOn := some ⟨2026, 11, 2⟩, grantOn := ⟨2026, 11, 16⟩ } = false
#guard Iran.art43aPermitted []
  { licenceOn := ⟨2010, 1, 1⟩, designatedOn := ⟨2012, 1, 1⟩, necessary := true,
    derogationMonths := 60, licenceMonthsLeft := 120, subrogation := true,
    notifiedOn := some ⟨2026, 11, 2⟩, grantOn := ⟨2026, 11, 16⟩ } = true
#guard Iran.nextReviewDue ⟨2026, 7, 24⟩ = ⟨2027, 7, 24⟩
#guard Iran.claimBarred true .targetNational = true
#guard Iran.circumvents .art30 { objectOrEffect := true, acceptsPossibility := true } = true
#guard Iran.circumvents .art33 { objectOrEffect := true, intentional := true } = false

/-! ## Iran military support (Regulation 2023/1529) -/

-- drone engine parts for an Iranian hospital's medical drones, non-military end user
#guard IranMilitary.exportLawful
  { nonMilitary := true, permittedPurpose := true, authorised := true } = true
#guard IranMilitary.exportLawful { permittedPurpose := true, authorised := true } = false
-- export to Armenia routed through Iran
#guard IranMilitary.exportLawful { toIran := false, transitViaIran := true } = false
#guard IranMilitary.exportLawful { toIran := false } = true
-- original wind-down: contract 1 July 2023, performed 20 October 2023 (yes) vs 30 October (no)
#guard IranMilitary.exportLawful { contractOn := some ⟨2023, 7, 1⟩, performedOn := ⟨2023, 10, 20⟩ }
  = true
#guard IranMilitary.exportLawful { contractOn := some ⟨2023, 7, 1⟩, performedOn := ⟨2023, 10, 30⟩ }
  = false
#guard (IranMilitary.PortGround.ownedBySubsidiary 5000).valid = true
#guard (IranMilitary.PortGround.ownedBySubsidiary 4999).valid = false
#guard IranMilitary.Criterion.navigation.availableOn ⟨2026, 5, 26⟩ = false
#guard IranMilitary.Criterion.navigation.availableOn ⟨2026, 5, 27⟩ = true
-- listed on Monday 27 July 2026: six weeks end on Monday 7 September 2026
#guard IranMilitary.listedReportDeadline [] ⟨2026, 7, 27⟩ = (⟨2026, 9, 7⟩ : Date).toDays
#guard IranMilitary.failureToReport [] ⟨2026, 7, 27⟩ (some ⟨2026, 9, 8⟩) ⟨2026, 12, 11⟩ = true
#guard IranMilitary.permitted [] .humanitarian
  { listedOn := ⟨2024, 11, 18⟩, grantOn := ⟨2026, 12, 1⟩ } (some ⟨2026, 11, 23⟩) none = true
#guard IranMilitary.permitted [] .groundHandling
  { listedOn := ⟨2024, 11, 18⟩, grantOn := ⟨2026, 12, 1⟩, authorised := true, entryNumber := 11 }
  = true
#guard IranMilitary.inForceOn ⟨2027, 7, 27⟩ = true
#guard IranMilitary.inForceOn ⟨2027, 7, 28⟩ = false

end EuLaw.Sanctions.IranYemenLibyaTests
