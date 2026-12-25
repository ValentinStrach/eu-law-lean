import EuLawLean.Food.RiskAssessmentTransparency

/-!
# Tests for the Transparency Regulation, Regulation (EU) 2019/1381

Worked cases for `EuLaw.Food.RiskAssessmentTransparency`. Holidays are an empty list unless
stated (EFSA sits in Parma; Easter Monday 1 April 2024 is used as an Italian public holiday).
-/

namespace EuLaw.Food.RiskAssessmentTransparencyTests

open EuLaw.Time EuLaw.Food.RiskAssessmentTransparency

/-! ## Arts. 10 and 11: dates -/

/- Art. 11: published 6 September 2019, in force 26 September 2019. -/
#guard entryIntoForce == ⟨2019, 9, 26⟩

/- Art. 11: the Board and Panel rules (Art. 1, points 4 and 5) apply from 1 July 2022, the
    disclosure rules (point 9) from 27 March 2021. -/
#guard appliesFrom (.art1Point 4) == governanceDate
#guard appliesFrom (.art1Point 5) == ⟨2022, 7, 1⟩
#guard appliesFrom (.art1Point 9) == ⟨2021, 3, 27⟩
#guard appliesFrom (.article 7) == applicationDate

/- Art. 10(1): a novel food application filed on 1 March 2021 stays under the old rules; one
    filed on 1 April 2021 must comply with Art. 32b. -/
#guard !appliesToSubmission ⟨2021, 3, 1⟩ && appliesToSubmission ⟨2021, 4, 1⟩

/- Art. 10(3): new panel members starting on 1 July 2024: an old member is still in office on
    30 June 2024, not on 1 July 2024. -/
#guard oldPanelMemberInOffice ⟨2024, 7, 1⟩ ⟨2024, 6, 30⟩
#guard !oldPanelMemberInOffice ⟨2024, 7, 1⟩ ⟨2024, 7, 1⟩

/- Art. 61(2): evaluations by 28 March 2026 and 28 March 2031. -/
#guard evaluationDeadline 0 == ⟨2026, 3, 28⟩ && evaluationDeadline 1 == ⟨2031, 3, 28⟩

/-! ## Arts. 25 and 28: Board and Panels -/

/- Art. 25(1), (1a): 35 voting members with 27 Member States; Art. 25(5): 18 votes needed. -/
#guard boardMembers memberStates27 == 35 && boardAdopts 18 35 && !boardAdopts 17 35

/- Art. 25(2): the consumer representative may be renewed once, not twice. -/
#guard mayRenew (.civilSociety .consumers) 1 && !mayRenew (.civilSociety .consumers) 2

/- Art. 25(1a): a list of 8 names for 4 civil society posts is valid; 4 names are not. -/
#guard listValid 8 4 && !listValid 4 4

/- Art. 25(1a): list received on 15 November 2021, Parliament's views by 15 February 2022. -/
#guard parliamentViewsDeadline [] ⟨2021, 11, 15⟩ == Date.toDays ⟨2022, 2, 15⟩

/- Art. 28(5a)(a), (5f): a panel of 21 needs a draft list of 42; a panel of 22 is too big. -/
#guard draftListValid 42 21 && !draftListValid 40 21 && !panelSizeValid 22

/-! ## Arts. 32a to 32d -/

/- Art. 32a(1): staff 7 advised the applicant and cannot join the working group. -/
#guard !staffingCompliant [7, 9] [3, 7] && staffingCompliant [7, 9] [3, 4]

/- Art. 32b(3): a laboratory in Switzerland notifies only if an agreement so provides. -/
#guard !mustNotifyStudy .thirdCountryLaboratory false && mustNotifyStudy .unionLaboratory false

/- Art. 32b(4), (5): an application with a 90-day toxicity study notified and included, and a
    genotoxicity study never notified, is invalid; with a valid justification it is valid. -/
#guard !admissible [{ notified := true, included := true }, { notified := false, included := true }]
#guard admissible [{ notified := true, included := true },
  { notified := false, included := true, justifiedNonNotification := true }]

/- Art. 32b(4): studies notified on 31 August 2023: the validity check of the resubmission
    starts on 29 February 2024 (six months, last day of the shorter month). -/
#guard resubmissionAssessmentStart ⟨2023, 8, 31⟩ == ⟨2024, 2, 29⟩

/- Art. 32b(6): output due 1 June 2024; omission detected 1 March 2024; all data submitted on
    15 March 2024: suspension until 15 September 2024 (198 days), new deadline 16 December
    2024. -/
#guard suspensionEnd ⟨2024, 3, 15⟩ == ⟨2024, 9, 15⟩
#guard suspendedDeadline ⟨2024, 6, 1⟩ ⟨2024, 3, 1⟩ ⟨2024, 3, 15⟩ == ⟨2024, 12, 16⟩

/- Art. 32c(2): a justified seven-week extension of a 1 June 2024 deadline gives 20 July 2024;
    eight weeks are not allowed. -/
#guard extensionAllowed true true 7 && !extensionAllowed true true 8
#guard extendedOutputDeadline ⟨2024, 6, 1⟩ 7 == ⟨2024, 7, 20⟩

/- Art. 32d: conflicting results on glyphosate carcinogenicity let the Commission, not a
    Member State, ask for a verification study. -/
#guard verificationStudyRequestable .commission false true
#guard !verificationStudyRequestable .memberState true true

/-! ## Art. 38: publication timing -/

/- Art. 38(1): the pre-submission advice summary waits for validity; minutes do not. -/
#guard timing .adviceSummary false == .onceValid && timing .agendasMinutes true == .withoutDelay

/-! ## Art. 39 and the sectoral acts: confidentiality -/

/- Art. 39(2)(c): a feed additive applicant's market share data, justified and harmful: granted. -/
#guard grantable .feedAdditives ⟨.art39 .commercialInfo, true, true, false⟩

/- Art. 3 (Art. 18(3)(a) of 1831/2003): the efficacy study plan may be confidential for a feed
    additive, but not for a novel food. -/
#guard grantable .feedAdditives ⟨.extra .efficacyStudyPlan, true, true, false⟩
#guard !grantable .novelFoods ⟨.extra .efficacyStudyPlan, true, true, false⟩

/- Art. 2 (Art. 30(2)(a) of 1829/2003): DNA sequences of a GM maize event: the flanking
    sequences used for event-specific detection are public; other sequences may be granted. -/
#guard !grantable .gmFoodFeed ⟨.extra .dnaSequence, true, true, true⟩
#guard grantable .gmFoodFeed ⟨.extra .dnaSequence, true, true, false⟩

/- Art. 7 (Art. 63(2)(b) of 1107/2009): a toxicologically relevant impurity is public. -/
#guard !grantable .plantProtection ⟨.extra .ppImpuritySpec, true, true, true⟩
#guard grantable .plantProtection ⟨.extra .ppComposition, true, true, false⟩

/- Art. 39(2): the results of a toxicity study are never confidential. -/
#guard !grantable .novelFoods ⟨.other, true, true, false⟩

/- Art. 39(4): granted information is still disclosed in an emergency and when part of the
    conclusions on foreseeable effects. -/
#guard staysConfidential true false false && !staysConfidential true true false
#guard !staysConfidential true false true

/- Arts. 6 and 8: without an Authority opinion the Commission assesses (1331/2008, 2015/2283);
    a first pesticide approval goes to the rapporteur Member State; GMO field trials to the
    national competent authority. -/
#guard assessor .commonAuthorisation false false == .commission
#guard assessor .novelFoods true false == .authority
#guard assessor .plantProtection false false == .memberState
#guard assessor .plantProtection false true == .authority
#guard assessor .deliberateRelease true false == .competentAuthority

/-! ## Arts. 39a to 39e: procedure -/

/- Art. 39a, Art. 39f(2)(d): a request without the non-confidential version is incomplete. -/
#guard !Request.complete ⟨true, false, true, true, false, false⟩
#guard Request.complete ⟨true, true, true, true, true, true⟩

/- Art. 39b(1)(d): request received on Monday 8 January 2024: decision by Monday 18 March
    2024; supplementary data: no fixed limit. -/
#guard decisionDeadline [] ⟨2024, 1, 8⟩ false == some (Date.toDays ⟨2024, 3, 18⟩)
#guard decisionDeadline [] ⟨2024, 1, 8⟩ true == none

/- Art. 39b(1)(c): notice of intended disclosure on 18 March 2024: views by 2 April 2024, as
    1 April 2024 is Easter Monday. -/
#guard viewsDeadline [⟨2024, 4, 1⟩] ⟨2024, 3, 18⟩ == Date.toDays ⟨2024, 4, 2⟩

/- Art. 39b(1)(e), (2): decision notified Friday 5 April 2024: confirmatory application by 19
    April, publication from 20 April. -/
#guard confirmatoryDeadline [] ⟨2024, 4, 5⟩ == Date.toDays ⟨2024, 4, 19⟩
#guard publicationDay [] { decisionNotified := ⟨2024, 4, 5⟩ }
  == some (Date.toDays ⟨2024, 4, 20⟩)

/- Art. 39b(2): decision notified Saturday 6 April 2024: the window ends Monday 22 April and
    publication cannot come before Tuesday 23 April. -/
#guard earliestPublication [] ⟨2024, 4, 6⟩ == Date.toDays ⟨2024, 4, 23⟩

/- Art. 39b(2): confirmatory application on 18 April 2024 (timely): decision due by 9 May;
    pending, nothing is published; decided and notified on 8 May, publication from 23 May. -/
#guard confirmatoryDecisionDeadline [] ⟨2024, 4, 18⟩ == Date.toDays ⟨2024, 5, 9⟩
#guard publicationDay [] ⟨⟨2024, 4, 5⟩, some ⟨2024, 4, 18⟩, none⟩ == none
#guard publicationDay [] ⟨⟨2024, 4, 5⟩, some ⟨2024, 4, 18⟩, some ⟨2024, 5, 8⟩⟩
  == some (Date.toDays ⟨2024, 5, 23⟩)

/- Art. 39b(2): a confirmatory application on 22 April 2024 is late and does not suspend. -/
#guard publicationDay [] ⟨⟨2024, 4, 5⟩, some ⟨2024, 4, 22⟩, none⟩
  == some (Date.toDays ⟨2024, 4, 20⟩)

/- Art. 39d(3): withdrawn before the decision: nothing requested is published; after a final
    refusal, it may be. -/
#guard !mayPublishRequested none true && mayPublishRequested (some false) true
#guard !mayPublishRequested (some true) false

/- Art. 39e: the applicant's name is public; the technician who dosed the rats is not. -/
#guard personalDatumPublic .applicantNameAddress false
#guard !personalDatumPublic .testingPersonnel false

/-! ## Sectoral time limits -/

/- Art. 2 (Art. 6(7) of 1829/2003): GM opinion published 2 May 2024: comments by 3 June 2024
    (1 June is a Saturday). -/
#guard gmCommentDeadline [] ⟨2024, 5, 2⟩ == Date.toDays ⟨2024, 6, 3⟩

end EuLaw.Food.RiskAssessmentTransparencyTests
