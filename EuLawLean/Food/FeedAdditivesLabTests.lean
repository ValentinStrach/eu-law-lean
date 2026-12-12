import EuLawLean.Food.FeedAdditivesLab

/-!
# Tests for Regulation (EC) No 378/2005 (reference laboratory for feed additives)

Realistic cases for Arts. 2 to 14 and Annexes I, III and IV. Dates are illustrative; holidays
are left empty unless stated, so only weekends move the end of a period.
-/

namespace EuLaw.Food.FeedAdditivesLabTests

open EuLaw.Time EuLaw.Food.FeedAdditivesLab

-- Art. 14: published 5 March 2005, in force 25 March 2005. Art. 6(3): first list 5 February 2026.
#guard entryIntoForce == ⟨2005, 3, 25⟩
#guard !listInEffect ⟨2026, 2, 4⟩ && listInEffect ⟨2026, 2, 5⟩

-- Art. 2: only testing and validation involve laboratory work; only validation an intercomparison.
#guard !MethodWork.evaluation.laboratoryWork && MethodWork.testing.laboratoryWork
#guard MethodWork.validation.intercomparison && !MethodWork.testing.intercomparison

-- Fixtures: a new coccidiostat, a probiotic, a new use, a renewal and a change of terms.
def coccidiostat : Application :=
  ⟨.newAdditive, .coccidiostats, false, false, true, false, false, false, false, false⟩
def probiotic : Application :=
  ⟨.newAdditive, .zootechnical, true, false, false, true, false, false, false, false⟩
def newUseCovered : Application :=
  ⟨.newUse, .nutritional, false, false, false, false, true, false, true, false⟩
def newUseNewMethod : Application :=
  ⟨.newUse, .nutritional, false, false, false, false, true, false, false, false⟩
def renewalOldForm : Application :=
  ⟨.renewal, .technological, false, false, false, false, false, false, false, false⟩
def renewalReopened : Application :=
  ⟨.renewal, .technological, false, false, false, false, true, false, true, true⟩
def changeRequested : Application :=
  ⟨.modification, .sensory, false, false, false, false, true, true, true, false⟩

-- Art. 3(1): three samples for a new additive; standards for a coccidiostat; strain for a probiotic.
#guard samplesDue coccidiostat == 3 && referenceStandardsRequired coccidiostat
#guard !referenceStandardsRequired probiotic && strainAccessRequired probiotic

-- Art. 3(4)(a): no samples for a new use when samples were sent for the other use.
#guard samplesDue newUseCovered == 0 && samplesDue newUseNewMethod == 0
-- Art. 3(4)(c): renewal where the samples held are not in market form needs samples.
#guard samplesDue renewalOldForm == 3
-- Art. 3(4), opening words, with Art. 3(3): a CRL request overrides the exemption.
#guard samplesDue changeRequested == 3

-- Art. 3(2): samples must come with the fee statement.
#guard consignmentComplete coccidiostat 3 true && !consignmentComplete coccidiostat 3 false
#guard !consignmentComplete coccidiostat 2 true && consignmentComplete newUseCovered 0 false
-- Art. 3(1), last subparagraph: flavouring group samples must cover every compound.
#guard flavouringGroupSamplesOk true true && !flavouringGroupSamplesOk true false && flavouringGroupSamplesOk false false

-- Art. 5(4): a new use within an evaluated method needs no report; the last subparagraph
-- reopens it and triggers Art. 4(4).
#guard !reportRequired newUseCovered && reportRequired newUseNewMethod
#guard reportRequired renewalReopened && additionalFeeProcedure renewalReopened

-- Annex IV: EUR 6 000 for a new additive, EUR 0 and EUR 4 000 for a new use (in cents).
#guard annexFee coccidiostat == some 600000
#guard annexFee newUseCovered == some 0 && annexFee newUseNewMethod == some 400000
-- Annex IV, point 5: a renewal with neither exemption costs EUR 6 000.
#guard annexFee renewalOldForm == some 600000
-- Annex IV, point 4: change with new samples requested but method evaluated: no listed rate.
#guard annexFee changeRequested == none
#guard componentFee false true == 200000

-- Annex IV, point 3: a group of five preservatives with two multi-analyte methods.
def preservatives : Group := ⟨.sameGroup, .technological, 5, 5, 2, true, true, true⟩
#guard preservatives.eligible && groupFee preservatives == 1800000
-- Annex IV: a group of 20 chemically defined flavourings with 12 samples and one method.
def flavourings : Group := ⟨.chemicallyDefinedFlavourings, .sensory, 20, 12, 1, true, true, false⟩
#guard flavourings.eligible && groupFee flavourings == 2800000
-- Annex IV: zootechnical additives and single-analyte methods are excluded.
def enzymes : Group := ⟨.sameGroup, .zootechnical, 3, 3, 1, true, true, true⟩
#guard !enzymes.eligible && !({ preservatives with multiAnalyte := false } : Group).eligible

-- Art. 4(3): one adaptation per calendar year.
#guard adaptationAllowed [2024, 2025] 2026 && !adaptationAllowed [2024, 2026] 2026

-- Art. 4(4): communication received Friday 11 December 2026; day 15 is Saturday 26 December,
-- so the period ends Monday 28 December. Art. 10(1) gives the same day.
#guard disagreementDeadline [] ⟨2026, 12, 11⟩ == (⟨2026, 12, 28⟩ : Date).toDays
#guard disagreementTimely [] ⟨2026, 12, 11⟩ ⟨2026, 12, 28⟩ && !disagreementTimely [] ⟨2026, 12, 11⟩ ⟨2026, 12, 29⟩
#guard agreementDeadline [] ⟨2026, 12, 11⟩ == (⟨2026, 12, 28⟩ : Date).toDays

-- Art. 5(1): valid application 2 March 2026, fee paid 10 March: report due 10 June 2026,
-- or 10 July 2026 if very complex.
def ordinary : ReportTiming := ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 10⟩, false, false, false, 0, 0⟩
def complex : ReportTiming := { ordinary with veryComplex := true }
#guard ordinary.start == ⟨2026, 3, 10⟩
#guard reportDeadline [] ordinary == (⟨2026, 6, 10⟩ : Date).toDays
#guard reportDeadline [] complex == (⟨2026, 7, 10⟩ : Date).toDays
-- EFSA's own deadline (Art. 8(1) of Regulation 1831/2003): 2 September 2026.
#guard efsaCap [] ordinary == (⟨2026, 9, 2⟩ : Date).toDays

-- Art. 5(1), third subparagraph: extension to 31 July 2026 with EFSA's agreement only.
def agreedEnd : Nat := (⟨2026, 7, 31⟩ : Date).toDays
def extended : ReportTiming := ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 10⟩, false, true, true, agreedEnd, 0⟩
def refused : ReportTiming := { extended with efsaAgrees := false }
#guard reportDeadline [] extended == agreedEnd
#guard reportDeadline [] refused == (⟨2026, 6, 10⟩ : Date).toDays

-- Art. 5(1), fourth subparagraph: application valid 5 January 2026, fee paid 1 June 2026; the
-- three months would end 1 September, but EFSA's deadline of 6 July 2026 caps it.
def latePayer : ReportTiming := ⟨⟨2026, 1, 5⟩, ⟨2026, 6, 1⟩, false, false, false, 0, 0⟩
#guard baseDeadline [] latePayer.start false == (⟨2026, 9, 1⟩ : Date).toDays
#guard reportDeadline [] latePayer == (⟨2026, 7, 6⟩ : Date).toDays

-- Art. 5(2): point (aa) only after a disagreement on additional fees.
#guard (reportElements true).length == 4 && (reportElements false).length == 3

-- Art. 5(3): EFSA may ask for an amendment where its conditions differ; a Member State may not.
#guard amendable .authority true false && !amendable .memberState true true && !amendable .commission false false

-- Art. 6(1): the consortium assists with points 2.2, 2.4 and 3 only.
#guard CrlTask.all.filter consortiumAssists == [.p2_2, .p2_4, .p3]

-- Annex I: an accredited designated laboratory qualifies; one in the process of accreditation
-- too; an undesignated one does not.
def nrl : LabProfile := ⟨true, true, true, true, true, true, true, true, false⟩
#guard nrl.meetsAnnexI
#guard ({ nrl with accredited := false, accreditationInProgress := true } : LabProfile).meetsAnnexI
#guard !({ nrl with designated := false } : LabProfile).meetsAnnexI
#guard !({ nrl with accredited := false } : LabProfile).meetsAnnexI

-- Art. 6(2): designations and a withdrawal update the published list.
#guard listAfter [1, 2] [(true, 3), (true, 2), (false, 1)] == [2, 3]

-- Arts. 7(3) and 9(1): initial report received Friday 4 December 2026, comments by Thursday
-- 24 December 2026.
#guard commentsDeadline9 [] ⟨2026, 12, 4⟩ == (⟨2026, 12, 24⟩ : Date).toDays
-- With 24 December as a holiday of the laboratory, the period ends Monday 28 December.
#guard commentsDeadline7 [⟨2026, 12, 24⟩, ⟨2026, 12, 25⟩] ⟨2026, 12, 4⟩ == (⟨2026, 12, 28⟩ : Date).toDays

-- Art. 8: duty (d) only on request.
#guard rapporteurDuties false == [.initialReport, .revisedReport, .submitToCrl]
#guard (rapporteurDuties true).length == 4
-- Art. 8(c): a revised report sent 1 June 2026 reaches the CRL before the 10 June deadline.
#guard revisedInTime [] ordinary ⟨2026, 6, 1⟩ && !revisedInTime [] ordinary ⟨2026, 6, 10⟩

-- Art. 10(2): results available Friday 11 December 2026; day 30 is Sunday 10 January 2027, so
-- the addendum is due Monday 11 January 2027.
#guard addendumDeadline [] ⟨2026, 12, 11⟩ == (⟨2027, 1, 11⟩ : Date).toDays
#guard specialFeeDocument false true && !specialFeeDocument false false

-- Arts. 11 and 12: the annual report goes to the Commission; guidance for applicants or NRLs.
#guard annualReportRecipient == .commission
#guard GuidanceTopic.testing.forApplicants && !GuidanceTopic.nationalLaboratories.forApplicants

end EuLaw.Food.FeedAdditivesLabTests
