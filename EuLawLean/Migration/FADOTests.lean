import EuLawLean.Migration.FADO

/-!
# Regulation (EU) 2020/493 (FADO): tests

Invented but realistic cases checked with `#guard`: dates (Arts. 8(2), 10), the content of the
system (Art. 2), transmission (Art. 2(3)), personal data (Art. 5), access (Art. 4), implementing
and delegated acts (Arts. 6 to 8) and the repeal of Joint Action 98/700/JHA (Art. 9).
-/

namespace EuLaw.Migration.FADO.Tests

open EuLaw.Time EuLaw.Migration.FADO

/-! ## Dates (Arts. 8(2) and 10) -/

#guard entryIntoForce == ⟨2020, 4, 26⟩
#guard delegationStart == entryIntoForce
#guard !delegationActive false ⟨2020, 4, 25⟩ && delegationActive false ⟨2020, 4, 26⟩
-- Still active years later: the delegation has no end date.
#guard delegationActive false ⟨2026, 12, 11⟩ && !delegationActive true ⟨2026, 12, 11⟩

/-! ## Content of the system (Art. 2) -/

-- German passports, Italian identity cards, French residence permits: mandatory.
#guard inclusion .memberState .travel == .mandatory
#guard inclusion .memberState .identity == .mandatory
#guard inclusion .memberState .residence == .mandatory
-- The EU laissez-passer, issued by the Union: mandatory.
#guard inclusion .union .travel == .mandatory
-- A Nigerian passport or a UN laissez-passer: may be included.
#guard inclusion .thirdParty .travel == .optional
-- A Spanish birth certificate used to apply for a passport (breeder document): optional.
#guard inclusion .memberState .relatedOfficial == .optional
#guard inclusion .union .relatedOfficial == .outside

#guard InfoCategory.required .statistics && InfoCategory.required .forgeryTechniques
#guard !InfoCategory.required .handbooks && !InfoCategory.required .contactLists

/-! ## Transmission (Art. 2(3)) -/

-- Poland issues a new identity card: it must send the information without delay.
#guard duty .memberState (inclusion .memberState .identity) == .mustTransmit
-- Belgium seized a forged Moroccan passport: it may share it.
#guard duty .memberState (inclusion .thirdParty .travel) == .mayTransmit
-- Ukraine may send its new passport specimen.
#guard duty .thirdParty (inclusion .thirdParty .travel) == .mayTransmit
#guard duty .union (inclusion .thirdParty .travel) == .notProvided

/-! ## Personal data (Art. 5) -/

/-- A Portuguese passport specimen with fictitious data. -/
def ptSpecimen : Record :=
  { issuer := .memberState, docType := .travel, authentic := true, data := .specimen }

/-- A counterfeit Swedish driving licence with the holder's real photograph, kept because the
substituted photograph shows the method of falsification. -/
def seLicenceFake : Record :=
  { issuer := .memberState, docType := .drivingLicence, authentic := false, data := .real,
    dataNecessary := true }

/-- A genuine Dutch residence permit scanned with the holder's real data. -/
def nlPermitReal : Record :=
  { issuer := .memberState, docType := .residence, authentic := true, data := .real }

#guard ptSpecimen.dataLawful && seLicenceFake.dataLawful
#guard !nlPermitReal.dataLawful
-- Same fake licence, but the real name adds nothing to the fraud description.
#guard !({ seLicenceFake with dataNecessary := false } : Record).dataLawful

/-! ## Access (Art. 4) -/

-- A Croatian border guard, designated by Croatia, checks a Portuguese passport specimen.
#guard mayAccess .nationalAuthority { needToKnow := true, designated := true } ptSpecimen
-- A municipal office not designated under Art. 4(6).
#guard !mayAccess .nationalAuthority { needToKnow := true } ptSpecimen
-- A Frontex officer looks at the counterfeit licence for a risk analysis.
#guard mayAccess .agency { needToKnow := true } seLicenceFake
-- A hotel clerk on the public website sees the specimen but not the counterfeit.
#guard mayAccess .publicUser {} ptSpecimen && !mayAccess .publicUser {} seLicenceFake
-- An airline checking documents at boarding: only under a delegated act and an agreement.
#guard !mayAccess .privateEntity {} ptSpecimen
#guard !mayAccess .privateEntity
  { delegatedActCovers := true, agreementRequired := true } ptSpecimen
#guard mayAccess .privateEntity
  { delegatedActCovers := true, agreementRequired := true, agreementConcluded := true } ptSpecimen
-- Europol, as another Union agency, needs a delegated act but no agreement.
#guard mayAccess .otherUnionBody
  { delegatedActCovers := true, agreementRequired := true } seLicenceFake
#guard level .commission == .secure && level .thirdParty == .limited

/-! ## Implementing and delegated acts (Arts. 6 to 8) -/

#guard procedure .implementationDate == .examination
#guard mayFixDate ⟨true, true, true⟩
-- The Council Secretariat has not yet finished handing over the old data.
#guard !mayFixDate ⟨true, true, false⟩

-- Delegated act notified on 15 January 2027: period ends on 15 March 2027.
#guard objectionPeriodEnd ⟨2027, 1, 15⟩ false == ⟨2027, 3, 15⟩
#guard objectionPeriodEnd ⟨2027, 1, 15⟩ true == ⟨2027, 5, 15⟩
#guard !delegatedActMayEnterIntoForce ⟨2027, 1, 15⟩ false false false ⟨2027, 3, 15⟩
#guard delegatedActMayEnterIntoForce ⟨2027, 1, 15⟩ false false false ⟨2027, 3, 16⟩
-- Early entry into force when both institutions say they will not object.
#guard delegatedActMayEnterIntoForce ⟨2027, 1, 15⟩ false false true ⟨2027, 2, 1⟩
#guard !delegatedActMayEnterIntoForce ⟨2027, 1, 15⟩ false true false ⟨2027, 9, 1⟩

/-! ## Repeal and transition (Art. 9) -/

#guard !jointActionRepealed none ⟨2026, 12, 11⟩
-- Suppose the implementing act fixes 1 March 2027.
#guard !jointActionRepealed (some ⟨2027, 3, 1⟩) ⟨2027, 2, 28⟩
#guard jointActionRepealed (some ⟨2027, 3, 1⟩) ⟨2027, 3, 1⟩
-- Old FADO images owned by Austria move only with Austria's agreement.
#guard mayTransfer true true && !mayTransfer true false && mayTransfer false false

end EuLaw.Migration.FADO.Tests
