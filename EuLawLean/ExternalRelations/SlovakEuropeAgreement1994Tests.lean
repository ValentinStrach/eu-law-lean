import EuLawLean.ExternalRelations.SlovakEuropeAgreement1994

/-!
# Regulation (EC) No 3297/94: tests

Worked cases for `SlovakEuropeAgreement1994.lean`.
-/

namespace EuLaw.ExternalRelations.SlovakEuropeAgreement1994Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments
  EuLaw.ExternalRelations.SlovakEuropeAgreement1994

#guard infoWindow == 5
#guard referralWindow == 10
#guard councilWindow == 20
#guard consultationDays == 30
#guard councilMonths == 2
#guard addWorkingDays [] (⟨1994, 1, 3⟩ : Date).toDays 5 == (⟨1994, 1, 10⟩ : Date).toDays
#guard addWorkingDays [] (⟨1994, 1, 3⟩ : Date).toDays 10 == (⟨1994, 1, 17⟩ : Date).toDays
#guard addWorkingDays [] (⟨1994, 1, 3⟩ : Date).toDays 20 == (⟨1994, 1, 31⟩ : Date).toDays
#guard periodEndDate [] sampleNotification (.days 30) == (⟨1994, 2, 2⟩ : Date)
#guard addWorkingDays [] (⟨1994, 2, 2⟩ : Date).toDays 10 == (⟨1994, 2, 16⟩ : Date).toDays
#guard sampleNotification.addMonths 2 == (⟨1994, 3, 3⟩ : Date)
#guard referredParagraphs.length == 3
#guard cmoProcedureArticle == 23
#guard associationCouncilBasis.length == 2
#guard competitionArticle == 64
#guard antiDumpingParagraphs.length == 3
#guard protocol1Excluded
#guard agriculturalBases.length == 3
#guard treatySafeguards.length == 2
#guard publication == (⟨1994, 12, 30⟩ : Date)
#guard entryOn publication == (⟨1994, 12, 31⟩ : Date)
#guard entryOn publication < applicationDate

end EuLaw.ExternalRelations.SlovakEuropeAgreement1994Tests
