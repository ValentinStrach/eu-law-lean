import EuLawLean.Social.WorkEquipment2009

/-!
# Directive 2009/104/EC: tests

Worked cases for `WorkEquipment2009.lean`.
-/

namespace EuLaw.Social.WorkEquipment2009Tests

open EuLaw.Time EuLaw.Social.WorkEquipment2009

#guard definedTerms.length == 4
#guard riskAction true == "use as provided"
#guard riskAction false == "minimise the risks"
#guard firstCutoff.addMonths 48 == firstDeadline
#guard firstDeadline < secondDeadline
#guard onOldRegime ⟨1992, 12, 31⟩
#guard !onOldRegime ⟨1993, 1, 1⟩
#guard secondDeadline < (⟨2009, 10, 3⟩ : Date)
#guard inspectionKinds.length == 4
#guard exceptionalCircumstances.length == 4
#guard specificRiskMeasures.length == 2
#guard trainingIsSpecific .designatedWorker
#guard !trainingIsSpecific .user
#guard referencedArticles.length == 3
#guard amendmentBasis .council != amendmentBasis .technical
#guard technicalGrounds.length == 2
#guard addresseeOfCommunication == "the Commission"
#guard repealedDirective == "89/655/EEC"
#guard annexParts.length == 2
#guard publication == (⟨2009, 10, 3⟩ : Date)
#guard entryOn publication == (⟨2009, 10, 23⟩ : Date)
#guard (entryOn publication).toDays == publication.toDays + 20
#guard addressee == "Member States"

end EuLaw.Social.WorkEquipment2009Tests
