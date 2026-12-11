import EuLawLean.Statistics.NACE

/-!
# Tests: Regulation (EC) No 1893/2006 (NACE)

The full Annex I in force (Rev. 2.1) checked as a hierarchy, code formatting, the section
letter shift between Rev. 2 and Rev. 2.1, national classifications, the dates of Art. 6a, Art. 8
and Delegated Regulation 2023/137, the scopes of the amended acts, and the two judgments.
-/

namespace EuLaw.Statistics.NACE.Tests

open EuLaw.Time EuLaw.Statistics.NACE

/-! ## Annex I (Rev. 2.1) as a hierarchy (Art. 2) -/

#guard hierarchyOk divisions21 groups21 classes21
#guard strictlyIncreasing divisions21 && strictlyIncreasing groups21 && strictlyIncreasing classes21
#guard zeroDigitPattern divisions21 groups21 && zeroDigitPattern groups21 classes21
#guard divisionTable21.map (·.code) == divisions21
#guard divisionTable21.all (fun e => sectionOf21 e.code == some e.sec)
#guard Section21.all.length == 22 && Section2.all.length == 21
-- A broken list fails: a class whose group is missing.
#guard !hierarchyOk divisions21 groups21 (classes21 ++ [9991])
#guard !strictlyIncreasing [111, 112, 112]

-- Sections by divisions, groups and classes (counted in the Annex).
def groupsOf (s : Section21) : Nat := (groups21.filter (fun n => sectionOf21 (n / 10) == some s)).length
def classesOf (s : Section21) : Nat := (classes21.filter (fun n => sectionOf21 (n / 100) == some s)).length
#guard Section21.A.divisions == [1, 2, 3] && groupsOf .A == 14 && classesOf .A == 39
#guard Section21.B.divisions == [5, 6, 7, 8, 9] && groupsOf .B == 10 && classesOf .B == 15
#guard Section21.C.divisions.length == 24 && groupsOf .C == 92 && classesOf .C == 232
#guard Section21.G.divisions == [46, 47] && groupsOf .G == 18 && classesOf .G == 83
#guard Section21.K.divisions == [61, 62, 63] && groupsOf .K == 8 && classesOf .K == 9
#guard Section21.V.divisions == [99] && groupsOf .V == 1 && classesOf .V == 1
#guard (Section21.all.map (·.divisions.length)).foldl (· + ·) 0 == 87

/-! ## Codes (Art. 2(1)) -/

#guard Code.parse "01.11" == some (.cls 1 1 1)
#guard Code.parse "77.1" == some (.group 77 1)
#guard Code.parse "99" == some (.division 99)
#guard Code.parse "7.11" == none
#guard Code.parse "A" == none
#guard (Code.cls 1 1 1).format == "01.11"
#guard (Code.ofGroupNum 990).format == "99.0"
#guard (Code.ofClassNum 9900).format == "99.00"
-- Every class and group of the Annex is printed and read back unchanged.
#guard classes21.all (fun n => Code.parse (Code.ofClassNum n).format == some (Code.ofClassNum n))
#guard groups21.all (fun n => Code.parse (Code.ofGroupNum n).format == some (Code.ofGroupNum n))
#guard (Code.cls 77 1 1).parent == some (.group 77 1)
#guard Code.above (.division 77) (.cls 77 1 1) && !Code.above (.division 78) (.cls 77 1 1)
-- Class 77.11 (car rental, C-486/21) is in section O of Rev. 2.1 (it was in N of Rev. 2).
#guard (Code.cls 77 1 1).inAnnex21 && (Code.cls 77 1 1).section21 == some .O
#guard sectionOf2 77 == some .N
-- C-133/23: classes 08.11 (section B) and 23.70 (section C) still exist.
#guard (Code.cls 8 1 1).inAnnex21 && (Code.cls 8 1 1).section21 == some .B
#guard (Code.cls 23 7 0).inAnnex21 && (Code.cls 23 7 0).section21 == some .C
-- Rev. 2 codes that are gone: class 62.01 and division 45.
#guard !(Code.cls 62 0 1).inAnnex21 && (Code.cls 62 1 0).inAnnex21
#guard !(Code.division 45).inAnnex21 && !(Code.cls 45 2 0).inAnnex21
-- Repair of motor vehicles is now group 95.3, in section T.
#guard (Code.group 95 3).inAnnex21 && (Code.group 95 3).section21 == some .T
#guard (classNames21.lookup 7711) == some "Rental and leasing of cars and light motor vehicles"
#guard classNames21.all (fun p => classes21.contains p.1)

/-! ## Arts. 1(2), 3 and the case law -/

#guard regulationGoverns .statistical && !regulationGoverns .publicProcurement
#guard concessionReferenceAllowed .cpv && !concessionReferenceAllowed .nace
#guard commissionRevision ⟨2007, 1, 1⟩ == .rev1_1
#guard commissionRevision ⟨2024, 7, 1⟩ == .rev2
#guard commissionRevision ⟨2025, 1, 1⟩ == .rev2_1
-- C-133/23: fillers obtained by crushing only (section B); surface-treated fillers (section C).
def fillers : StoneProcessing := ⟨false, true⟩
def treatedFillers : StoneProcessing := ⟨true, false⟩
#guard fillers.sectionOf == .B && treatedFillers.sectionOf == .C
#guard mineralogicalProcess 23 false && !mineralogicalProcess 8 true
-- Principal activity by value added (cents): 23.70 at 6 million beats 08.11 at 4 million.
#guard principalActivity [(811, 400000000), (2370, 600000000)] == some 2370
#guard principalActivity [(811, 500000000), (2370, 500000000)] == some 811
#guard principalActivity [] == none

/-! ## National classifications (Art. 4) -/

def identityLevel (xs : List Nat) : NationalLevel := xs.map (fun x => (x, x))
def mirror : NationalClassification :=
  { divisions := identityLevel divisions21, groups := identityLevel groups21,
    classes := identityLevel classes21, correspondenceTable := true }
#guard mirror.derived
#guard sameHeadings mirror.classes classes21
-- A national breakdown of class 01.11 into two national subclasses is still derived.
def split111 : NationalLevel := (11101, 111) :: (11102, 111) :: identityLevel (classes21.erase 111)
def splitting : NationalClassification := { mirror with classes := split111, extraLevels := 1 }
#guard splitting.derived && !sameHeadings splitting.classes classes21
-- Dropping class 99.00 breaks the exact breakdown; so does a heading outside NACE.
def dropping : NationalClassification := { mirror with classes := identityLevel (classes21.erase 9900) }
#guard !dropping.derived
def foreign : NationalClassification := { mirror with classes := (1, 4520) :: mirror.classes }
#guard !foreign.derived
-- Art. 4(3): no correspondence table, no conformity.
def noTable : NationalClassification := { mirror with correspondenceTable := false }
#guard !noTable.derived
#guard !(NationalDraft.mk true false).mayPublish && (NationalDraft.mk true true).mayPublish
-- Art. 4(3): draft received Monday 2 March 2026; two months end Saturday 2 May, so Monday 4 May.
#guard Date.ofDays (conformityCheckEnd [] ⟨2026, 3, 2⟩) == ⟨2026, 5, 4⟩
-- Art. 4(4): request received 2 March 2026; three months end Tuesday 2 June 2026.
#guard Date.ofDays (aggregationDecisionEnd [] ⟨2026, 3, 2⟩) == ⟨2026, 6, 2⟩
-- Art. 4(4): an authorised aggregation of classes 01.13 and 01.19, subdivided only as NACE.
#guard headingAllowed [[113, 119]] [113, 119] && !headingAllowed [] [113, 119]
#guard headingAllowed [] [111]
#guard aggregateSubdivisionOk [113, 119] [[113], [119]]
#guard !aggregateSubdivisionOk [113, 119] [[113, 119]]
#guard !aggregateSubdivisionOk [113, 119] [[113], [119], [111]]
#guard authorisationStands true true && !authorisationStands true false

/-! ## Arts. 5 to 7 -/

#guard CommissionTask.all.length == 4
#guard correspondenceDirections == [(.rev1_1, .rev2), (.rev2, .rev1_1)]
#guard Measure.annexAmendment.procedure == .delegated
#guard Measure.transitionMeasure.procedure == .regulatory
#guard updateJustified 1000000 400000 true && !updateJustified 400000 400000 true
#guard !updateJustified 1000000 400000 false
#guard delegationReportDue 0 == ⟨2023, 10, 26⟩ && extensionOppositionDeadline 0 == ⟨2024, 4, 26⟩
#guard delegationPeriodEnd 1 == ⟨2029, 7, 26⟩ && delegationReportDue 1 == ⟨2028, 10, 26⟩
#guard delegationPeriodOf ⟨2019, 7, 25⟩ == none
#guard delegationPeriodOf ⟨2024, 7, 25⟩ == some 0 && delegationPeriodOf ⟨2024, 7, 26⟩ == some 1
#guard delegatedActProcedureOk true true && !delegatedActProcedureOk false true
-- Art. 6a(6), hypothetical notification on 14 October 2022.
#guard objectionPeriodEnd ⟨2022, 10, 14⟩ false == ⟨2023, 1, 14⟩
#guard objectionPeriodEnd ⟨2022, 10, 14⟩ true == ⟨2023, 4, 14⟩
#guard mayEnterIntoForce ⟨2022, 10, 14⟩ ⟨2023, 1, 15⟩ false false false
#guard !mayEnterIntoForce ⟨2022, 10, 14⟩ ⟨2023, 1, 15⟩ true false false
#guard mayEnterIntoForce ⟨2022, 10, 14⟩ ⟨2022, 12, 1⟩ false false true
-- Art. 6a(3): revocation published 10 March 2026, effective 11 March or a later stated date.
#guard revocationEffective ⟨2026, 3, 10⟩ none == ⟨2026, 3, 11⟩
#guard revocationEffective ⟨2026, 3, 10⟩ (some ⟨2026, 6, 1⟩) == ⟨2026, 6, 1⟩
#guard revocationEffective ⟨2026, 3, 10⟩ (some ⟨2026, 3, 1⟩) == ⟨2026, 3, 11⟩
#guard councilPeriodMonths == 3

/-! ## Implementation dates (Arts. 8, 21; Delegated Regulation 2023/137) -/

#guard inForce == ⟨2007, 1, 19⟩ && appliesFrom == ⟨2008, 1, 1⟩
#guard reg2023_137InForce == ⟨2023, 2, 9⟩
def q (y m : Nat) (sent : Date) : Transmission := ⟨⟨y, m, 1⟩, sent, none⟩
-- Art. 8(2), (3): 2007 data in Rev. 1.1; 2008 data in Rev. 2, except short-term statistics.
#guard revisionFor .general (q 2007 10 ⟨2008, 2, 1⟩) == some .rev1_1
#guard revisionFor .general (q 2008 1 ⟨2008, 5, 1⟩) == some .rev2
#guard revisionFor .shortTerm (q 2008 12 ⟨2009, 1, 30⟩) == some .rev1_1
#guard revisionFor .shortTerm (q 2009 1 ⟨2009, 3, 2⟩) == some .rev2
-- Art. 8(4): national accounts and balance of payments follow their own acts.
#guard revisionFor .esaAnnexB (q 2012 1 ⟨2012, 6, 1⟩) == none
#guard revisionFor .balanceOfPayments (q 2020 1 ⟨2020, 6, 1⟩) == none
-- 2023/137 Art. 2(1): from reference periods in 2025 (balance of payments not derogated).
#guard revisionFor .general (q 2024 12 ⟨2025, 1, 30⟩) == some .rev2
#guard revisionFor .general (q 2025 1 ⟨2025, 3, 1⟩) == some .rev2_1
#guard revisionFor .balanceOfPayments (q 2025 1 ⟨2025, 6, 1⟩) == some .rev2_1
-- 2023/137 Art. 2(2): later dates.
#guard revisionFor .earningsStructure (q 2025 1 ⟨2026, 6, 1⟩) == some .rev2
#guard revisionFor .earningsStructure (q 2026 1 ⟨2027, 6, 1⟩) == some .rev2_1
#guard revisionFor .labourCostLevel (q 2027 1 ⟨2028, 6, 1⟩) == some .rev2
#guard revisionFor .labourCostLevel (q 2028 1 ⟨2029, 6, 1⟩) == some .rev2_1
#guard revisionFor .vocationalTraining (q 2025 1 ⟨2026, 6, 1⟩) == some .rev2
#guard revisionFor .vocationalTraining (q 2030 1 ⟨2031, 6, 1⟩) == some .rev2_1
#guard revisionFor .health (q 2030 1 ⟨2031, 6, 1⟩) == some .rev2
#guard revisionFor .health (q 2031 1 ⟨2032, 6, 1⟩) == some .rev2_1
#guard revisionFor .roadFreight (q 2026 1 ⟨2026, 5, 1⟩) == some .rev2_1
-- Point (l), second indent: data collection period.
#guard revisionFor .educationTraining (q 2027 9 ⟨2028, 6, 1⟩) == some .rev2
#guard revisionFor .educationTraining (q 2028 1 ⟨2029, 6, 1⟩) == some .rev2_1
-- Point (k): ESA 2010 Annex B by transmission date; before then the sectoral act decides.
#guard revisionFor .esaAnnexB (q 2028 1 ⟨2029, 8, 31⟩) == none
#guard revisionFor .esaAnnexB (q 2029 4 ⟨2029, 9, 30⟩) == some .rev2_1
-- Point (m), first indent: rebasing on 2025.
-- Short-term business statistics: Rev. 2 in 2025 and 2026 unless rebased on 2025.
#guard revisionFor .shortTerm (q 2025 6 ⟨2025, 8, 1⟩) == some .rev2
#guard revisionFor .shortTerm ⟨⟨2026, 1, 1⟩, ⟨2026, 3, 1⟩, some 2021⟩ == some .rev2
#guard revisionFor .shortTerm ⟨⟨2026, 1, 1⟩, ⟨2026, 3, 1⟩, some 2025⟩ == some .rev2_1
#guard revisionFor .ictInnovation (q 2025 12 ⟨2026, 1, 30⟩) == some .rev2
#guard revisionFor .ictInnovation (q 2026 1 ⟨2027, 1, 30⟩) == some .rev2_1
-- Art. 8(1): a register unit carries a class of the Annex in force.
#guard (RegisterUnit.mk (.cls 62 1 0)).classified
#guard !(RegisterUnit.mk (.group 62 1)).classified && !(RegisterUnit.mk (.cls 62 0 1)).classified

/-! ## Amended acts (Arts. 9 to 19, Annexes III to V) -/

#guard AmendedAct.reg48_2004.article == 17 && reg3037DeletedArticles == [3, 10, 12]
#guard AmendedAct.reg1172_98.relabelled && !AmendedAct.reg48_2004.relabelled
#guard (AmendedAct.reg3924_91.scope.map Scope2.divisionList) == some [5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33]
#guard (AmendedAct.reg530_1999.scope.map (·.coversDivision 84)) == some false
#guard (AmendedAct.reg450_2003.scope.map (·.coversDivision 84)) == some true
#guard (AmendedAct.reg1552_2005.scope.map (·.coversDivision 85)) == some false
#guard (AmendedAct.reg1552_2005.scope.map (·.coversDivision 93)) == some true
#guard (AmendedAct.reg808_2004.scope.map (·.coversDivision 95)) == some true
#guard (AmendedAct.reg808_2004.scope.map (·.coversDivision 94)) == some false
#guard (AmendedAct.reg808_2004.scope.map Scope2.sections21) == some [.C, .D, .E, .F, .G, .H, .I, .J, .K, .M, .N, .O, .S, .T]
#guard ictModuleCoversK false == false
#guard (AmendedAct.reg808_2004.scope.map (·.coversDivision 64)) == some false
#guard AmendedAct.reg530_1999.deleted == ["Art. 3(2)"] && AmendedAct.reg1552_2005.deleted == ["Art. 2(2)"]
-- Annex III: short-term statistics annexes.
#guard ((stsAnnexScope 'A').map (·.coversDivision 35)) == some true
#guard ((stsAnnexScope 'A').map (·.coversDivision 37)) == some false
#guard ((stsAnnexScope 'C').map Scope2.divisionList) == some [47]
#guard ((stsAnnexScope 'D').map (·.coversDivision 45)) == some true
#guard ((stsAnnexScope 'D').map (·.coversDivision 47)) == some false
-- Art. 16: labour cost index.
#guard lciBackData 2000 1 && lciBackData 2008 4 && !lciBackData 2009 1
#guard lciCovers .K false && !lciCovers .P false && lciCovers .P true && !lciCovers .A true

end EuLaw.Statistics.NACE.Tests
