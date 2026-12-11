import EuLawLean.Programmes.SpaceProgramme

/-!
# Union Space Programme: tests

Worked cases for `SpaceProgramme.lean` (Regulation (EU) 2021/696, OJ version, no amending act
recorded by CELLAR). Amounts are in euro cents; the participants and entities are illustrative.
-/

namespace EuLaw.Programmes.SpaceProgramme.Tests

open EuLaw.Time EuLaw.Programmes.SpaceProgramme
open EuLaw.Programmes.CERV (CountryKind Agreement)
open EuLaw.Institutions (MemberState ballot2026 againstOnly)

/-! ## Dates (Arts. 1, 109, 111) -/

#guard entryIntoForce == ⟨2021, 5, 12⟩
#guard inPeriod ⟨2021, 1, 1⟩
#guard inPeriod ⟨2026, 12, 11⟩
#guard !inPeriod ⟨2028, 1, 1⟩
#guard repealDate .reg377_2014 == ⟨2021, 1, 1⟩

/-! ## Budget (Art. 11) -/

#guard envelope == 1488000000000
#guard allocation .galileoEgnos == 901700000000
#guard allocation .copernicus == 542100000000
#guard allocation .ssaGovsatcom == 44200000000
#guard total allocation == envelope
-- Space weather (SWE) is part of SSA, so it is paid from the SSA and GOVSATCOM line.
#guard Component.category .ssa == .ssaGovsatcom
#guard Component.category .egnos == .galileoEgnos
#guard (versionAt ⟨2021, 6, 1⟩).map (·.envelope) == some envelope
#guard (versionAt ⟨2020, 12, 31⟩).isNone

-- Art. 11(2): 7,5 % of SSA and GOVSATCOM is EUR 33,15 million, so EUR 33 million from
-- Copernicus is a Commission decision and EUR 34 million needs an implementing act.
#guard reallocationProcedure allocation .copernicus .ssaGovsatcom (eurMillion 33) == .commission
#guard reallocationProcedure allocation .copernicus .ssaGovsatcom (eurMillion 34) == .implementingAct
-- Between Galileo and EGNOS (EUR 676,275 million) and Copernicus (EUR 406,575 million).
#guard reallocationProcedure allocation .galileoEgnos .copernicus (eurMillion 400) == .commission
#guard reallocationProcedure allocation .galileoEgnos .copernicus (eurMillion 407) == .implementingAct
-- The lenient reading would let the Commission move EUR 600 million alone.
#guard lenientProcedure allocation .galileoEgnos .copernicus (eurMillion 600) == .commission

def afterMove : Category → Nat := reallocate allocation .copernicus .ssaGovsatcom (eurMillion 30)

#guard afterMove .copernicus == eurMillion 5391
#guard afterMove .ssaGovsatcom == eurMillion 472
#guard total afterMove == envelope

#guard !coveredByEnvelope .egnosExtension
#guard coveredByEnvelope .additionalMeasure
#guard additionalContributionAccepted false false false
#guard !additionalContributionAccepted false false true

/-! ## Participation (Art. 7) -/

def validAgreement : Agreement := ⟨true, true, true, true⟩
def noDecisionPowerBreached : Agreement := ⟨true, true, false, true⟩

-- Norway under the EEA Agreement: Galileo yes, SST no, GOVSATCOM only with a specific agreement.
def norway : Arrangements := ⟨true, false, none, true⟩
#guard participates (.country .eeaEfta) .galileo norway
#guard participates (.country .eeaEfta) .copernicus norway
#guard !participates (.country .eeaEfta) .sst norway
#guard !participates (.country .eeaEfta) .govsatcom norway
#guard participates (.country .eeaEfta) .govsatcom { norway with agreement := some validAgreement }

-- A candidate country with framework agreements: Copernicus and SWE, not Galileo without an
-- Art. 218 TFEU agreement.
def candidate : Arrangements := ⟨false, true, none, true⟩
#guard participates (.country .candidate) .copernicus candidate
#guard participates (.country .candidate) .swe candidate
#guard !participates (.country .candidate) .galileo candidate
#guard participates (.country .candidate) .galileo { candidate with agreement := some validAgreement }

-- Another third country: an agreement giving decision-making power fails Art. 7(2)(c).
def farCountry : Arrangements := ⟨false, false, some validAgreement, true⟩
#guard participates (.country .other) .copernicus farCountry
#guard !participates (.country .other) .copernicus { farCountry with agreement := some noDecisionPowerBreached }
#guard !participates (.country .other) .copernicus { farCountry with securityPreserved := false }
#guard participates .internationalOrganisation .neo farCountry
#guard !participates .internationalOrganisation .sst farCountry
#guard participates (.country .memberState) .sst ⟨false, false, none, false⟩

/-! ## Access to services (Arts. 8, 45, 46, 55) -/

#guard sstAccess .collisionRisk true false false
#guard !sstAccess .debrisPreparation true false true
#guard sstAccess .debrisPreparation true true true
#guard sstFee .reentry == 0
#guard !govsatcomAccess true false
#guard galileoCharging .has .memberState == .free
#guard galileoCharging .prs .eeas == .free
#guard galileoCharging .prs .otherParticipant == .caseByCase
#guard galileoCharging .sas .memberState == .notStated
#guard egnosCharging .sol == .freeOfDirectUserCharges
#guard egnosCoverageDeadline == ⟨2026, 12, 31⟩

/-! ## Copernicus data policy (Art. 53) -/

#guard useRights.all (mayUse ⟨false, false⟩)
#guard !mayUse ⟨true, false⟩ .distribute
#guard !mayUse ⟨false, true⟩ .reproduce
#guard copernicusFee false == 0

/-! ## Security eligibility (Art. 24) -/

def euFirm : LegalEntity := ⟨true, true, true, false⟩
def controlledFirm : LegalEntity := ⟨true, true, true, true⟩
def norwegianFirm : LegalEntity := ⟨false, false, false, false⟩
def guarantees : GuaranteesC := ⟨true, true, true, true⟩
def eeaWaiver : WaiverAB := ⟨true, true, false, true⟩

#guard securityEligible true euFirm none none
#guard !securityEligible true controlledFirm none none
#guard securityEligible true controlledFirm none (some guarantees)
#guard !securityEligible true norwegianFirm none none
#guard securityEligible true norwegianFirm (some eeaWaiver) none
#guard !securityEligible true norwegianFirm (some { eeaWaiver with noSubstituteInMS := false }) none
#guard securityEligible false norwegianFirm none none

/-! ## Security accreditation (Arts. 36 to 41) -/

#guard accreditationAuthority .copernicus == .securityAccreditationBoard
#guard easaAviationAccreditation .egnos
#guard !easaAviationAccreditation .galileo
#guard sabMembers.length == 29
#guard termEnd ⟨2022, 3, 15⟩ == ⟨2026, 3, 15⟩

-- Without consensus: four small Member States against still leaves a qualified majority; the
-- four most populous against block it (population test of Art. 16(4) TEU).
#guard sabDecisionAdopted false (ballot2026 (againstOnly [.malta, .luxembourg, .cyprus, .estonia]))
#guard !sabDecisionAdopted false (ballot2026 (againstOnly [.germany, .france, .italy, .spain]))
#guard sabDecisionAdopted true (ballot2026 (againstOnly [.germany, .france, .italy, .spain]))

/-! ## SST (Arts. 57, 110) -/

#guard newJointProposalAdmissible true 5
#guard !newJointProposalAdmissible true 4
#guard !newJointProposalAdmissible false 7
#guard consortiumUntil ⟨2022, 11, 30⟩ == ⟨2023, 2, 28⟩

end EuLaw.Programmes.SpaceProgramme.Tests
