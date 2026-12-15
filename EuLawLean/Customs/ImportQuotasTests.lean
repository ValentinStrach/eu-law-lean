import EuLawLean.Customs.ImportQuotas

/-!
# Tests for Regulation (EU) 2020/2170: Union tariff rate quotas and other import quotas

Concrete cases: the territorial scope of Art. 1 with its excluded parts, the Northern Ireland
route, the Annex code lists, the delegation dates of Art. 1b and the dates of Art. 2.
-/

namespace EuLaw.Customs.ImportQuotas

open EuLaw.Time EuLaw.Institutions EuLaw.Institutions.OfficialJournal

-- Art. 1: release in a listed territory is eligible; excluded parts are not.
#guard territoryEligible .belgium false == true
#guard territoryEligible .poland true == true
#guard territoryEligible .denmark true == false
#guard territoryEligible .germany true == false
#guard territoryEligible .france true == false
#guard territoryEligible .spain true == false
#guard territoryEligible .italy true == false
#guard allStates.length == 27

-- Art. 1, second subparagraph: the Northern Ireland route needs every condition.
#guard niEligible ⟨true, true, true, true, true⟩ == true
#guard niEligible ⟨false, true, true, true, true⟩ == false
#guard niEligible ⟨true, false, true, true, true⟩ == false
#guard niEligible ⟨true, true, true, false, true⟩ == false
#guard unionQuotaEligible true false == true
#guard unionQuotaEligible false true == true
#guard unionQuotaEligible false false == false

-- Annex: membership of the category code lists.
#guard inCategory .cat7 "72085120" == true
#guard inCategory .cat9 "72209080" == true
#guard inCategory .cat13 "72142000" == true
#guard inCategory .cat17 "72163390" == true
#guard inCategory .cat25A "73051200" == true
#guard inCategory .cat28 "72179090" == true
#guard inCategory .cat7 "73051100" == false
#guard inCategory .cat9 "72085120" == false
#guard inCategory .cat28 "72149910" == false
#guard annexCodes.contains "72196410" == false

-- Art. 1a: adding a category needs the demonstrated need and the routing conditions.
#guard mayAddCategory ⟨true, true, true, true⟩ == true
#guard mayAddCategory ⟨true, true, true, false⟩ == false
#guard mayAddCategory ⟨true, true, false, true⟩ == false
#guard mayAddCategory ⟨false, true, true, true⟩ == false

-- Art. 1b: the delegation figures.
#guard delegationPeriodEnd == ⟨2028, 7, 1⟩
#guard reportDeadline == ⟨2027, 10, 1⟩
#guard oppositionDeadline == ⟨2028, 4, 1⟩
#guard tacitExtension false == true
#guard tacitExtension true == false
#guard delegatedActEnters false == true
#guard delegatedActEnters true == false
#guard objectionMaxMonths == 4

-- Art. 2: entry into force on 22 December 2020, application from 1 January 2021.
#guard entryDate == ⟨2020, 12, 22⟩
#guard appliesFrom == ⟨2021, 1, 1⟩
#guard (revocationEffective ⟨2028, 2, 20⟩).toDays == (⟨2028, 2, 21⟩ : Date).toDays

end EuLaw.Customs.ImportQuotas
