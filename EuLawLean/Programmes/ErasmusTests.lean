import EuLawLean.Programmes.Erasmus

/-!
# Erasmus+ 2021-2027: tests

Realistic cases for Regulation (EU) 2021/817. The organisations are illustrative; country
statuses are those of 10 December 2026 (Switzerland and the United Kingdom from 2027, an
assumption documented in `Erasmus.lean`).
-/

namespace EuLaw.Programmes.Erasmus.Tests

open EuLaw.Time EuLaw.Programmes.Erasmus

/-! ## Programme period and transition (Arts. 1, 36, 37) -/

#guard inProgrammePeriod ⟨2021, 1, 1⟩
#guard inProgrammePeriod ⟨2026, 12, 10⟩
#guard inProgrammePeriod ⟨2027, 12, 31⟩
#guard !inProgrammePeriod ⟨2028, 1, 1⟩
#guard !inProgrammePeriod ⟨2020, 12, 31⟩

/-- A strategic partnership signed in June 2020 stays under Regulation 1288/2013 until its
    closure, even if modified in 2022 (Art. 36(1)). -/
example : regimeOf ⟨2020, 6, 15⟩ = .reg1288_2013 := by decide
example : regimeOf ⟨2021, 3, 1⟩ = .reg2021_817 := by decide

/- Art. 36(3): a mobility cost of March 2021, before an application filed in June 2021, is
    eligible only if the financing decision so specifies. -/
#guard costEligibleInTime ⟨2021, 3, 1⟩ ⟨2021, 6, 1⟩ true
#guard !costEligibleInTime ⟨2021, 3, 1⟩ ⟨2021, 6, 1⟩ false
/- The derogation is limited to 2021. -/
#guard !costEligibleInTime ⟨2022, 3, 1⟩ ⟨2022, 6, 1⟩ true
/- Costs after the application are eligible in time anyway. -/
#guard costEligibleInTime ⟨2023, 9, 1⟩ ⟨2023, 2, 23⟩ false

/- Art. 36(3): a European network with a calendar financial year may sign its 2021 operating
    grant agreement up to 1 July 2021. -/
#guard operatingGrant2021SignedInTime ⟨2021, 1, 1⟩ ⟨2021, 7, 1⟩
#guard !operatingGrant2021SignedInTime ⟨2021, 1, 1⟩ ⟨2021, 7, 2⟩

/- Art. 36(4): 2028 appropriations only for Art. 17(7) assistance. -/
#guard appropriationAllowed 2028 true && !appropriationAllowed 2028 false
#guard appropriationAllowed 2027 false

/-! ## Budget (Art. 17) -/

#guard envelope = 24_574_000_000
#guard Heading.amount .youth = 2_531_122_000
#guard Heading.amount .sport = 466_906_000
#guard additionalShare .youth = 175_100_000
#guard additionalShare .sport = 32_300_000
#guard additionalETShare .higherEducation = 488_206_000
#guard additionalETShare .flexibility = 57_851_000

/-- A work programme moving the whole margin of flexibility to higher education complies. -/
def allMarginToHigherEducation : ETAllocation :=
  ⟨fun l => match l with
    | .higherEducation => ETLine.higherEducation.amount + ETLine.flexibility.amount
    | .flexibility => 0
    | l => l.amount⟩

#guard decide allMarginToHigherEducation.RespectsFloors
#guard allMarginToHigherEducation.total = Heading.educationTraining.amount

/-- Moving one euro from school education to adult education breaks the school minimum of
    Art. 17(3)(a)(iii), even though the total is unchanged. -/
def schoolToAdult : ETAllocation :=
  ⟨fun l => match l with
    | .school => ETLine.school.amount - 1
    | .adult => ETLine.adult.amount + 1
    | l => l.amount⟩

#guard !decide schoolToAdult.RespectsFloors
#guard schoolToAdult.total = Heading.educationTraining.amount

/- Jean Monnet and key action 1 in youth are financed by different headings. -/
#guard Action.heading .jeanMonnetOther = .educationTraining
#guard Action.heading (.ka1 .youth) = .youth

/-! ## Cumulative financing and Seal of Excellence (Art. 32) -/

/- A EUR 400 000 cooperation partnership, EUR 250 000 from Erasmus+ and EUR 150 000 from
    Horizon Europe for different costs: compliant. -/
#guard cumulativeFinancingOk 400_000 [250_000, 150_000] false
/- EUR 200 000 more than the eligible costs: not compliant. -/
#guard !cumulativeFinancingOk 400_000 [250_000, 200_000] false
/- Double funding of the same costs: not compliant whatever the amounts. -/
#guard !cumulativeFinancingOk 400_000 [100_000, 100_000] true

#guard sealOfExcellence ⟨true, true, true⟩
/- Below the quality threshold: no Seal. -/
#guard !sealOfExcellence ⟨true, false, true⟩

/-! ## Countries and participants (Arts. 19 to 21) -/

#guard statusOn ⟨2026, 12, 10⟩ "FR" = .memberState
#guard statusOn ⟨2026, 12, 10⟩ "NO" = .associated
#guard statusOn ⟨2026, 12, 10⟩ "TR" = .associated
#guard statusOn ⟨2026, 12, 10⟩ "CH" = .nonAssociated
#guard statusOn ⟨2027, 3, 1⟩ "CH" = .associated
#guard statusOn ⟨2026, 12, 10⟩ "GB" = .nonAssociated
#guard statusOn ⟨2027, 3, 1⟩ "GB" = .associated
#guard statusOn ⟨2026, 12, 10⟩ "UA" = .nonAssociated
#guard hasNationalAgency ⟨2026, 12, 10⟩ "RS" && !hasNationalAgency ⟨2026, 12, 10⟩ "UA"
#guard memberStates.length = 27

/-- Norway: EEA EFTA, under the EEA Agreement, whole programme. -/
def norway : AssociationCase :=
  ⟨.eeaEfta, true, ⟨true, true, true, true⟩, true, true⟩

/-- A hypothetical "other" third country whose agreement gives it a vote in the programme
    committee: excluded by Art. 19(1)(d)(iii). -/
def votingThirdCountry : AssociationCase :=
  ⟨.other, true, ⟨true, true, false, true⟩, true, true⟩

/-- A hypothetical neighbourhood country asking to join key action 1 only: excluded by
    Art. 19(2). -/
def mobilityOnly : AssociationCase :=
  ⟨.neighbourhood, true, ⟨true, true, true, true⟩, false, true⟩

#guard isAssociated norway
#guard !isAssociated votingThirdCountry
#guard !isAssociated mobilityOnly

/- A Ukrainian university in a higher education mobility project, in a duly justified case:
    may take part (Art. 20). -/
#guard entityMayParticipate ⟨2026, 12, 10⟩ "UA" (.ka1 .educationTraining) true true
/- Without that justification it may not. -/
#guard !entityMayParticipate ⟨2026, 12, 10⟩ "UA" (.ka1 .educationTraining) true false
/- Art. 8(c) support is never open to it. -/
#guard !entityMayParticipate ⟨2026, 12, 10⟩ "UA" .jeanMonnetInstitutions true true
/- A Serbian youth organisation applies like an entity from a Member State. -/
#guard entityMayParticipate ⟨2026, 12, 10⟩ "RS" (.ka2 .youth) true false
/- A Swiss sport club in 2026 needs a justification; in 2027 it does not. -/
#guard !entityMayParticipate ⟨2026, 12, 10⟩ "CH" (.ka2 .sport) true false
#guard entityMayParticipate ⟨2027, 3, 1⟩ "CH" (.ka2 .sport) true false
/- A body not active in education, youth or sport is outside Art. 21(1). -/
#guard !entityMayParticipate ⟨2026, 12, 10⟩ "FR" (.ka2 .sport) false false

/- Art. 2(20) and (17). -/
#guard transnational ⟨2026, 12, 10⟩ ["FR", "DE"]
#guard !transnational ⟨2026, 12, 10⟩ ["FR", "FR"]
#guard !transnational ⟨2026, 12, 10⟩ ["FR", "UA"] && international ⟨2026, 12, 10⟩ ["FR", "UA"]
/- An action can be both transnational and international. -/
#guard transnational ⟨2026, 12, 10⟩ ["FR", "NO", "UA"] &&
  international ⟨2026, 12, 10⟩ ["FR", "NO", "UA"]
/- A Franco-Swiss exchange becomes transnational with Swiss association. -/
#guard !transnational ⟨2026, 12, 10⟩ ["FR", "CH"] && transnational ⟨2027, 3, 1⟩ ["FR", "CH"]

/- Art. 2(6): young people are 13 to 30. -/
#guard isYoungPerson 13 && isYoungPerson 30
#guard !isYoungPerson 12 && !isYoungPerson 31

/- Art. 21(3): a foundation 70 % and 60 % publicly funded is presumed capable; one exactly
    at 50 % is not (the text says "over 50 %"). -/
#guard presumedCapable false ⟨70, 100⟩ ⟨60, 100⟩
#guard !presumedCapable false ⟨50, 100⟩ ⟨80, 100⟩
/- A municipality is presumed capable whatever its revenue structure. -/
#guard presumedCapable true ⟨0, 100⟩ ⟨0, 100⟩

#guard RejectionGround.valid .callCriteria && !RejectionGround.valid .inclusionCosts

/-! ## Time limits (Arts. 24, 26, 28, 33) -/

/- Art. 28(2): an ex ante assessment received on Wednesday 15 September 2021 is decided by
    Monday 15 November 2021. -/
#guard designationDecisionDeadline [] ⟨2021, 9, 15⟩ = ⟨2021, 11, 15⟩
/- Received on 30 August 2021: two months end on Saturday 30 October, the period runs to
    Monday 1 November (Art. 3(4) of Regulation 1182/71; with 1 November as a Commission
    holiday, to Tuesday 2 November). -/
#guard designationDecisionDeadline [] ⟨2021, 8, 30⟩ = ⟨2021, 11, 1⟩
#guard designationDecisionDeadline [⟨2021, 11, 1⟩] ⟨2021, 8, 30⟩ = ⟨2021, 11, 2⟩

/- Art. 26(12): to end a mandate on 31 December 2026, notice by 30 June 2026. -/
#guard revocationNoticeInTime ⟨2026, 6, 30⟩ ⟨2026, 12, 31⟩
#guard !revocationNoticeInTime ⟨2026, 7, 1⟩ ⟨2026, 12, 31⟩

/- Art. 33(6): a delegated act amending Annex II notified on Friday 12 September 2025: the
    objection period ends on 12 November 2025, or on 12 January 2026 if extended. -/
#guard objectionPeriodEnd [] ⟨2025, 9, 12⟩ false = ⟨2025, 11, 12⟩
#guard objectionPeriodEnd [] ⟨2025, 9, 12⟩ true = ⟨2026, 1, 12⟩
#guard delegatedActEntry [] ⟨2025, 9, 12⟩ false false (some ⟨2025, 10, 1⟩) = some ⟨2025, 10, 1⟩
#guard delegatedActEntry [] ⟨2025, 9, 12⟩ false false none = some ⟨2025, 11, 12⟩
#guard delegatedActEntry [] ⟨2025, 9, 12⟩ true true none = none

/- Art. 24: the final evaluation is due on 31 December 2031. -/
#guard finalEvaluationDeadline = ⟨2031, 12, 31⟩

end EuLaw.Programmes.Erasmus.Tests
