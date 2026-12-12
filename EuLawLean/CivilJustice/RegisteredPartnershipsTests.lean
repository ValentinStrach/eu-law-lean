import EuLawLean.CivilJustice.RegisteredPartnerships

/-! # Registered partnerships: applicable law in cross-border property disputes

Country-law findings in the examples are assumed facts of the case. -/

namespace EuLaw.CivilJustice.RegisteredPartnerships.Tests

open EuLaw.Time BrusselsIa.Country

-- Arts. 69 and 70: the 2017 corrigendum includes 29 January 2019 itself.
#guard entryIntoForce == ⟨2016, 7, 28⟩
#guard appliesFrom 65 == ⟨2016, 7, 29⟩ && appliesFrom 64 == ⟨2018, 4, 29⟩
#guard appliesFrom 26 == ⟨2019, 1, 29⟩
#guard !coveredEvent ⟨2019, 1, 28⟩ && coveredEvent ⟨2019, 1, 29⟩
#guard chapterIVApplies ⟨2018, 8, 1⟩ ⟨2019, 1, 29⟩ true
#guard !chapterIVApplies ⟨2018, 8, 1⟩ ⟨2019, 1, 29⟩ false
#guard !chapterIVApplies ⟨2018, 8, 1⟩ ⟨2019, 1, 28⟩ true
#guard chapterIIIApplies ⟨2019, 1, 29⟩ none
#guard chapterIIIApplies ⟨2018, 1, 1⟩ (some ⟨2019, 1, 29⟩)
#guard !chapterIIIApplies ⟨2018, 1, 1⟩ (some ⟨2019, 1, 28⟩)
#guard participating FR && !participating IE && !participating DK

private def partners : Partnership := ⟨⟨2020, 3, 10⟩, NL, none⟩
private def beforeMove : Date := ⟨2020, 11, 8⟩
private def moved : Date := ⟨2021, 1, 15⟩
private def settlement : Date := ⟨2026, 10, 4⟩

-- Arts. 20, 26(1), 70(2): a participating French forum applies the creation law including
-- a third-State law. A non-participating forum gets no determination under this Regulation.
#guard applicableLawAt FR partners none none settlement false == some NL
#guard applicableLawAt FR { partners with creationLaw := CH } none none settlement false == some CH
#guard applicableLawAt IE partners none none settlement false == none
#guard applicableLawAt FR partners none none ⟨2020, 3, 9⟩ false == none

private def choice : Choice := {
  terms := { law := DE, concluded := ⟨2024, 5, 1⟩, residence1 := DE, residence2 := BE,
             nationalities1 := [AT], nationalities2 := [FR], form := ⟨true, true, true⟩ },
  attachesPropertyConsequences := true, previousLaw := NL }

-- Art. 22: residence, nationality and creation law are alternatives, each subject to the
-- chosen law's attaching property consequences to a registered partnership.
#guard choice.valid partners
#guard ({ choice with terms := { choice.terms with law := AT } }).valid partners
#guard ({ choice with terms := { choice.terms with law := NL } }).valid partners
#guard !({ choice with terms := { choice.terms with law := SE } }).valid partners
#guard !({ choice with attachesPropertyConsequences := false }).valid partners
#guard !({ choice with terms := { choice.terms with form := ⟨true, true, false⟩ } }).valid partners
#guard !({ choice with terms := { choice.terms with materiallyValid := false } }).valid partners
#guard applicableLawAt FR partners (some choice) none settlement false == some DE
#guard applicableLawAt FR partners (some choice) none beforeMove false == some NL
#guard applicableLawAt FR partners (some { choice with agreedRetroactivity := true }) none beforeMove false == some DE
#guard applicableLawAt FR partners (some { choice with agreedRetroactivity := true }) none beforeMove true == some NL

-- Art. 69(3): the later valid designation can bring a pre-2019 partnership into Chapter III.
-- An invalid purported designation cannot do so.
private def earlier : Partnership := { partners with registered := ⟨2018, 7, 3⟩ }
#guard applicableLawAt FR earlier none none settlement false == none
#guard applicableLawAt FR earlier (some choice) none settlement false == some DE
#guard applicableLawAt FR earlier (some { choice with attachesPropertyConsequences := false })
  none settlement false == none

-- Arts. 24 and 69(3): the first partner lived in Germany at designation and in Italy when
-- the court was seised. Assume German law treats the conduct as consent but Italian law does
-- not, and the court finds assessment under German law unreasonable in these circumstances.
private def italianPlea : NonConsentPlea := {
  residenceAtSeisin := IT, unreasonableToAssessUnderPutativeLaw := true,
  establishesNoConsentUnder := fun law => law == IT }
private def challengedChoice (plea : NonConsentPlea) : Choice := { choice with nonConsentPleas := [plea] }
#guard choice.terms.materiallyValid && !(challengedChoice italianPlea).valid partners
#guard applicableLawAt FR partners (some (challengedChoice italianPlea)) none settlement false == some NL
#guard applicableLawAt FR earlier (some (challengedChoice italianPlea)) none settlement false == none
-- Keeping German habitual residence until seisin, or failing the unreasonableness test,
-- defeats this plea. The later designation then brings the earlier partnership into Chapter III.
#guard (challengedChoice { italianPlea with residenceAtSeisin := DE }).valid partners
#guard applicableLawAt FR earlier
  (some (challengedChoice { italianPlea with unreasonableToAssessUnderPutativeLaw := false }))
  none settlement false == some DE

private def application : Application := {
  lastResidence := BE, established := moved, attachesPropertyConsequences := true,
  significantlyLong := true, bothRelied := true, onePartnerDisagreesWithRetroactivity := false,
  courtGrants := true }

-- Art. 26(2): both partners had relied on Belgian law. A court may still decline. An early
-- property agreement disqualifies the request, while one on the move date does not.
#guard applicableLawAt FR partners none (some application) beforeMove false == some BE
#guard applicableLawAt FR partners none (some { application with courtGrants := false }) settlement false == some NL
#guard applicableLawAt FR partners none (some { application with bothRelied := false }) settlement false == some NL
#guard applicableLawAt FR partners none (some { application with significantlyLong := false }) settlement false == some NL
#guard applicableLawAt FR partners none (some { application with attachesPropertyConsequences := false }) settlement false == some NL
#guard applicableLawAt FR { partners with earliestPropertyAgreement := some beforeMove }
  none (some application) settlement false == some NL
#guard applicableLawAt FR { partners with earliestPropertyAgreement := some moved }
  none (some application) settlement false == some BE

-- Art. 26(2): objection changes the effective date, and an accrued right under the creation
-- law is protected even after the move. A valid choice takes precedence over the request.
private def opposed : Application := { application with onePartnerDisagreesWithRetroactivity := true }
#guard applicableLawAt FR partners none (some opposed) beforeMove false == some NL
#guard applicableLawAt FR partners none (some opposed) moved false == some BE
#guard applicableLawAt FR partners none (some application) settlement true == some NL
#guard applicableLawAt FR partners (some choice) (some application) settlement false == some DE

-- Art. 28: a partner seeks to invoke the selected law against a third party. Disclosing
-- under the transaction law establishes knowledge. If the third party cannot be charged
-- with knowledge, the registered asset is governed by the law of the register.
private def transaction (regimeLaw : Country) : ThirdPartyCase :=
  { regimeLaw := regimeLaw, transactionLaw := AT, registeredIn := some IT }

#guard (applicableLawAt FR partners none (some application) settlement false).map
    (fun law => lawAgainstThirdParty (transaction law)) == some IT
#guard (applicableLawAt FR partners none (some application) settlement false).map
    (fun law => lawAgainstThirdParty { transaction law with disclosedUnder := fun s => s == AT }) == some BE
#guard lawAgainstThirdParty { transaction BE with knewOrShouldHave := true } == BE
#guard lawAgainstThirdParty { transaction BE with commonResidence := some BE } == BE
#guard lawAgainstThirdParty { transaction BE with registeredIn := none } == AT
#guard lawAgainstThirdParty { transaction BE with immoveableSitus := some FR, registeredIn := none } == FR

end EuLaw.CivilJustice.RegisteredPartnerships.Tests
