import EuLawLean.Sanctions.Belarus2

/-!
# Regulation (EC) No 765/2006: ISDS shield and information duties, tests

Fictional parties and dates.
-/

namespace EuLaw.Sanctions.Belarus2Tests

open EuLaw.Time EuLaw.Sanctions EuLaw.Sanctions.Skeleton EuLaw.Sanctions.Belarus2

-- A Belarusian potash exporter obtains an ISDS award outside the Union against a Member State
-- and seeks enforcement in another Member State: refused (Art. 8d(2a)).
#guard recognitionRefused .isdsOutsideUnion .enforcement ⟨{ targetCountryPerson := true }, false⟩ true
-- A penalty imposed by a third-country court on a Union bank, invoked by a listed person
-- (Art. 8d(2b)).
#guard recognitionRefused .thirdCountryCourt .penalty ⟨{ listed := true }, false⟩ true
-- A dispute unrelated to the measures is outside the provision.
#guard !recognitionRefused .thirdCountryCourt .enforcement ⟨{ listed := true }, false⟩ false
-- Arbitration seated in Vienna (a Member State) is outside.
#guard !recognitionRefused .proceedingsInMemberState .enforcement ⟨{ listed := true }, false⟩ true

-- Art. 8l: recovery from a Belarusian claimant that initiated the ISDS case, before a court with
-- jurisdiction; or via Art. 8k with a sufficient connection.
#guard recoveryAvailable .memberState ⟨{ targetCountryPerson := true }, false⟩ { initiated := true } true true false
#guard recoveryAvailable .union ⟨{ targetCountryPerson := true }, false⟩ { seeksEnforcement := true } true false true
#guard !recoveryAvailable .memberState ⟨{ targetCountryPerson := true }, false⟩ { initiated := true } true false false
-- Art. 8m.
#guard art8mComplied 3 3
#guard !art8mComplied 3 2

-- Art. 8ca: flight plans.
#guard rejected (planFor true false false)
#guard !rejected (planFor true true false)
#guard !rejected (planFor false false false)

-- Art. 1fc.
#guard mustExchange .authorisationDenied false
#guard !mustExchange .request false
#guard mustExchange .request true
#guard useLawful true true true true
#guard !useLawful true true true false
#guard !useLawful false false false false
#guard grantLawful ⟨true, true, true, true⟩
#guard !grantLawful ⟨true, true, true, false⟩
-- Maritime safety authorisation of 1 December 2026: inform by 15 December.
#guard maritimeInformedInTime ⟨2026, 12, 1⟩ ⟨2026, 12, 15⟩
#guard !maritimeInformedInTime ⟨2026, 12, 1⟩ ⟨2026, 12, 16⟩

-- Art. 7(2a).
#guard PartnerExchange.lawful { annexVba := true, consultedMemberStates := true, reciprocity := true, relevantNecessary := true }
#guard !PartnerExchange.lawful { annexVba := true, consultedMemberStates := true, reciprocity := true, relevantNecessary := true, personalData := true }
#guard PartnerExchange.lawful { annexVba := true, consultedMemberStates := true, reciprocity := true, relevantNecessary := true, euOperator := true, memberStateAgreement := true }

end EuLaw.Sanctions.Belarus2Tests
