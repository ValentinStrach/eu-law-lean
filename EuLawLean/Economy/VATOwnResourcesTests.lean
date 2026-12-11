import EuLawLean.Economy.VATOwnResources

/-!
# VAT-based own resource (Regulation (EEC, Euratom) No 1553/89): tests

Worked cases for `VATOwnResources.lean`, checked against the consolidated text
01989R1553-20210101 and, for the time bar applied by analogy, C-276/97. Amounts in euro cents,
rates in millionths. The rates and the call rate below are hypothetical figures.
-/

namespace EuLaw.Economy.VATOwnResourcesTests

open EuLaw.Time EuLaw.Economy.VATOwnResources

/-! ## Arts. 3 and 4: the base -/

-- Net VAT receipts of EUR 10 billion, frozen 2016 rate 15.1234 %, no correction.
def receipts : Nat := 1000000000000
def rate : Nat := 151234

#guard base receipts Corrections.none rate == 6612269727706
#guard base receipts Corrections.none 1000000 == receipts

-- Art. 3(2)(b): EUR 1 million of revenue on transactions with Monaco (a place of Art. 7 of
-- Directive 2006/112) is deducted only if the transfer is proved.
def monacoProved : Corrections := ⟨0, 100000000, true, 0⟩
def monacoUnproved : Corrections := ⟨0, 100000000, false, 0⟩
#guard correctedReceipts receipts monacoProved == 999900000000
#guard correctedReceipts receipts monacoUnproved == 1000000000000

-- Art. 3(2)(a), (c): a negative territorial adjustment and an infringement correction.
def mixed : Corrections := ⟨-50000000, 0, false, 20000000⟩
#guard correctedReceipts receipts mixed == 999970000000

-- A negative corrected total gives a zero base.
#guard base 10 ⟨-100, 0, false, 0⟩ rate == 0

-- Art. 3(3): call rate 0.3 % (hypothetical value) applied to the base.
#guard ownResource (base receipts Corrections.none rate) 3000 == 19836809183

-- Art. 4(5)-(7): a rate under notification is provisional until resolved.
def underNotification : WeightedRate := ⟨151234, true, true⟩
#guard underNotification.status == .provisional
#guard (WeightedRate.resolve 151500).status == .definitive
#guard (⟨151234, false, false⟩ : WeightedRate).status == .provisional

-- Art. 4(8): definitive rate 15.15 % instead of provisional 15.1234 %: lower base, the
-- Member State is credited in the yearly balance from 2021; nothing for 2020.
#guard yearlyBalance 2022 receipts Corrections.none 3000 151234 151500 < 0
#guard yearlyBalance 2020 receipts Corrections.none 3000 151234 151500 == 0
#guard yearlyBalance 2022 receipts Corrections.none 3000 151500 151234 > 0

/-! ## Arts. 7 and 8: deadlines -/

-- Art. 7(1): the statement for 2025 is due by 31 July 2026.
#guard statementDeadline 2025 == ⟨2026, 7, 31⟩

def admissibleReq : ExtensionRequest := ⟨true, true, true⟩
def oralReq : ExtensionRequest := ⟨true, false, true⟩

-- Art. 7(5): single extension of at most two months: 30 September, even if three are granted.
#guard extendedDeadline 2025 (some admissibleReq) 2 == ⟨2026, 9, 30⟩
#guard extendedDeadline 2025 (some admissibleReq) 3 == ⟨2026, 9, 30⟩
#guard extendedDeadline 2025 (some admissibleReq) 1 == ⟨2026, 8, 31⟩
-- Art. 7(4): an oral request does not extend the deadline.
#guard extendedDeadline 2025 (some oralReq) 2 == ⟨2026, 7, 31⟩

def stmt : Statement :=
  ⟨.FR, 2025, receipts, Corrections.none, ⟨151234, true, false⟩, true, true⟩
def stmtIncomplete : Statement := { stmt with allInspectionData := false }

#guard stmt.base == 6612269727706
#guard statementCompliant stmt ⟨2026, 7, 31⟩ none 0
#guard !statementCompliant stmt ⟨2026, 8, 1⟩ none 0
#guard statementCompliant stmt ⟨2026, 9, 15⟩ (some admissibleReq) 2
#guard !statementCompliant stmtIncomplete ⟨2026, 7, 1⟩ none 0

-- Art. 8: the estimate for 2027 is due by 15 April 2026.
#guard estimateDeadline 2027 == ⟨2026, 4, 15⟩

/-! ## Art. 9: corrections -/

#guard correctionRoute true == .agreement
#guard correctionRoute false == .commissionLetter

-- Art. 9(2): statement for 2020, bar on 31 July 2024.
#guard correctionBar 2020 == ⟨2024, 7, 31⟩
#guard correctionAllowed 2020 ⟨2024, 7, 31⟩ none
#guard !correctionAllowed 2020 ⟨2024, 8, 1⟩ none
#guard !correctionAllowed 2020 ⟨2025, 3, 1⟩ none
-- A point notified by the Commission in May 2024 keeps the correction open.
#guard correctionAllowed 2020 ⟨2026, 11, 30⟩ (some ⟨2024, 5, 10⟩)
-- A notification after the bar does not revive it.
#guard !correctionAllowed 2020 ⟨2026, 11, 30⟩ (some ⟨2024, 9, 1⟩)

-- C-276/97, paras. 67 to 69: action brought on 30 July 1997, own resources recoverable only
-- from the 1993 budgetary year.
#guard firstRecoverableYear ⟨1997, 7, 30⟩ == 1993
#guard correctionAllowed 1993 ⟨1997, 7, 30⟩ none
#guard !correctionAllowed 1992 ⟨1997, 7, 30⟩ none
-- One week later the 1993 year would have been barred as well.
#guard firstRecoverableYear ⟨1997, 8, 6⟩ == 1994

-- Art. 9(1a): letter received on Wednesday 15 April 2026: request by 15 June 2026 (Monday).
#guard reviewRequestDeadline [] ⟨2026, 4, 15⟩ == (⟨2026, 6, 15⟩ : Date).toDays
#guard reviewRequestTimely [] ⟨2026, 4, 15⟩ ⟨2026, 6, 15⟩
#guard !reviewRequestTimely [] ⟨2026, 4, 15⟩ ⟨2026, 6, 16⟩
-- Request received on 15 June 2026: decision by 15 September 2026 (Tuesday).
#guard reviewDecisionDeadline [] ⟨2026, 6, 15⟩ == (⟨2026, 9, 15⟩ : Date).toDays
-- Letter received on Saturday 30 May 2026: two months end on Thursday 30 July 2026.
#guard reviewRequestDeadline [] ⟨2026, 5, 30⟩ == (⟨2026, 7, 30⟩ : Date).toDays

-- Art. 9(1a): EUR 2 million claimed by letter; payable during review; EUR 1.5 million after a
-- partial review decision.
#guard amountToMakeAvailable 200000000 .pending true == 200000000
#guard amountToMakeAvailable 200000000 (.decided 150000000) true == 150000000

/-! ## Arts. 10 to 14 -/

#guard solutionsDeadline 2026 == ⟨2026, 4, 30⟩
#guard forwardDeadline 2026 == ⟨2026, 5, 31⟩
-- Art. 10(2): opinion on 2 March 2026: 60 days end on Friday 1 May 2026.
#guard implementingActDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 5, 1⟩ : Date).toDays
#guard procedureFor .solutions == .advisory
#guard procedureFor .reviewProcedure == .examination
#guard collectionReportDeadline 0 == ⟨2025, 12, 31⟩
#guard collectionReportDeadline 1 == ⟨2030, 12, 31⟩
#guard entryIntoForce == ⟨1989, 6, 8⟩
#guard regimeFor 1988 == .reg2892_77
#guard regimeFor 1989 == .reg1553_89

end EuLaw.Economy.VATOwnResourcesTests
