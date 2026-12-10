import EuLawLean.Economy.Capital

/-!
# Free movement of capital: tests

Realistic scenarios for Directive 88/361/EEC with Arts. 63 to 66 TFEU, the blocking statute
(Regulation 2271/96), the Financial Collateral Directive 2002/47/EC, the cash controls
Regulation 2018/1672 and the Iraq Regulation 1210/2003. All parties are fictional.
-/

namespace EuLaw.Economy.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Economy

/-! ## Directive 88/361/EEC and the Treaty -/

section Capital
open Dir88_361

#guard Heading.all.length = 13
#guard Heading.all.map Heading.number = List.range' 1 13

/- A three-month interbank deposit is an Annex II short-term operation (heading VI). -/
#guard (Movement.mk .accounts 3 false false false).inAnnexII
/- A seven-year financial loan (VIII, long term) is not. -/
#guard !(Movement.mk .financialLoans 84 false false false).inAnnexII
#guard maturityOf 11 = .short ∧ maturityOf 12 = .medium ∧ maturityOf 60 = .long
/- A six-year intra-group loan with lasting links is a participating loan (I-3). -/
#guard participatingLoan 72 true
#guard !participatingLoan 60 true
#guard isBond 24 true ∧ !isBond 23 true

/- An Art. 3 protective measure on deposits for seven months is unlawful. -/
#guard protectiveMeasureLawful { heading := .accounts } true 6
#guard !protectiveMeasureLawful { heading := .accounts } true 7

#guard governingSource ⟨1991, 1, 1⟩ = .directive
#guard governingSource ⟨1989, 1, 1⟩ = .none

/- A 1990 French restriction on direct investment from a third country is grandfathered;
    a Hungarian one of 1998 also, a German one of 1998 not. -/
#guard Restriction.compatible
  { movement := { heading := .directInvestment }, thirdCountry := true,
    justification := some .grandfathered, existedOn := some ⟨1990, 1, 1⟩, memberState := "FR" }
#guard Restriction.compatible
  { movement := { heading := .realEstate }, thirdCountry := true,
    justification := some .grandfathered, existedOn := some ⟨1998, 1, 1⟩, memberState := "HU" }
#guard !Restriction.compatible
  { movement := { heading := .directInvestment }, thirdCountry := true,
    justification := some .grandfathered, existedOn := some ⟨1998, 1, 1⟩, memberState := "DE" }
/- Art. 64(1) does not cover deposits (portfolio movements). -/
#guard !Restriction.compatible
  { movement := { heading := .accounts }, thirdCountry := true,
    justification := some .grandfathered, existedOn := some ⟨1990, 1, 1⟩, memberState := "FR" }
/- Art. 66: a seven-month safeguard is too long. -/
#guard !Restriction.compatible
  { movement := { heading := .accounts }, thirdCountry := true,
    justification := some .safeguard, months := 7 }
/- A declaration requirement for exporting banknotes is compatible (Art. 65(1)(b)). -/
#guard Restriction.compatible
  { movement := { heading := .physicalTransfer }, justification := some .prudentialOrDeclarationOrPublicPolicy }

end Capital

/-! ## Blocking statute -/

section Blocking
open Reg2271_96

#guard (AnnexAct.all.filter AnnexAct.concernsIran).length = 5

/- A German company: covered. A Swiss national working in Paris for four months, not
    resident, but acting professionally in the Union: covered under Art. 11(5). -/
#guard Person.covered { natural := false, incorporatedInUnion := true }
#guard Person.covered { monthsEstablishedInLast12 := 4, inUnionProfessionally := true }
#guard !Person.covered { monthsEstablishedInLast12 := 4 }

/- Information obtained on Friday 4 December 2026: the 30 days end on Sunday
    3 January 2027, so the deadline moves to Monday 4 January 2027 (with 1 January a holiday,
    no further effect). -/
#guard Date.ofDays (informationDeadline [⟨2027, 1, 1⟩] ⟨2026, 12, 4⟩) = ⟨2027, 1, 4⟩

/- A bank in Hamburg terminates contracts with an Iranian bank listed under US secondary
    sanctions, without any US order: Art. 5 breach unless authorised. -/
def hamburgBank : Person := { natural := false, incorporatedInUnion := true }
#guard breachesArt5 { person := hamburgBank, compliesWithAnnexAct := true }
#guard !breachesArt5 { person := hamburgBank, compliesWithAnnexAct := true, authorisation := true }
#guard !breachesArt5 { person := hamburgBank, compliesWithAnnexAct := false }

#guard authorised { seriousDamageShown := true, criteriaInvoked := [.economicLosses, .connectingLink] }
#guard !authorised { criteriaInvoked := [.economicLosses, .connectingLink, .systemic] }

#guard recoverable { damages := 1200000, legalCosts := 85000 } = 1285000
#guard recoverable { damages := 1200000, legalCosts := 85000, art1Activity := false } = 0
#guard !recognisable true

#guard delegationPeriodEnd 0 = ⟨2019, 2, 20⟩
#guard delegationPeriodEnd 1 = ⟨2024, 2, 20⟩
#guard objectionMonths true = 6

end Blocking

/-! ## Financial collateral -/

section Collateral
open Dir2002_47

/- A repo between a bank and a corporate treasury: title transfer, cash leg in a designated
    account. -/
def repo : Arrangement :=
  { kind := .titleTransfer, taker := .financialInstitution, provider := .corporate,
    collateral := .financialInstruments, provision := { possessionOrControlOfTaker := true } }

#guard inScope {} repo
/- The Member State excluded corporates under Art. 1(3). -/
#guard !inScope { excludeCorporates := true } repo

/- A pledge of a bank account where the provider keeps free disposal (the
    Private Equity Insurance Group facts): not provided. -/
def pledgedAccount : Arrangement :=
  { kind := .security, taker := .financialInstitution, provider := .corporate,
    collateral := .cash,
    provision := { possessionOrControlOfTaker := true, providerMayDisposeFreely := true } }
#guard !inScope {} pledgedAccount

/- Credit claims on SMEs provided to a commercial bank where the option is used: excluded;
    the same to the central bank: kept. -/
def claims : Arrangement :=
  { kind := .security, taker := .financialInstitution, provider := .financialInstitution,
    collateral := .creditClaims, provision := { possessionOrControlOfTaker := true },
    consumerOrSmallDebtor := true }
#guard !inScope { excludeConsumerOrSmallDebtorClaims := true } claims
#guard inScope { excludeConsumerOrSmallDebtorClaims := true } { claims with taker := .centralBank }

#guard mayRealise .financialInstruments .appropriation true true true
#guard !mayRealise .financialInstruments .appropriation true true false
#guard !mayRealise .cash .sale true true true
#guard !mayRealise .financialInstruments .sale false true true

#guard rightOfUse .security .financialInstruments true
#guard !rightOfUse .security .financialInstruments false
#guard returnTimely (some 100) 100 false ∧ !returnTimely (some 101) 100 false
#guard returnTimely none 100 true

#guard equivalent ⟨.financialInstruments, "Bund", "DE0001102580", "EUR", 1000000⟩
                  ⟨.financialInstruments, "Bund", "DE0001102580", "EUR", 1000000⟩
#guard !equivalent ⟨.financialInstruments, "Bund", "DE0001102580", "EUR", 1000000⟩
                   ⟨.financialInstruments, "Bund", "DE0001102598", "EUR", 1000000⟩

/- ISDA close-out: A owes 7.2 m, B owes 4.5 m: A pays 2.7 m. -/
#guard closeOut 7200000 4500000 = (true, 2700000)
#guard closeOut 4500000 7200000 = (false, 2700000)

#guard protectedAgainst ⟨2021, 1, 1⟩ .ccp ∧ !protectedAgainst ⟨2022, 8, 12⟩ .ccp
#guard !protectedAgainst ⟨2015, 1, 1⟩ .brrd

#guard !avoidableForTiming { sameDay := false, before := true }
#guard avoidableForTiming { sameDay := false }

/- Substitution of 9.9 m for 10 m with a 2 % tolerance: protected; 9.5 m: not. -/
#guard substitutionProtected 10000000 9900000 200
#guard !substitutionProtected 10000000 9500000 200

#guard governingLaw "LU" "DE" "FR" = "LU"

end Collateral

/-! ## Cash controls -/

section Cash
open Reg2018_1672

/- A traveller at Frankfurt airport with EUR 6 000 in banknotes, a traveller's cheque of
    EUR 2 500 and two Krugerrands (916.7 per mille) worth EUR 2 400: EUR 10 900, declare. -/
def traveller : List Item :=
  [⟨.currency, 6000, .coin, 0⟩, ⟨.bearerNegotiable, 2500, .coin, 0⟩,
   ⟨.gold, 2400, .coin, 916⟩]
#guard cashValue traveller = 10900
#guard mustDeclare traveller

/- A gold necklace (750 per mille) worth EUR 3 000 and EUR 8 000 in notes: no duty. -/
#guard !mustDeclare [⟨.currency, 8000, .coin, 0⟩, ⟨.gold, 3000, .bullion, 750⟩]
/- A 99.9 % gold bar worth EUR 60 000: declare. -/
#guard mustDeclare [⟨.gold, 60000, .bullion, 999⟩]
/- A prepaid card loaded with EUR 20 000: not cash (Annex I, point 2 "P.M."). -/
#guard !mustDeclare [⟨.prepaidCard, 20000, .coin, 0⟩]

#guard !(Declaration.mk true true false true).fulfils
#guard exOfficio true false ∧ !exOfficio true true

/- Unaccompanied cash, disclosure requested Monday 2 November 2026: 30 days end Wednesday
    2 December 2026. -/
#guard Date.ofDays (disclosureDeadline [] ⟨2026, 11, 2⟩) = ⟨2026, 12, 2⟩
#guard disclosureFulfilled [] ⟨2026, 11, 2⟩ (some ⟨2026, 12, 2⟩) ⟨true, true, true, true⟩
#guard !disclosureFulfilled [] ⟨2026, 11, 2⟩ (some ⟨2026, 12, 3⟩) ⟨true, true, true, true⟩

#guard recordSubThreshold [⟨.currency, 4000, .coin, 0⟩] true

/- Detention from 1 March 2027: release by 31 March, or by 30 May if extended. -/
#guard Date.ofDays (releaseBy ⟨2027, 3, 1⟩ false) = ⟨2027, 3, 31⟩
#guard Date.ofDays (releaseBy ⟨2027, 3, 1⟩ true) = ⟨2027, 5, 30⟩
#guard detentionLawful true 45 true ∧ !detentionLawful true 45 false

/- Information obtained Friday 18 December 2026, holidays 25 and 26 December and
    1 January: 15 working days end Tuesday 12 January 2027. -/
#guard Date.ofDays (transmissionDeadline [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]
  ⟨2026, 12, 18⟩) = ⟨2027, 1, 12⟩

#guard erasureDate ⟨2022, 3, 15⟩ 0 = ⟨2027, 3, 15⟩
#guard erasureDate ⟨2022, 3, 15⟩ 5 = ⟨2030, 3, 15⟩

end Cash

/-! ## Iraq -/

section Iraq
open Reg1210_2003

#guard frozen { annexIII := true, outsideIraqOnCutOff := true }
#guard frozen { annexIV := true }
#guard humanitarianExempt .appealNgo true ∧ !humanitarianExempt .other true

#guard notifiedInTime .extraordinary (some ⟨2026, 11, 1⟩) ⟨2026, 11, 15⟩
#guard !notifiedInTime .extraordinary (some ⟨2026, 11, 2⟩) ⟨2026, 11, 15⟩
#guard notifiedInTime .legalFees none ⟨2026, 11, 15⟩

/- A 2001 arbitral award against an Iraqi State company: release possible. -/
def award : LienRelease :=
  { establishedOn := ⟨2001, 4, 10⟩, exclusivelyForClaim := true, notBarredBy3541 := true,
    notContraryToPublicPolicy := true }
#guard unfreezingLawful .lien (some award)
#guard !unfreezingLawful .lien (some { award with establishedOn := ⟨2004, 1, 1⟩ })
#guard !unfreezingLawful .lien (some { award with notBarredBy3541 := false })
#guard unfreezingLawful .transferToDfiSuccessor none
#guard !unfreezingLawful .other none

#guard tradeProhibited { illegallyRemoved := true, exportedOn := some ⟨2003, 4, 12⟩ }
#guard !tradeProhibited { illegallyRemoved := true, returningToIraq := true }

#guard applicable .art3 ⟨2003, 6, 1⟩ ∧ !applicable .art4 ⟨2003, 6, 1⟩
#guard applicable .art4 ⟨2003, 7, 9⟩
#guard immunityCovers ⟨2004, 1, 1⟩ ⟨2010, 1, 1⟩ ∧ !immunityCovers ⟨2005, 1, 1⟩ ⟨2010, 1, 1⟩

#guard !liableForFreezing true false
#guard !liableForMakingAvailable false false
#guard applies { memberStateNational := true }

end Iraq

end EuLaw.Economy.Tests
