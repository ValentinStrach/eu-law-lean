import EuLawLean.ExternalRelations.HungaryEuropeAgreement1999

/-!
# Regulation (EC) No 1569/1999: tests

Worked cases for `HungaryEuropeAgreement1999.lean`.
-/

namespace EuLaw.ExternalRelations.HungaryEuropeAgreement1999Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments
  EuLaw.ExternalRelations.HungaryEuropeAgreement1999

#guard infoWindow == 5
#guard referralWindow == 10
#guard councilWindow == 20
#guard consultationDays == 30
#guard councilMonths == 2
#guard addWorkingDays [] (⟨2000, 1, 3⟩ : Date).toDays 5 == (⟨2000, 1, 10⟩ : Date).toDays
#guard addWorkingDays [] (⟨2000, 1, 3⟩ : Date).toDays 10 == (⟨2000, 1, 17⟩ : Date).toDays
#guard periodEndDate [] sampleNotification (.days 30) == (⟨2000, 2, 2⟩ : Date)
#guard sampleNotification.addMonths 2 == (⟨2000, 3, 3⟩ : Date)
#guard cmoProcedureArticle == 23
#guard customsCodeCommitteeArticle == 247
#guard associationCouncilBasis.length == 2
#guard competitionArticle == 65
#guard agriculturalBases.length == 2
#guard treatySafeguards.length == 2
#guard publication == (⟨1999, 7, 20⟩ : Date)
#guard entryOn publication == (⟨1999, 7, 21⟩ : Date)
#guard applicationDate < entryOn publication

end EuLaw.ExternalRelations.HungaryEuropeAgreement1999Tests
