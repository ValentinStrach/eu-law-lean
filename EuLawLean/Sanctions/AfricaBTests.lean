import EuLawLean.Sanctions.AfricaB

/-!
# Six African asset-freeze regimes: tests

Realistic cases on fictional persons and dates; the list counts and end dates are those of the
consolidated texts of 11 December 2026.
-/

namespace EuLaw.Sanctions.AfricaBTests

open EuLaw.Time EuLaw.Sanctions.AfricaB

/-! ## Status on 11 December 2026 -/

def today : Date := ⟨2026, 12, 11⟩

#guard Act.all.all (fun a => appliesOn a today)
#guard freezesSomebody .southSudan && freezesSomebody .mali && freezesSomebody .tunisia
#guard !freezesSomebody .burundi && !freezesSomebody .niger && !freezesSomebody .guineaBissau
#guard listedCount .southSudan .un + listedCount .southSudan .autonomous = 9
#guard listedCount .tunisia .autonomous = 27 && tunisiaDeceased = 9
-- Tunisia lapses after 31 January 2027 unless renewed; Burundi after 31 October 2027.
#guard appliesOn .tunisia ⟨2027, 1, 31⟩ && !appliesOn .tunisia ⟨2027, 2, 1⟩
#guard appliesOn .burundi ⟨2027, 10, 31⟩ && !appliesOn .burundi ⟨2027, 11, 1⟩
#guard appliesOn .niger ⟨2027, 10, 24⟩ && !appliesOn .niger ⟨2027, 10, 25⟩
#guard appliesOn .guineaBissau ⟨2035, 1, 1⟩ && appliesOn .southSudan ⟨2035, 1, 1⟩
-- Mali: frozen on 14 December 2026, not on 15 December without a published renewal.
#guard frozenListed .mali .autonomous true ⟨2026, 12, 14⟩
#guard !frozenListed .mali .autonomous true ⟨2026, 12, 15⟩
#guard !frozenListed .mali .un true today
-- Review: South Sudan Annex II entry updated on 22 June 2026, next review by 22 June 2027.
#guard (reviewPeriodMonths .autonomous).map (fun m => (⟨2026, 6, 22⟩ : Date).addMonths m) =
    some (⟨2027, 6, 22⟩ : Date)
#guard reviewPeriodMonths .un = none

/-! ## Criteria -/

#guard mayList .mali .obstructingTransition true
#guard !mayList .burundi .obstructingTransition true
#guard mayList .niger .constitutionalOrder true
#guard !mayList .niger .constitutionalOrder false
#guard Criterion.annex .unDesignation = .un

/-! ## Humanitarian exemption and authorisation -/

#guard humanitarianExempt .niger .memberStateAgency true
#guard !humanitarianExempt .guineaBissau .memberStateAgency true
#guard humanitarianExempt .southSudan .designatedOther true
#guard !humanitarianExempt .tunisia .designatedOther true

def holidays : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]

-- Request received Monday 14 December 2026: five working days end Monday 21 December.
#guard Reg269.silenceEnd holidays ⟨2026, 12, 14⟩ = (⟨2026, 12, 21⟩ : Date).toDays
#guard humanitarianDeemedGranted .burundi holidays ⟨2026, 12, 14⟩ none
#guard !humanitarianDeemedGranted .burundi holidays ⟨2026, 12, 14⟩ (some ⟨2026, 12, 21⟩)
#guard humanitarianDeemedGranted .mali holidays ⟨2026, 12, 14⟩ (some ⟨2026, 12, 22⟩)
#guard !humanitarianDeemedGranted .guineaBissau holidays ⟨2026, 12, 14⟩ none
-- Authorised 11 December 2026: four weeks end Friday 8 January 2027.
#guard humanitarianInfoDeadline holidays today = (⟨2027, 1, 8⟩ : Date).toDays

/-! ## Derogations -/

def listedMali : Date := ⟨2022, 2, 4⟩

#guard permitted holidays {
    act := .mali, ground := .diplomatic, listedOn := listedMali,
    authorised := true }
#guard !permitted holidays {
    act := .tunisia, ground := .diplomatic, listedOn := listedMali,
    authorised := true }
-- Extraordinary expenses: notified 1 December, authorised 15 December (14 days) or 14th.
#guard permitted holidays {
    act := .tunisia, ground := .extraordinary, listedOn := listedMali,
    authorised := true, notifiedOn := some ⟨2026, 12, 1⟩, authorisedOn := some ⟨2026, 12, 15⟩ }
#guard !permitted holidays {
    act := .tunisia, ground := .extraordinary, listedOn := listedMali,
    authorised := true, notifiedOn := some ⟨2026, 12, 1⟩, authorisedOn := some ⟨2026, 12, 14⟩ }
-- Prior decisions: a Union judgment of 2025 can be relied on in Mali, not in Guinea-Bissau
-- for a person listed in 2012.
#guard permitted holidays {
    act := .mali, ground := .priorDecision, listedOn := listedMali,
    authorised := true, decision := some (.unionDecision, ⟨2025, 3, 1⟩) }
#guard !permitted holidays {
    act := .guineaBissau, ground := .priorDecision,
    listedOn := ⟨2012, 5, 3⟩, authorised := true, decision := some (.unionDecision, ⟨2025, 3, 1⟩) }
#guard permitted holidays {
    act := .guineaBissau, ground := .priorDecision,
    listedOn := ⟨2012, 5, 3⟩, authorised := true, decision := some (.arbitral, ⟨2011, 9, 1⟩) }
-- A non-enforceable foreign judgment never qualifies under the modern rule.
#guard !permitted holidays {
    act := .niger, ground := .priorDecision, listedOn := today,
    authorised := true, decision := some (.foreign, ⟨2020, 1, 1⟩) }
-- South Sudan Annex I: lien of 2014 (before UNSCR 2206), Committee notified.
#guard permitted holidays {
    act := .southSudan, annex := .un, ground := .priorDecision,
    listedOn := ⟨2015, 7, 1⟩, authorised := true, decision := some (.arbitral, ⟨2014, 6, 1⟩),
    committeeNotifiedOn := some ⟨2026, 11, 2⟩ }
#guard !permitted holidays {
    act := .southSudan, annex := .un, ground := .priorDecision,
    listedOn := ⟨2015, 7, 1⟩, authorised := true, decision := some (.arbitral, ⟨2015, 5, 1⟩),
    committeeNotifiedOn := some ⟨2026, 11, 2⟩ }
-- South Sudan Annex I basic needs: notified Monday 30 November 2026, five working days end
-- Monday 7 December; an authorisation on 7 December is in time, on 4 December too early.
#guard permitted holidays {
    act := .southSudan, annex := .un, ground := .basicNeeds,
    listedOn := ⟨2015, 7, 1⟩, authorised := true, committeeNotifiedOn := some ⟨2026, 11, 30⟩,
    authorisedOn := some ⟨2026, 12, 7⟩ }
#guard !permitted holidays {
    act := .southSudan, annex := .un, ground := .basicNeeds,
    listedOn := ⟨2015, 7, 1⟩, authorised := true, committeeNotifiedOn := some ⟨2026, 11, 30⟩,
    authorisedOn := some ⟨2026, 12, 4⟩ }
-- Annex II basic needs need no Committee step.
#guard permitted holidays {
    act := .southSudan, ground := .basicNeeds,
    listedOn := ⟨2018, 2, 3⟩, authorised := true }
-- South Sudan Annex I prior contract: 10 working days' notice (30 Nov 2026 to 14 Dec 2026).
#guard permitted holidays {
    act := .southSudan, annex := .un, ground := .priorContract,
    listedOn := ⟨2015, 7, 1⟩, authorised := true, contractOn := some ⟨2014, 1, 10⟩,
    committeeNotifiedOn := some ⟨2026, 11, 30⟩, authorisedOn := some ⟨2026, 12, 14⟩ }
#guard !permitted holidays {
    act := .southSudan, annex := .un, ground := .priorContract,
    listedOn := ⟨2015, 7, 1⟩, authorised := true, contractOn := some ⟨2014, 1, 10⟩,
    committeeNotifiedOn := some ⟨2026, 11, 30⟩, authorisedOn := some ⟨2026, 12, 11⟩ }
-- Tunisia Art. 7(b): two weeks' prior notice for a prior-contract payment.
#guard permitted holidays {
    act := .tunisia, ground := .priorContract, listedOn := ⟨2011, 2, 5⟩,
    authorised := true, contractOn := some ⟨2010, 6, 1⟩, notifiedOn := some ⟨2026, 11, 20⟩,
    authorisedOn := some ⟨2026, 12, 4⟩ }
#guard !permitted holidays {
    act := .tunisia, ground := .priorContract, listedOn := ⟨2011, 2, 5⟩,
    authorised := true, contractOn := some ⟨2010, 6, 1⟩ }
#guard permitted holidays {
    act := .burundi, ground := .priorContract, listedOn := ⟨2015, 10, 2⟩,
    authorised := true, contractOn := some ⟨2015, 9, 1⟩ }
-- Mali: inform within two weeks of an authorisation of 11 December 2026: 28 December
-- (25 December is a holiday, 26 and 27 are a weekend).
#guard infoDeadline .mali holidays today = some (⟨2026, 12, 28⟩ : Date).toDays
#guard infoDeadline .burundi holidays today = none

/-! ## Crediting -/

#guard additionAllowed .tunisia .autonomous .decisionPayment true
#guard !additionAllowed .southSudan .un .decisionPayment true
#guard additionAllowed .southSudan .autonomous .decisionPayment true
#guard additionAllowed .guineaBissau .autonomous .interest true

/-! ## South Sudan arms-related services -/

#guard armsProhibited { service := .militaryFinancing, southSudanLink := true }
#guard !armsProhibited {
    service := .militaryServices, southSudanLink := true,
    case := .protectiveClothing }
#guard armsProhibited { service := .mercenaries, southSudanLink := true, case := .unPersonnel }
#guard !armsProhibited {
    service := .militaryServices, southSudanLink := true,
    case := .nonLethal, notifiedBefore := true, authorised := true }
#guard armsProhibited {
    service := .militaryServices, southSudanLink := true,
    case := .nonLethal, notified := true, authorised := true }
-- Art. 4(1)(b): notification may follow.
#guard !armsProhibited {
    service := .militaryServices, southSudanLink := true,
    case := .evacuation, notified := true, authorised := true }
#guard !armsProhibited {
    service := .mercenaries, southSudanLink := true,
    case := .otherApproved, approvedBefore := true, authorised := true }

/-! ## Tunisia deceased persons -/

#guard staysFrozen { convictedBeforeDeath := true }
#guard !staysFrozen { convictedBeforeDeath := true, recoveryOrdersExecuted := true }
#guard staysFrozen { convictedBeforeDeath := false }
#guard mustDelist { convictedBeforeDeath := false, reasonablePeriodOver := true }
#guard staysFrozen {
    convictedBeforeDeath := false, reasonablePeriodOver := true,
    actionBroughtInPeriod := true }
#guard mustDelist {
    convictedBeforeDeath := false, reasonablePeriodOver := true,
    actionBroughtInPeriod := true, actionDismissed := true }

/-! ## Niger reporting, circumvention, claims, scope -/

-- Listed (hypothetically) on 11 December 2026: report by Friday 22 January 2027.
#guard nigerReportDeadline holidays today = (⟨2027, 1, 22⟩ : Date).toDays
#guard nigerFailureToReport holidays today none ⟨2027, 1, 25⟩
#guard !nigerFailureToReport holidays today (some ⟨2027, 1, 22⟩) ⟨2027, 2, 1⟩
#guard nigerForwardDeadline holidays ⟨2027, 1, 22⟩ = (⟨2027, 2, 5⟩ : Date).toDays
#guard circumventionUnder .mali { objectOrEffect := true, acceptsPossibility := true }
#guard !circumventionUnder .mali { objectOrEffect := false, intentional := true }
#guard !claimSatisfiable .niger true true
#guard claimSatisfiable .niger false true
#guard claimSatisfiable .tunisia true false
#guard mayShareWithThirdCountry .tunisia true && !mayShareWithThirdCountry .burundi true
#guard Reg269.applies { memberStateNational := true }

end EuLaw.Sanctions.AfricaBTests
