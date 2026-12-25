import EuLawLean.IP.PlantVarietySubstance
import EuLawLean.IP.PlantVarietyOffice
import EuLawLean.IP.PlantVarietyProcedure

/-!
# Concrete cases for Regulation 2100/94: property, licences, claims, the Office and its procedure
-/

namespace EuLaw.IP.PlantVarietyOfficeTests

open EuLaw.Time
open EuLaw.IP.PlantVariety

/-! ## General rules, property, licences and claims -/

-- Arts. 1 and 3.
#guard ProtectionSystem.available .nationalRight
#guard !ProtectionSystem.available .otherCommunityRight
-- Art. 5: a genotype grouping with genetic variation is a variety.
#guard Grouping.isVariety ⟨true, true, true, true, true, true⟩
#guard isVarietyConstituent false true
-- Art. 7(2)(b): a successful application counts from its filing.
#guard OtherVariety.commonKnowledge
  { applicationFiled := some ⟨2025, 3, 1⟩, applicationSucceeded := true } ⟨2026, 1, 1⟩
-- Art. 7(1): not distinguishable from a registered variety.
#guard !isDistinct ⟨2026, 1, 1⟩ [({ protectedOrRegistered := some ⟨2020, 1, 1⟩ }, false)]
-- Art. 10(2): the group exemption is not for cooperatives.
#guard (DisposalKind.groupCompanies true false false).excluded
#guard !(DisposalKind.groupCompanies true false true).excluded
-- Art. 11(5).
#guard mayClaimAlone [1, 2] [(2, 1)] 1
#guard !mayClaimAlone [1, 2] [] 1
-- Art. 17: a trade mark is fine if the denomination stays recognisable.
#guard DenominationUse.correct
  { constituents := true, denominationUsed := true, written := true, tradeMarkAssociated := true }
#guard !DenominationUse.correct
  { constituents := false, denominationUsed := false, informationDue := true }
-- Art. 18(2): an older trade mark of a third party.
#guard mayHamperDenomination false ⟨2010, 1, 1⟩ ⟨2020, 1, 1⟩
-- Art. 22: holder's own State first, then the representative, then the Office (here 49).
#guard propertyLaw [⟨[33, 34]⟩] (some ⟨[32]⟩) 49 == 33
#guard propertyLaw [⟨[]⟩] none 49 == 49
-- Art. 23(2).
#guard !Assignment.valid ⟨true, true, false, false⟩
#guard Assignment.valid ⟨true, false, false, true⟩
-- Art. 25: only the first bankruptcy.
#guard !(PropertyMeasure.bankruptcy 32 33).possible
-- Art. 28.
#guard jointShare 900 (some (1, 3)) == some 300
-- Art. 29(4): a request after eleven months is too early.
#guard !licenceReviewAdmissible ⟨2026, 1, 15⟩ ⟨2026, 12, 15⟩ none true
#guard licenceReviewAdmissible ⟨2026, 1, 15⟩ ⟨2027, 1, 15⟩ none true
-- Art. 94(2): slight negligence, damage 1 000, advantage 400, reduction 900.
#guard furtherDamages (.slightNegligence 900) 1000 400 == 400
#guard furtherDamages .none 1000 400 == 0
-- Art. 98(3): five years from Friday 4 December 2020 end on Thursday 4 December 2025.
#guard entitlementClaimInTime [] ⟨2020, 12, 4⟩ ⟨2025, 12, 4⟩ false
#guard !entitlementClaimInTime [] ⟨2020, 12, 4⟩ ⟨2025, 12, 5⟩ false
-- Art. 101(2): a defendant from outside (1) with an establishment in 33; otherwise the plaintiff.
#guard generalForum [32, 33, 49] ⟨some 1, some 33⟩ ⟨some 32, none⟩ 49 == 33
#guard generalForum [32, 33, 49] ⟨some 1, none⟩ ⟨some 32, none⟩ 49 == 32
-- Art. 106.
#guard stayEffect true true true == .mustWait
#guard stayEffect false true true == .mayStay
-- Art. 116(4), fourth indent: seven years of commercialisation reduce the term by five.
#guard derogationTermEndYear 1996 false [7, 2] == 2016

/-! ## The Office -/

section
open Office

-- Art. 38(2): three years, unless the membership ends before.
#guard chairTermEnd ⟨2024, 3, 1⟩ none none == ⟨2027, 3, 1⟩
#guard chairTermEnd ⟨2024, 3, 1⟩ (some ⟨2025, 6, 30⟩) none == ⟨2025, 6, 30⟩
-- Art. 43(2).
#guard presidentTermOk ⟨2026, 1, 1⟩ ⟨2031, 1, 1⟩
#guard !presidentTermOk ⟨2026, 1, 1⟩ ⟨2031, 1, 2⟩
-- Art. 46.
#guard boardSizeOk 5 true
#guard !boardSizeOk 5 false
-- Art. 48.
#guard objectionAdmissible { suspectedPartiality := true } false false
#guard !objectionAdmissible { suspectedPartiality := true } true false
#guard decidingBoard [1, 2, 3] 2 9 == [1, 9, 3]
-- Art. 33a(2).
#guard accessArrangementsDue == ⟨2004, 4, 1⟩
-- Art. 113(3)(b).
#guard runningInEnd false == ⟨1999, 12, 31⟩
#guard runningInEnd true == ⟨2000, 12, 31⟩
end

/-! ## Procedure -/

section
open Procedure

/-- A complete application filed directly on Tuesday 6 January 2026. -/
def app : Application := { filed := ⟨2026, 1, 6⟩, elements := ApplicationElement.all }

#guard app.dateOfApplication [] == some ⟨2026, 1, 6⟩
#guard formalExamination [] app true true == .inOrder
#guard formalExamination [] { app with denominationProposed := false } true true
  == .opportunityToCorrect
#guard formalExamination [] { app with elements := [.requestForGrant] } true false
  == .informationPublished
-- Art. 49(1): no information, but the application reached the Office within one month.
#guard filingEffective [] ⟨2026, 1, 6⟩ (.subOfficeOrAgency none (some ⟨2026, 2, 6⟩))
#guard !filingEffective [] ⟨2026, 1, 6⟩ (.subOfficeOrAgency none (some ⟨2026, 2, 10⟩))
-- Art. 52(1).
#guard ranking ⟨2026, 1, 6⟩ ⟨2026, 1, 6⟩ (some .gt) == .gt
-- Art. 55(5): two years from Tuesday 6 January 2026.
#guard materialEnd [] ⟨2026, 1, 6⟩ none == (⟨2028, 1, 6⟩ : Date).toDays
-- Art. 59(4)(b): three months from the publication on 16 February 2026 (Saturday 16 May, so
-- Monday 18 May).
#guard objectionAdmissible [] .denomination true ⟨2026, 5, 18⟩ ⟨2026, 1, 6⟩ none ⟨2026, 2, 16⟩
#guard !objectionAdmissible [] .denomination true ⟨2026, 5, 19⟩ ⟨2026, 1, 6⟩ none ⟨2026, 2, 16⟩
-- Art. 60: the objector takes the date of the refused application.
#guard objectorDate [] ⟨2026, 1, 6⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ true true == ⟨2026, 1, 6⟩
#guard objectorDate [] ⟨2026, 1, 6⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ true true == ⟨2027, 4, 2⟩

/-- A file ready for grant (Art. 62). -/
def file : FileState := { substantive := ⟨true, true, true, true, true⟩, dus := true }

#guard file.mustGrant
#guard { file with dus := false }.mustRefuse
#guard { file with materialNotSubmitted := true, nonSubmissionAccepted := true }.mustGrant
#guard !{ file with objectionFounded := true }.mustGrant
-- Art. 66(1): prior right and final judgment.
#guard mustAmendDenomination { priorRight := true } false true
#guard mustAmendDenomination { priorRight := true, misleading := true } false false
-- Art. 72.
#guard boardDecision true true true == .remit
-- Art. 73(5): two months from Monday 2 March 2026 end on Saturday 2 May, so Monday 4 May.
#guard actionAdmissible [] [.misuseOfPower] true true ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩
#guard !actionAdmissible [] [.misuseOfPower] true true ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩

/-- A request for restitutio in time (Art. 80). -/
def rest : Restitutio :=
  { allDueCare := true, directLoss := true, missedLimit := ⟨2025, 6, 2⟩,
    causeRemoved := ⟨2026, 4, 1⟩, filed := ⟨2026, 5, 20⟩, actCompleted := ⟨2026, 5, 20⟩,
    reasoned := true }

#guard rest.granted []
-- Within two months of the removal of the cause, but more than one year after the limit.
#guard !{ rest with missedLimit := ⟨2025, 5, 5⟩ }.granted []
-- Art. 84: a fee due in 2020; a request of 1 June 2024 meets the ceiling of 2026.
#guard feeClaimEnd 2020 == ⟨2024, 12, 31⟩
#guard feeClaimEndInterrupted 2020 ⟨2024, 6, 1⟩ none == ⟨2026, 12, 31⟩
#guard feeClaimEndInterrupted 2020 ⟨2021, 6, 1⟩ none == ⟨2025, 6, 1⟩
#guard feeClaimEndInterrupted 2020 ⟨2024, 6, 1⟩ (some ⟨2029, 2, 1⟩) == ⟨2030, 2, 1⟩
-- Art. 87(2)(h).
#guard mayEnterIdentification true false true
#guard !mayEnterIdentification true false false
-- Art. 88.
#guard Inspectable.isOpen false .registers
#guard !Inspectable.isOpen true (.components true)
-- Art. 89.
#guard publicationInTime ⟨2026, 2, 15⟩ ⟨2026, 4, 15⟩
end

end EuLaw.IP.PlantVarietyOfficeTests
