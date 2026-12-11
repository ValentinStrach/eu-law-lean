import EuLawLean.Sanctions.Americas

/-!
# Restrictive measures in the Americas: tests

Concrete cases for `EuLaw.Sanctions.Americas`. Persons and companies are fictional placeholders;
dates of listing are real dates of listing rounds (Venezuela 22.1.2018, Nicaragua 4.5.2020,
Haiti UN 21.10.2022 and Council 15.12.2025, Guatemala 12.6.2025). Holidays are left empty
(weekends only) unless stated.
-/

namespace EuLaw.Sanctions.Americas.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Sanctions EuLaw.Sanctions.Americas

/-! ## Criteria -/

-- Venezuela Art. 8(3)(a): human rights violations, Annex IV; association, Annex V.
#guard eligible .venezuela .autonomous .humanRightsRepression true
#guard venezuelaAnnex .humanRightsRepression = 4
#guard venezuelaAnnex .associated = 5
-- Financial misconduct is not a ground in Venezuela or Nicaragua.
#guard !eligible .venezuela .autonomous .financialMisconduct true
#guard !eligible .nicaragua .autonomous .financialMisconduct true
#guard eligible .guatemala .autonomous .financialMisconduct true
#guard eligible .haiti .autonomous .financialMisconduct true
-- Haiti, natural resources criterion (Regulation 2025/608), both lists.
#guard eligible .haiti .un (.threat .naturalResources) true
#guard eligible .haiti .autonomous (.threat .naturalResources) true
-- Guatemala Art. 2(3)(c): associates of a natural person only.
#guard eligible .guatemala .autonomous .associated true
#guard !eligible .guatemala .autonomous .associated true (associateIsNatural := false)
-- Facts not established: no listing.
#guard !eligible .nicaragua .autonomous .underminingDemocracy false

/-! ## Duration and review -/

/-- A Venezuela listing of 22 January 2018 (first listing round). -/
def venListing : Reg269.Listing := { listedOn := ⟨2018, 1, 22⟩ }

#guard activeOn .venezuela .autonomous venListing ⟨2026, 12, 11⟩
#guard activeOn .venezuela .autonomous venListing ⟨2027, 1, 10⟩
#guard !activeOn .venezuela .autonomous venListing ⟨2027, 1, 11⟩

/-- A Haiti UN listing of 21 October 2022 (UNSCR 2653): no Union end date. -/
def haitiUNListing : Reg269.Listing := { listedOn := ⟨2022, 10, 21⟩ }

#guard activeOn .haiti .un haitiUNListing ⟨2030, 1, 1⟩
-- Delisted by the Sanctions Committee on 1 March 2027 (Art. 16(3)).
#guard !activeOn .haiti .un { haitiUNListing with delistedOn := some ⟨2027, 3, 1⟩ } ⟨2027, 3, 1⟩

#guard applicationEnd .nicaragua .autonomous = some ⟨2027, 10, 15⟩
#guard applicationEnd .haiti .autonomous = some ⟨2027, 7, 29⟩
#guard applicationEnd .guatemala .autonomous = some ⟨2027, 1, 13⟩
-- Guatemala Art. 13(4): review on 9 January 2026 (Implementing Regulation 2026/87), next by
-- 9 January 2027.
#guard nextReviewDue .guatemala .autonomous ⟨2026, 1, 9⟩ = some ⟨2027, 1, 9⟩
#guard nextReviewDue .nicaragua .autonomous ⟨2026, 10, 9⟩ = none

/-! ## Asset freeze: ownership -/

/-- Fictional structure: listed official 1 holds 60 % of company 10, which holds 55 % of
    company 11; company 12 is 40 % held by the official. -/
def net : Ownership.Network where
  listed := fun x => x == 1
  holdings := [⟨1, 10, 6000⟩, ⟨10, 11, 5500⟩, ⟨1, 12, 4000⟩]

#guard assetsFrozen net 1
#guard assetsFrozen net 10
#guard assetsFrozen net 11
#guard !assetsFrozen net 12

/-! ## Derogations -/

/-- Venezuela Art. 9(1)(d): extraordinary expenses, grounds notified on Monday 2 March 2026. -/
def venExtra (a : Date) : Request :=
  { regime := .venezuela, ground := .extraordinary, listedOn := ⟨2018, 1, 22⟩,
    authorised := true, authorisedOn := some a, notifiedOn := some ⟨2026, 3, 2⟩ }

#guard permitted [] (venExtra ⟨2026, 3, 16⟩)
#guard !permitted [] (venExtra ⟨2026, 3, 13⟩)

/-- Haiti Art. 6(1), UN list: basic needs, Sanctions Committee notified on Monday
    2 March 2026; the 5 working days end on Monday 9 March. -/
def haitiBasic (a : Date) : Request :=
  { regime := .haiti, list := .un, ground := .basicNeeds, listedOn := ⟨2022, 10, 21⟩,
    authorised := true, authorisedOn := some a, committeeNotifiedOn := some ⟨2026, 3, 2⟩ }

#guard permitted [] (haitiBasic ⟨2026, 3, 10⟩)
#guard !permitted [] (haitiBasic ⟨2026, 3, 9⟩)
-- A negative decision of the Committee on 6 March blocks the authorisation.
#guard !permitted [] { haitiBasic ⟨2026, 3, 10⟩ with committeeNegativeOn := some ⟨2026, 3, 6⟩ }
-- The same request for a person on the Council list needs no Committee step.
#guard permitted []
  { haitiBasic ⟨2026, 3, 3⟩ with list := .autonomous, committeeNotifiedOn := none }

/-- Haiti Art. 8(1a), UN list: prior contract of 1 June 2022, notified on 2 March 2026; the
    10 working days end on Monday 16 March. -/
def haitiContract (a : Date) : Request :=
  { regime := .haiti, list := .un, ground := .priorContract, listedOn := ⟨2022, 10, 21⟩,
    authorised := true, authorisedOn := some a, committeeNotifiedOn := some ⟨2026, 3, 2⟩,
    contractOn := some ⟨2022, 6, 1⟩ }

#guard permitted [] (haitiContract ⟨2026, 3, 16⟩)
#guard !permitted [] (haitiContract ⟨2026, 3, 13⟩)
-- With a Belgian-style holiday on 9 March 2026 the period ends on 17 March.
#guard !permitted [⟨2026, 3, 9⟩] (haitiContract ⟨2026, 3, 16⟩)

/-- Haiti Art. 6b: diplomatic derogation, Council list only. -/
def haitiDiplomatic (k : ListKind) : Request :=
  { regime := .haiti, list := k, ground := .diplomatic, listedOn := ⟨2025, 12, 15⟩,
    authorised := true }

#guard permitted [] (haitiDiplomatic .autonomous)
#guard !permitted [] (haitiDiplomatic .un)

/-- Humanitarian exemption by an organisation holding the Humanitarian Partnership
    Certificate. -/
def hpc (r : Regime) : Request :=
  { regime := r, ground := .humanitarianExemption, listedOn := ⟨2020, 5, 4⟩,
    actor := some .certified }

#guard permitted [] (hpc .nicaragua)
#guard permitted [] (hpc .guatemala)
#guard !permitted [] (hpc .haiti)
-- Haiti Art. 5(f): an actor designated by the Council is covered.
#guard permitted [] { hpc .haiti with actor := some .designated }
-- Implementing partner of a UN agency, Haiti Art. 5(e).
#guard permitted [] { hpc .haiti with actor := some (.partner .un) }

/-- Nicaragua Art. 4: a Union judgment of 3 March 2021 after the listing of 4 May 2020. -/
def nicJudgment : Request :=
  { regime := .nicaragua, ground := .priorDecision, listedOn := ⟨2020, 5, 4⟩,
    authorised := true, decision := some ⟨.judicialUnion, ⟨2021, 3, 3⟩⟩ }

#guard permitted [] nicJudgment
-- An arbitral award of the same date does not qualify (Art. 4(1)(a)).
#guard !permitted [] { nicJudgment with decision := some ⟨.arbitral, ⟨2021, 3, 3⟩⟩ }
-- Haiti UN list: a lien registered before the listing qualifies once notified (Art. 7(1)).
#guard permitted []
  { regime := .haiti, list := .un, ground := .priorDecision, listedOn := ⟨2022, 10, 21⟩,
    authorised := true, lienOn := some ⟨2022, 9, 1⟩, committeeNotifiedOn := some ⟨2026, 1, 5⟩ }

-- Crediting of a frozen account (Guatemala Art. 7(1)): no authorisation needed.
#guard permitted [] { regime := .guatemala, ground := .crediting, listedOn := ⟨2025, 6, 12⟩ }

/-! ## Deemed humanitarian authorisation -/

-- Request received Monday 2 March 2026: the 5 working days end Monday 9 March.
#guard deemedAuthorised .guatemala [] ⟨2026, 3, 2⟩ (some ⟨2026, 3, 10⟩)
#guard !deemedAuthorised .guatemala [] ⟨2026, 3, 2⟩ (some ⟨2026, 3, 9⟩)
#guard deemedAuthorised .venezuela [] ⟨2026, 3, 2⟩ none
#guard !deemedAuthorised .haiti [] ⟨2026, 3, 2⟩ none

/-! ## Informing the other Member States -/

-- Nicaragua Art. 3(2): authorisation on 2 March 2026, inform by 16 March.
#guard informDeadline [] .nicaragua .basicNeeds ⟨2026, 3, 2⟩ = some (Date.toDays ⟨2026, 3, 16⟩)
-- Venezuela Art. 11(2): four weeks, by 30 March.
#guard informDeadline [] .venezuela .priorContract ⟨2026, 3, 2⟩ = some (Date.toDays ⟨2026, 3, 30⟩)
#guard informDeadline [] .venezuela .priorDecision ⟨2026, 3, 2⟩ = none
-- Guatemala Art. 4(4): humanitarian authorisations, four weeks.
#guard informPeriod .guatemala .humanitarianAuthorisation = some (.weeks 4)

/-! ## Reporting by listed persons -/

-- Haiti UN list, listed 21 October 2022: the fixed date (8 January 2023) is later than six
-- weeks (2 December 2022).
#guard listedReportDeadline [] .haiti .un ⟨2022, 10, 21⟩ = some (Date.toDays ⟨2023, 1, 8⟩)
-- Haiti Council list, listed 15 December 2025: six weeks, Monday 26 January 2026.
#guard listedReportDeadline [] .haiti .autonomous ⟨2025, 12, 15⟩ = some (Date.toDays ⟨2026, 1, 26⟩)
-- Guatemala, listed 12 June 2025: Thursday 24 July 2025.
#guard listedReportDeadline [] .guatemala .autonomous ⟨2025, 6, 12⟩ = some (Date.toDays ⟨2025, 7, 24⟩)
#guard listedReportDeadline [] .nicaragua .autonomous ⟨2020, 5, 4⟩ = none
-- No report by 1 August 2025: circumvention (Guatemala Art. 9(3)).
#guard failureToReport [] .guatemala .autonomous ⟨2025, 6, 12⟩ none ⟨2025, 8, 1⟩
#guard !failureToReport [] .guatemala .autonomous ⟨2025, 6, 12⟩ (some ⟨2025, 7, 24⟩) ⟨2025, 8, 1⟩

/-! ## No-claims clause, scope -/

#guard claimBarred { affected := true, byListed := true }
#guard !claimBarred { affected := true }
#guard !enforceable { affected := false } false
#guard enforceable { affected := false } true
#guard applies { memberStateNational := true }
#guard !applies {}

/-! ## Sectoral measures -/

-- Venezuela: export of Common Military List rifles is not prohibited by the Regulation itself,
-- but technical assistance for them is (Art. 2(1)(a)).
#guard tradePermitted [] { regime := .venezuela, item := .militaryList, activity := .supply }
#guard !tradePermitted []
  { regime := .venezuela, item := .militaryList, activity := .technicalAssistance }
-- Art. 5: a journalist's helmet, temporarily exported for personal use.
#guard tradePermitted []
  { regime := .venezuela, item := .repressionEquipment, activity := .supply,
    personalProtective := true }
-- Art. 4(1)(c): demining equipment, authorised in advance.
#guard tradePermitted []
  { regime := .venezuela, item := .repressionEquipment, activity := .supply,
    purpose := .demining, authorised := true }
-- Art. 2(2): contract of 1 October 2017 notified on Tuesday 21 November 2017 (fifth working day
-- after entry into force on 14 November).
def venContract (n : Date) : TradeAct :=
  { regime := .venezuela, item := .militaryList, activity := .technicalAssistance,
    contractOn := some ⟨2017, 10, 1⟩, compliesCommonPosition := true,
    contractNotifiedOn := some n }

#guard tradePermitted [] (venContract ⟨2017, 11, 21⟩)
#guard !tradePermitted [] (venContract ⟨2017, 11, 22⟩)
-- Art. 6: interception software, authorised, with reasonable grounds of internal repression.
#guard !tradePermitted []
  { regime := .venezuela, item := .surveillanceEquipment, activity := .supply,
    authorised := true, repressionRisk := true }
-- Art. 7(1)(c): monitoring services to the government without authorisation.
#guard !tradePermitted []
  { regime := .venezuela, item := .other, activity := .monitoringService, toGovernment := true }
-- Haiti Art. 2(3): arms for a UN-authorised mission, authorised.
#guard tradePermitted []
  { regime := .haiti, item := .militaryList, activity := .supply,
    purpose := .unOrGovernmentSecurity, authorised := true }
-- Haiti Art. 2(5): non-lethal equipment for humanitarian use.
#guard tradePermitted []
  { regime := .haiti, item := .militaryList, activity := .supply,
    purpose := .humanitarianProtective, nonLethal := true, authorised := true }
-- Haiti: brokering firearms without authorisation.
#guard !tradePermitted [] { regime := .haiti, item := .firearms, activity := .brokering }
-- Nicaragua: no arms embargo in the Regulation.
#guard tradePermitted [] { regime := .nicaragua, item := .militaryList, activity := .supply }

end EuLaw.Sanctions.Americas.Tests
