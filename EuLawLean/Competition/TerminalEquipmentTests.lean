import EuLawLean.Competition.TerminalEquipment

/-!
# Tests for competition in telecommunications terminal equipment
-/

namespace EuLaw.Competition.TerminalEquipment.Tests

open EuLaw.InternalMarket.TechnicalRegulations (Measure)

-- Arts. 9 and 10: codification enters into force twenty days after 21 June 2008.
#guard inForce == ⟨2008, 7, 11⟩
#guard !appliesTo ⟨2008, 7, 10⟩ true
#guard appliesTo ⟨2008, 7, 11⟩ true
#guard !appliesTo ⟨2026, 12, 12⟩ false
-- Former Art. 7: the last end-of-year duty under this codification was in 2025.
#guard reportRepeal == ⟨2026, 3, 26⟩
#guard yearEndReportDue 2025 true
#guard !yearEndReportDue 2026 true
#guard !yearEndReportDue 2007 true

-- Art. 1: a telephone reaches the public network via an office switch. A private intercom
-- with no such link is outside; a receive-only earth station qualifies independently.
private def officePhone : Equipment := {
  publicLink := some (.indirect .wire), sendsProcessesOrReceivesInformation := true }
private def intercom : Equipment := { sendsProcessesOrReceivesInformation := true }
private def earthStation : Equipment := { satellite := some .receiveOnly }
#guard officePhone.isTerminal
#guard { officePhone with publicLink := some (.direct .opticalFibre) }.isTerminal
#guard { officePhone with publicLink := some (.indirect .electromagnetic) }.isTerminal
#guard !intercom.isTerminal
#guard !{ officePhone with sendsProcessesOrReceivesInformation := false }.isTerminal
#guard earthStation.isTerminal
#guard { earthStation with satellite := some .transmitOnly }.isTerminal

-- Arts. 1 and 2: an exclusive State distribution right must go. A private distribution
-- agreement is not a State grant under this Directive. Suitable selection criteria
-- matter for special rights even when the number of firms is limited.
private def fair : SelectionCriteria := ⟨true, true, true⟩
private def biased : SelectionCriteria := { fair with nonDiscriminatory := false }
private def exclusiveImporter : Grant := { byMemberState := true, exclusive := true }
private def twoImporters : Grant := {
  byMemberState := true, limitedByInstrument := true, cap := some ⟨2, biased⟩ }
#guard mustWithdraw officePhone exclusiveImporter
#guard !mustWithdraw officePhone { exclusiveImporter with byMemberState := false }
#guard !mustWithdraw intercom exclusiveImporter
#guard granteeIsUndertaking officePhone twoImporters
#guard mustWithdraw officePhone twoImporters
#guard !mustWithdraw officePhone { twoImporters with cap := some ⟨2, fair⟩ }
-- A legal ceiling of a single grantee reserves the activity even if the tender was fair.
#guard mustWithdraw officePhone { twoImporters with cap := some ⟨1, fair⟩ }
#guard mustWithdraw officePhone { twoImporters with cap := none, designation := some ⟨3, biased⟩ }
#guard !mustWithdraw officePhone { twoImporters with cap := none, designation := some ⟨1, biased⟩ }

-- Arts. 1(4)(c), 2: a selective statutory advantage alone is a special right, yet the
-- withdrawal rule bites if the same instrument also designates a closed group unfairly.
private def privileged : Grant := {
  byMemberState := true, limitedByInstrument := true, substantialAdvantage := some biased }
#guard privileged.specialRight && granteeIsUndertaking officePhone privileged
#guard !mustWithdraw officePhone privileged
#guard !{ privileged with substantialAdvantage := some fair }.specialRight
#guard mustWithdraw officePhone { privileged with designation := some ⟨3, biased⟩ }
-- Art. 2 still requires notice of the State's withdrawal measure in December 2026.
#guard !WithdrawalResponse.complies ⟨false, true, true⟩ officePhone exclusiveImporter
#guard !WithdrawalResponse.complies ⟨true, true, false⟩ officePhone exclusiveImporter
#guard WithdrawalResponse.complies ⟨true, true, true⟩ officePhone exclusiveImporter

-- Art. 3: a common regulation, where applicable, controls the conformity check. In
-- its absence the essential requirements control. Technical refusal and a requirement
-- for a suitably qualified contractor are distinct permissions.
private def necessaryQualification : Qualification := ⟨true, true, true, true⟩
private def failsCommon : Conformity := ⟨some false, true⟩
private def passesCommon : Conformity := ⟨some true, false⟩
private def failsEssential : Conformity := ⟨none, false⟩
#guard marketAccess officePhone .connection failsCommon necessaryQualification == some ⟨true, true⟩
#guard marketAccess officePhone .connection passesCommon necessaryQualification == some ⟨false, true⟩
#guard marketAccess officePhone .commissioning failsEssential necessaryQualification == some ⟨false, true⟩
#guard marketAccess earthStation .commissioning failsEssential necessaryQualification == some ⟨true, true⟩
#guard marketAccess earthStation .connection failsEssential necessaryQualification == some ⟨true, true⟩
#guard marketAccess earthStation .maintenance failsEssential necessaryQualification == some ⟨false, true⟩
#guard marketAccess earthStation .importation failsEssential necessaryQualification == some ⟨false, false⟩
#guard marketAccess earthStation .marketing failsEssential necessaryQualification == some ⟨false, false⟩
#guard marketAccess officePhone .maintenance failsCommon { necessaryQualification with publiclyAvailable := false }
  == some ⟨false, false⟩
#guard marketAccess officePhone .maintenance failsCommon { necessaryQualification with technicallyNeeded := false }
  == some ⟨false, false⟩
#guard marketAccess intercom .connection failsEssential necessaryQualification == none

-- Art. 3(a): a binding national satellite specification needs draft notice when TRIS
-- applies. Even a rule eligible for an exemption from notice must remain proportionate.
private def satelliteRule : Measure := { category := .technicalSpecification }
#guard !satelliteFallbackComplies satelliteRule true false
#guard satelliteFallbackComplies satelliteRule true true
#guard !satelliteFallbackComplies satelliteRule false true
#guard satelliteFallbackComplies { satelliteRule with art7Ground := some .courtJudgment } true false
#guard !satelliteFallbackComplies { satelliteRule with art7Ground := some .courtJudgment } false false

-- Art. 4: a new public interface with adequate access, published by the network operator
-- only. The literal English and the French/German publisher readings give different answers.
private def newPoint : InterfacePoint := ⟨true, true, true, false⟩
#guard newPoint.complies
#guard !newPoint.complies .publicNetworkUser
#guard !{ newPoint with accessibleToUsers := false }.complies
#guard !{ newPoint with publishedByOperator := false }.complies
#guard { newPoint with newPublicPoint := false, accessibleToUsers := false }.complies

-- Art. 5: publishing adopted specifications is insufficient when the Commission saw
-- them only after adoption. Art. 6: separate directorates inside the same commercial
-- authority are insufficient; ownership of the supplier (public or private) is immaterial.
#guard !Specification.complies ⟨true, true, false⟩
#guard !Specification.complies ⟨true, false, true⟩
#guard Specification.complies ⟨true, true, true⟩
#guard !Monitoring.sameCommercialAuthority.complies
#guard !Monitoring.unassigned.complies
#guard !(Monitoring.otherBody false).complies
#guard (Monitoring.otherBody true).complies

-- Art. 8 and Annexes II and III: the amended 1988 Directive is repealed. Read old
-- provisions using the table, preserving the earlier transposition deadline.
#guard preservedDeadline .directive88_301 == none
#guard preservedDeadline .directive94_46 == some ⟨1995, 8, 8⟩
#guard readOldReference ⟨2008, 7, 10⟩ .monitor == .beforeCodification
#guard readOldReference ⟨2008, 7, 11⟩ .monitor == .article 6
#guard readOldReference ⟨2026, 12, 12⟩ .satelliteDefinition == .article 1 "(2)"
#guard readOldReference ⟨2026, 12, 12⟩ .specificationPara1 == .noCurrentCounterpart
#guard readOldReference ⟨2026, 3, 25⟩ .yearEndReport == .article 7
#guard readOldReference ⟨2026, 3, 26⟩ .yearEndReport == .noCurrentCounterpart
#guard readOldReference ⟨2026, 12, 12⟩ .annexII == .noCurrentCounterpart
#guard readOldReference ⟨2026, 12, 12⟩ .addressees == .article 10

end EuLaw.Competition.TerminalEquipment.Tests
