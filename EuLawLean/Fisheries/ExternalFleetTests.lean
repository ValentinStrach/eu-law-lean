import EuLawLean.Fisheries.ExternalFleet

/-!
# Tests for Regulation (EU) 2017/2403 (external fishing fleets)

Realistic cases for `EuLaw.Fisheries.ExternalFleet`. Vessels, countries and dates are
illustrative. Holidays are left empty unless stated, so only weekends move deadlines.
-/

namespace EuLaw.Fisheries.ExternalFleet.Tests

open EuLaw.Time EuLaw.Fisheries.ExternalFleet

-- Art. 48
#guard inForce == ⟨2018, 1, 17⟩

-- Scope routing (Arts. 8, 14, 16, 19, 23)
def tunaSeinerSfpa : Operations := { waters := .thirdCountry, agreement := .sfpa, rfmoRegime := true, lengthCm := 8000 }
def trawlerDirect : Operations := { waters := .thirdCountry, agreement := .none, rfmoRegime := false, lengthCm := 4500 }
def highSeasLongliner : Operations := { waters := .highSeas, agreement := .none, rfmoRegime := false, lengthCm := 3000 }
def smallHighSeas : Operations := { highSeasLongliner with lengthCm := 2400 }
def rfmoHighSeas : Operations := { highSeasLongliner with rfmoRegime := true }
#guard chapters tunaSeinerSfpa == [.rfmo, .sfpa]
#guard chapters trawlerDirect == [.direct]
#guard chapters { trawlerDirect with agreement := .exchange } == [.exchange]
#guard chapters highSeasLongliner == [.highSeas]
-- exactly 24 m does not "exceed" 24 m
#guard chapters smallHighSeas == []
#guard chapters rfmoHighSeas == [.rfmo]

-- Arts. 9 and 31
#guard rfmoMembershipOk true false == false
#guard rfmoMembershipOk true true
#guard rfmoMembershipOk false false

-- Third-country status (IUU Regulation identification on Monday 2 March 2026; 6 weeks end on
-- Monday 13 April 2026)
def identifiedCountry : CountryStatus := { stage := .identified, identifiedOn := ⟨2026, 3, 2⟩, councilRejected := false, nonSustainable := false }
def rejectedCountry : CountryStatus := { identifiedCountry with councilRejected := true }
def listedCountry : CountryStatus := { identifiedCountry with stage := .listed }
def cleanCountry : CountryStatus := { identifiedCountry with stage := .none }
def unsustainableCountry : CountryStatus := { cleanCountry with nonSustainable := true }
#guard identifiedBlocking [] identifiedCountry ⟨2026, 4, 13⟩ == false
#guard identifiedBlocking [] identifiedCountry ⟨2026, 4, 14⟩
#guard identifiedBlocking [] rejectedCountry ⟨2026, 6, 1⟩ == false
#guard blacklisted [] listedCountry ⟨2026, 1, 1⟩
#guard blacklisted [] unsustainableCountry ⟨2026, 1, 1⟩
#guard blacklisted [] cleanCountry ⟨2026, 6, 1⟩ == false

-- Reflagging (Art. 6): left the Union register 1 June 2021, returned 1 March 2024
def reflagged : Reflag := { leftUnion := ⟨2021, 6, 1⟩, returned := ⟨2024, 3, 1⟩, engagedIUU := false, visits := [⟨⟨2022, 5, 10⟩, cleanCountry⟩], flagStatus := [⟨⟨2022, 1, 1⟩, cleanCountry⟩], promptExit := false, documentsProvided := true }
def reflaggedIUU : Reflag := { reflagged with engagedIUU := true }
def reflaggedLateVisit : Reflag := { reflagged with visits := [⟨⟨2026, 4, 20⟩, identifiedCountry⟩] }
def reflaggedEarlyVisit : Reflag := { reflagged with visits := [⟨⟨2026, 4, 10⟩, identifiedCountry⟩] }
def reflaggedListedFlag : Reflag := { reflagged with flagStatus := [⟨⟨2023, 6, 1⟩, listedCountry⟩] }
def reflaggedListedFlagExit : Reflag := { reflaggedListedFlag with promptExit := true }
def reflaggedNoDocs : Reflag := { reflagged with documentsProvided := false }
-- application inside and outside the 5-year look-back (1 June 2026 is the last day)
#guard reflagged.applies ⟨2026, 3, 1⟩
#guard reflagged.applies ⟨2026, 6, 1⟩
#guard reflagged.applies ⟨2026, 6, 2⟩ == false
#guard reflagged.mayAuthorise [] ⟨2026, 3, 1⟩
#guard reflaggedIUU.mayAuthorise [] ⟨2026, 3, 1⟩ == false
#guard reflaggedIUU.mayAuthorise [] ⟨2026, 7, 1⟩
#guard reflaggedLateVisit.mayAuthorise [] ⟨2026, 5, 1⟩ == false
#guard reflaggedEarlyVisit.mayAuthorise [] ⟨2026, 5, 1⟩
#guard reflaggedListedFlag.mayAuthorise [] ⟨2026, 3, 1⟩ == false
#guard reflaggedListedFlagExit.mayAuthorise [] ⟨2026, 3, 1⟩
#guard reflaggedNoDocs.mayAuthorise [] ⟨2026, 3, 1⟩ == false

-- Eligibility (Art. 5)
def okElig : Eligibility := { completeInfo := true, validLicence := true, imoApplied := true, onIUUList := false, opportunities := some true, art6Ok := true }
def noQuota : Eligibility := { okElig with opportunities := some false }
def notApplicable : Eligibility := { okElig with opportunities := none }
def blacklistedVessel : Eligibility := { okElig with onIUUList := true }
def reflagBarred : Eligibility := { okElig with art6Ok := reflaggedIUU.mayAuthorise [] ⟨2026, 3, 1⟩ }
#guard okElig.eligible
#guard noQuota.eligible == false
#guard notApplicable.eligible
#guard blacklistedVessel.eligible == false
#guard reflagBarred.eligible == false

-- Art. 7(6): Commission decision Monday 2 March 2026; 15 days end Tuesday 17 March
#guard commissionMayAct [] ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ false == false
#guard commissionMayAct [] ⟨2026, 3, 2⟩ ⟨2026, 3, 18⟩ false
#guard commissionMayAct [] ⟨2026, 3, 2⟩ ⟨2026, 3, 18⟩ true == false

-- SFPA (Arts. 10 and 11): SFPA deadline 15 April 2026
def sfpaApp : SfpaApplication := { elig := okElig, sfpaConditions := true, feesPaid := true, thirdCountryAuth := false }
def unpaid : SfpaApplication := { sfpaApp with feesPaid := false }
#guard lastSendDay ⟨2026, 4, 15⟩ == ⟨2026, 4, 5⟩
#guard sentInTime ⟨2026, 4, 5⟩ ⟨2026, 4, 15⟩
#guard sentInTime ⟨2026, 4, 6⟩ ⟨2026, 4, 15⟩ == false
#guard sfpaStep sfpaApp ⟨2026, 4, 1⟩ ⟨2026, 4, 15⟩ == .forwardBeforeDeadline
#guard sfpaStep sfpaApp ⟨2026, 4, 10⟩ ⟨2026, 4, 15⟩ == .forwardWithoutGuarantee
#guard sfpaStep unpaid ⟨2026, 4, 1⟩ ⟨2026, 4, 15⟩ == .refuse
#guard sfpaApp.mayIssue == false
#guard ({ sfpaApp with thirdCountryAuth := true }).mayIssue
-- Art. 14(2)
#guard exchangeAuthorised sfpaApp true true
#guard exchangeAuthorised sfpaApp true false == false

-- Art. 12: information received Friday 6 March 2026, 10 days end Monday 16 March
#guard Date.ofDays (reallocationDeadline [] ⟨2026, 3, 6⟩) == ⟨2026, 3, 16⟩
#guard mayExtendCall 300 500
#guard mayExtendCall 500 500 == false

-- Direct authorisations (Art. 17)
def directApp : DirectApplication := { elig := okElig, agreementInForce := false, legislation := true, evaluation := some .thirdCountry, evaluationReviewed := true, bankAccount := true, rfmoSpecies := false, coastalRfmoParty := false, thirdCountryAuth := false, writtenConfirmation := true }
def unreviewed : DirectApplication := { directApp with evaluationReviewed := false }
def underSfpa : DirectApplication := { directApp with agreementInForce := true }
def rfmoNonParty : DirectApplication := { directApp with rfmoSpecies := true }
#guard directApp.conditions
#guard unreviewed.conditions == false
#guard ({ unreviewed with evaluation := some .regionalBody }).conditions
#guard underSfpa.conditions == false
#guard rfmoNonParty.conditions == false
#guard ({ directApp with writtenConfirmation := false }).conditions == false
-- Art. 17(2): conditions met on a written confirmation, but no fishing before the third-country
-- authorisation; planned start 1 May 2026
#guard mayCommence none ⟨2026, 5, 1⟩ == false
#guard flagSuspended (some ⟨2026, 5, 2⟩) ⟨2026, 5, 1⟩
#guard mayCommence (some ⟨2026, 4, 20⟩) ⟨2026, 5, 1⟩

-- Art. 18: information received Monday 2 March 2026; 10 working days end Monday 16 March
def quiet : Review := { received := ⟨2026, 3, 2⟩, request := none, complete := none, objection := none, noObjection := none }
def asked : Review := { quiet with request := some ⟨2026, 3, 10⟩, complete := some ⟨2026, 3, 20⟩ }
def objected : Review := { asked with objection := some ⟨2026, 4, 15⟩ }
def lateObjection : Review := { asked with objection := some ⟨2026, 4, 21⟩ }
def cleared : Review := { asked with noObjection := some ⟨2026, 4, 1⟩ }
def pending : Review := { asked with complete := none }
def lateRequest : Review := { quiet with request := some ⟨2026, 3, 17⟩ }
#guard Date.ofDays (directRequestEnd [] ⟨2026, 3, 2⟩) == ⟨2026, 3, 16⟩
#guard (directIssueFrom [] quiet).map Date.ofDays == some ⟨2026, 3, 17⟩
-- 30 days from Friday 20 March end on Sunday 19 April, moved to Monday 20 April
#guard (directIssueFrom [] asked).map Date.ofDays == some ⟨2026, 4, 21⟩
#guard directIssueFrom [] objected == none
#guard (directIssueFrom [] lateObjection).map Date.ofDays == some ⟨2026, 4, 21⟩
#guard (directIssueFrom [] cleared).map Date.ofDays == some ⟨2026, 4, 1⟩
#guard directIssueFrom [] pending == none
#guard (directIssueFrom [] lateRequest).map Date.ofDays == some ⟨2026, 3, 17⟩
-- A Commission holiday on 13 March 2026 pushes the 10 working days to Tuesday 17 March
#guard Date.ofDays (directRequestEnd [⟨2026, 3, 13⟩] ⟨2026, 3, 2⟩) == ⟨2026, 3, 17⟩
-- Art. 18(5)
#guard simplifiedRenewal true ⟨2025, 3, 1⟩ ⟨2027, 3, 1⟩
#guard simplifiedRenewal true ⟨2025, 3, 1⟩ ⟨2027, 3, 2⟩ == false
#guard simplifiedRenewal false ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩ == false

-- RFMOs (Arts. 20 to 22)
def iccatSeiner : RfmoOperation := { unionParty := true, unionWatersOnly := false, flagAuth := true, onRegister := true, thirdCountryWaters := true, thirdCountryAuth := true }
#guard iccatSeiner.mayFish
#guard ({ iccatSeiner with onRegister := false }).mayFish == false
#guard ({ iccatSeiner with thirdCountryAuth := false }).mayFish == false
#guard ({ iccatSeiner with unionParty := false }).mayFish == false
#guard ({ iccatSeiner with unionParty := false, unionWatersOnly := true, thirdCountryWaters := false }).mayFish
#guard rfmoFlagConditions okElig true true false == false
#guard rfmoFlagConditions okElig true false false
-- details received Monday 2 March 2026: request by 12 March, transmission by 17 March
#guard Date.ofDays (rfmoRequestEnd [] ⟨2026, 3, 2⟩) == ⟨2026, 3, 12⟩
#guard Date.ofDays (rfmoForwardEnd [] ⟨2026, 3, 2⟩) == ⟨2026, 3, 17⟩

-- High seas (Arts. 24 and 25)
#guard highSeasConditions okElig (some (.evaluation true))
#guard highSeasConditions okElig (some (.research false)) == false
#guard highSeasConditions okElig none == false
#guard highSeasConditions blacklistedVessel (some (.evaluation true)) == false
-- 10 calendar days from Monday 2 March end Thursday 12 March; 5 days from 20 March end 25 March
#guard (highSeasIssueFrom [] quiet).map Date.ofDays == some ⟨2026, 3, 13⟩
#guard (highSeasIssueFrom [] asked).map Date.ofDays == some ⟨2026, 3, 26⟩
#guard highSeasIssueFrom [] { asked with objection := some ⟨2026, 3, 25⟩ } == none

-- Chartering (Arts. 26 and 27)
def charter : Charter := { sfpaWaters := false, simultaneous := 1, subCharter := false, rfmoWaters := true, chartererParty := true, informedBeforeStart := true, officialConfirmation := true, detailsInAuthorisation := true }
#guard charter.permitted
#guard charter.authorisable
#guard ({ charter with sfpaWaters := true }).permitted == false
#guard ({ charter with simultaneous := 2 }).permitted == false
#guard ({ charter with subCharter := true }).permitted == false
#guard ({ charter with chartererParty := false }).permitted == false
#guard ({ charter with informedBeforeStart := false }).permitted == false
#guard ({ charter with officialConfirmation := false }).authorisable == false
#guard countedAgainst true == .charteringState
#guard countedAgainst false == .flagMemberState

-- Third-country vessels (Arts. 32, 33, 36)
def norwegianTrawler : ThirdCountryApplication := { elig := okElig, exchangeAgreement := true, surplus := false, agreementOk := true, infoOk := true, flagState := cleanCountry }
def coastalLongliner : ThirdCountryApplication := { norwegianTrawler with exchangeAgreement := false }
#guard norwegianTrawler.mayIssue
#guard coastalLongliner.mayIssue == false
#guard ({ coastalLongliner with surplus := true }).mayIssue
#guard ({ norwegianTrawler with flagState := listedCountry }).mayIssue == false
#guard ({ norwegianTrawler with flagState := unsustainableCountry }).mayIssue == false
-- an identified (not listed) flag State does not bar Art. 33(1)(e)
#guard ({ norwegianTrawler with flagState := identifiedCountry }).mayIssue
#guard closureState (some ⟨2026, 10, 1⟩) false ⟨2026, 9, 30⟩ == .active
#guard closureState (some ⟨2026, 10, 1⟩) false ⟨2026, 10, 1⟩ == .suspended
#guard closureState (some ⟨2026, 10, 1⟩) true ⟨2026, 10, 2⟩ == .withdrawn

-- Database (Arts. 39 and 40)
def owner : Owner := ⟨"Pesca Atlantica SA", "Vigo", "ES"⟩
def entry : PublicEntry := { vesselName := "Nuevo Alborada", flag := "ES", cfr := "ESP000012345", imo := some "9123456", authType := .direct, species := ["HKE"], start := ⟨2026, 3, 1⟩, stop := ⟨2026, 12, 31⟩, area := "FAO 34" }
def record : Record := { entry := entry, owner := owner, beneficialOwners := [owner, owner, owner] }
def tooManyOwners : Record := { record with beneficialOwners := [owner, owner, owner, owner, owner, owner] }
#guard record.wellFormed
#guard tooManyOwners.wellFormed == false
#guard record.publicView == entry
#guard purposeAllowed .control
#guard purposeAllowed .other == false
#guard submitsViaDatabase true 18
#guard submitsViaDatabase true 34 == false
#guard submitsViaDatabase false 34
#guard applicabilityOk ⟨2025, 6, 15⟩ ⟨2026, 6, 15⟩
#guard applicabilityOk ⟨2025, 6, 15⟩ ⟨2026, 12, 16⟩ == false

end EuLaw.Fisheries.ExternalFleet.Tests
