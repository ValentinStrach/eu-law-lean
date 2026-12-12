import EuLawLean.Finance.EuVECA

/-!
# Tests for the EuVECA module (Regulation (EU) No 345/2013, consolidated 9 January 2024)

Realistic cases: the scope of a seed fund manager and of an authorised AIFM, start-ups and
listed companies as portfolio undertakings, the portfolio of an early-stage fund, investor
eligibility, own funds of a growing manager, pre-marketing, registration deadlines and the loss
of the designation.
-/

namespace EuLaw.Finance.EuVECA.Tests

open EuLaw.Time EuLaw.Finance.EuVECA

/-- Helper for the tests: EUR million, in cents. -/
def mio (n : Nat) : Nat := eur (n * 1000000)

/-! ## Dates (Arts. 17a and 28) -/

#guard Institutions.OfficialJournal.entryIntoForce published none == ⟨2013, 5, 15⟩
#guard !applies ⟨2013, 7, 21⟩
#guard applies ⟨2013, 7, 22⟩
#guard !esapApplies ⟨2027, 12, 31⟩
#guard esapApplies ⟨2028, 1, 10⟩

/-! ## Scope (Art. 2) -/

-- Seed fund manager, EUR 80 million, registered under Art. 3(3)(a) AIFMD: Art. 2(1).
#guard witnessManager.route == .registered
/-- Fixture: Exactly EUR 500 million is "not exceeding" the threshold. -/
def at500 : Manager := { witnessManager with aum := mio 500 }
#guard at500.route == .registered
/-- Fixture, Art. 2(1)(a): one cent above EUR 500 million. -/
def above500 : Manager := { witnessManager with aum := mio 500 + 1 }
#guard above500.route == .outOfScope
/-- Fixture: Manager established outside the Union: outside Art. 2(1). -/
def nonEu : Manager := { witnessManager with establishedInUnion := false }
#guard nonEu.route == .outOfScope
/-- Fixture: Authorised AIFM with EUR 3 billion: Art. 2(2). -/
def bigAifm : Manager :=
  { aum := mio 3000, establishedInUnion := true, aifmdRegistered := false,
    aifmdAuthorised := true, managesQvcf := true }
#guard bigAifm.route == .authorised
-- Art. 2(2): the authorised AIFM is bound by Arts. 5, 6 and 13(1)(c), (i) but not Arts. 10, 14.
#guard binds .authorised .portfolio && binds .authorised .infoStrategyAndSupport
#guard !binds .authorised .ownFunds && !binds .authorised .managerRegistration
#guard binds .registered .ownFunds && !binds .registered .aifmdPowers
-- Art. 2(3) and Art. 3 last subparagraph.
#guard mayManageUcits true true true && !mayManageUcits false true true
#guard !mayBeExternalManagerOfOthers true

/-! ## Qualifying portfolio undertakings (Art. 3(d)) -/

#guard witnessStartup.qualifying
-- Scale-up with 499 persons qualifies; 500 does not.
#guard ({ witnessStartup with employees := 499 } : Undertaking).qualifying
#guard !({ witnessStartup with employees := 500 } : Undertaking).qualifying
-- Company listed on a regulated market, 300 persons, not an SME on a growth market.
#guard !({ witnessStartup with admitted := true, employees := 300 } : Undertaking).qualifying
/-- Fixture: SME on an SME growth market with 800 persons qualifies. -/
def growthSme : Undertaking :=
  { witnessStartup with admitted := true, employees := 800, smeOnGrowthMarket := true }
#guard growthSme.qualifying
-- Fintech authorised as an investment firm: excluded.
#guard !({ witnessStartup with excludedFinancial := true } : Undertaking).qualifying
/-- Fixture: Third-country start-up with tax agreements, country not listed by the FATF. -/
def thirdCountry : Undertaking :=
  { witnessStartup with inMemberState := false, taxAgreements := true }
#guard thirdCountry.qualifying
#guard !({ thirdCountry with fatfNonCooperative := true } : Undertaking).qualifying

/-! ## Qualifying investments (Art. 3(e)) -/

#guard Instrument.secondaryShares.qualifies true
#guard (Instrument.loan true).qualifies true && !(Instrument.loan false).qualifies true
-- Target fund with 8 % of its capital in other qualifying funds: eligible; 12 %: not.
#guard (Instrument.fundUnits (mio 8) (mio 100)).qualifies false
#guard !(Instrument.fundUnits (mio 12) (mio 100)).qualifies false

/-! ## Portfolio composition and leverage (Arts. 3(b) and 5) -/

#guard witnessPortfolio.compliant && witnessPortfolio.targetMet
/-- Fixture, Art. 5(1): investible EUR 54 million, 30 % is EUR 16,2 million; EUR 17 million of
    listed bonds is too much. -/
def tooManyBonds : Portfolio :=
  { witnessPortfolio with qualifying := mio 37, nonQualifying := mio 17 }
#guard !tooManyBonds.nonQualifyingOk && !tooManyBonds.targetMet
/-- Fixture, Art. 5(1): cash is not an investment; EUR 10 million of cash lowers the base to
    EUR 44 million. -/
def withCash : Portfolio := { witnessPortfolio with cash := mio 10, qualifying := mio 30 }
#guard !withCash.nonQualifyingOk
-- Loans of EUR 19 million exceed 30 % of EUR 60 million.
#guard !({ witnessPortfolio with loans := mio 19 } : Portfolio).loansOk
#guard ({ witnessPortfolio with loans := mio 18 } : Portfolio).loansOk
/-- Fixture, Art. 5(2) and (3): bridge facility of EUR 5 million, EUR 20 million uncalled. -/
def bridge : Leverage :=
  { exposure := mio 60, committed := mio 60, borrowings := mio 5, uncalled := mio 20 }
#guard bridge.ok
#guard !({ bridge with exposure := mio 70 } : Leverage).ok
#guard !({ bridge with borrowings := mio 25 } : Leverage).ok

/-! ## Eligible investors (Art. 6) -/

/-- Fixture, Art. 6(1): business angel committing EUR 100 000 with the statement. -/
def angel : Investor :=
  { perSeProfessional := false, mayBeTreatedAsProfessional := false, commitment := eur 100000,
    separateRiskStatement := true, managementInsider := false }
#guard angel.eligible
#guard !({ angel with commitment := eur 50000 } : Investor).eligible
#guard !({ angel with separateRiskStatement := false } : Investor).eligible
/-- Fixture: Pension fund (per se professional) committing EUR 20 000. -/
def pensionFund : Investor :=
  { angel with perSeProfessional := true, commitment := eur 20000, separateRiskStatement := false }
#guard pensionFund.eligible
/-- Fixture: Partner of the manager investing EUR 10 000 in its own fund (Art. 6(2)). -/
def partner : Investor :=
  { angel with managementInsider := true, commitment := eur 10000, separateRiskStatement := false }
#guard partner.eligible

/-! ## Own funds (Art. 10) -/

-- Small manager, EUR 200 000 of overheads, EUR 100 million: the initial capital governs.
#guard ownFundsRequirement (eur 200000) (mio 100) == eur 50000
-- EUR 400 million and no overheads: 50 000 + 0,02 % of 150 million = EUR 80 000.
#guard ownFundsRequirement 0 (mio 400) == eur 80000
-- EUR 1,2 million of overheads: 150 000 + 30 000 = EUR 180 000.
#guard ownFundsRequirement (eur 1200000) (mio 400) == eur 180000
-- A guarantee of EUR 1 million replaces only EUR 15 000 (half of 30 000).
#guard ownFundsWithGuarantee (eur 1200000) (mio 400) (eur 1000000) == eur 165000

/-! ## Pre-marketing (Art. 4a) -/

/-- Fixture, Art. 4a(1): teaser with a draft carrying both statements. -/
def teaser : PreMarketingInfo :=
  { sufficientToCommit := false, subscriptionForms := false, finalDocsUnestablished := false,
    drafts := true, draftsAllowDecision := false, draftsCarryStatements := true }
#guard teaser.permitted
#guard !({ teaser with subscriptionForms := true } : PreMarketingInfo).permitted
#guard !({ teaser with draftsCarryStatements := false } : PreMarketingInfo).permitted
-- Pre-marketing begun on Saturday 5 September 2026: letter by Monday 21 September.
#guard Date.ofDays (letterDeadline [] ⟨2026, 9, 5⟩) == ⟨2026, 9, 21⟩
-- Begun 10 June 2025: a professional subscription on 10 December 2026 is still marketing.
#guard deemedMarketing ⟨2025, 6, 10⟩ ⟨2026, 12, 10⟩ true
#guard !deemedMarketing ⟨2025, 6, 10⟩ ⟨2026, 12, 11⟩ true
#guard ThirdParty.tiedAgent.mayPreMarket && !ThirdParty.other.mayPreMarket

/-! ## Annual report (Art. 12) -/

#guard Date.ofDays (annualReportDeadline [] ⟨2025, 12, 31⟩) == ⟨2026, 6, 30⟩

/-! ## Information to investors (Art. 13) -/

/-- Fixture, Art. 13(1)(c) and (i) only. -/
def onlyStrategy : Disclosure :=
  { identity := false, ownFunds := false, strategy := true, riskProfile := false,
    valuation := false, remuneration := false, costs := false, performance := false,
    supportServices := true, changeProcedure := false }
#guard onlyStrategy.complete .authorised && !onlyStrategy.complete .registered

/-! ## Registration (Arts. 14, 14a, 14b) -/

/-- Fixture, Art. 14(2): a complete and suitable file. -/
def goodFile : RegistrationFile :=
  { goodRepute := true, experienced := true, complete := true, arrangementsSuitable := true }
#guard goodFile.registrable
#guard !({ goodFile with experienced := false } : RegistrationFile).registrable
-- Complete file on Monday 2 March 2026: two months end on Saturday 2 May, moved to Monday 4 May.
#guard Date.ofDays (registrationDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 5, 4⟩
-- Art. 14a(3): request of 15 October 2026, answer by Monday 16 November.
#guard Date.ofDays (homeAnswerDeadline [] ⟨2026, 10, 15⟩) == ⟨2026, 11, 16⟩
-- Art. 14(6): change notified 31 January 2026; one month ends Monday 2 March, extended 31 March.
#guard Date.ofDays (changeAssessmentEnd [] ⟨2026, 1, 31⟩ false) == ⟨2026, 3, 2⟩
#guard Date.ofDays (changeAssessmentEnd [] ⟨2026, 1, 31⟩ true) == ⟨2026, 3, 31⟩
#guard mayImplementChange [] ⟨2026, 1, 31⟩ false false ⟨2026, 3, 3⟩
#guard !mayImplementChange [] ⟨2026, 1, 31⟩ true false ⟨2026, 3, 3⟩
#guard !mayImplementChange [] ⟨2026, 1, 31⟩ false true ⟨2026, 6, 1⟩
-- Art. 14b: silence after 4 May 2026 opens the appeal.
#guard !appealAvailable [] ⟨2026, 3, 2⟩ false false ⟨2026, 5, 4⟩
#guard appealAvailable [] ⟨2026, 3, 2⟩ false false ⟨2026, 5, 5⟩
#guard appealAvailable [] ⟨2026, 3, 2⟩ true true ⟨2026, 4, 1⟩

/-! ## Designation and marketing (Arts. 4, 15, 21) -/

/-- Fixture, Arts. 4 and 14: registered seed fund manager. -/
def seedStatus : Status :=
  { route := .registered, managerRegistered := true, fundRegistered := false,
    fundInMemberState := true, prohibitedOn := none }
#guard seedStatus.mayUseDesignation ⟨2026, 12, 11⟩
#guard seedStatus.mayMarketIn ⟨2026, 12, 11⟩ ["FR", "DE"] "DE"
#guard !seedStatus.mayMarketIn ⟨2026, 12, 11⟩ ["FR", "DE"] "IT"
#guard notificationRequired ["FR", "DE"] "IT" false && !notificationRequired ["FR", "DE"] "DE" false
#guard notificationRequired ["FR", "DE"] "DE" true
-- Authorised AIFM whose fund is not registered under Art. 14a.
#guard !({ seedStatus with route := .authorised } : Status).mayUseDesignation ⟨2026, 12, 11⟩
/-- Fixture, Art. 3(b)(iii): fund established in a third country. -/
def thirdCountryFund : Status := { seedStatus with fundInMemberState := false }
#guard !thirdCountryFund.mayUseDesignation ⟨2026, 12, 11⟩
/-- Fixture: Prohibition decided on 1 October 2026: lost from that day. -/
def prohibited : Status := { seedStatus with prohibitedOn := some ⟨2026, 10, 1⟩ }
#guard prohibited.mayUseDesignation ⟨2026, 9, 30⟩
#guard !prohibited.mayUseDesignation ⟨2026, 10, 1⟩
-- Art. 21(1)(h) and (i): repeated failures only.
#guard !Breach.investorInformation.triggers 1 && Breach.investorInformation.triggers 2
#guard Breach.ineligibleInvestors.triggers 1

end EuLaw.Finance.EuVECA.Tests
