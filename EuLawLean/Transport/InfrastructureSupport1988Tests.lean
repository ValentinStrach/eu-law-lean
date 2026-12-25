import EuLawLean.Transport.InfrastructureSupport1988

/-! Tests for Regulation (EEC) No 4048/88 on financial support to transport infrastructure
    projects: worked cases on the rates, the advance, repayment and checks. -/

namespace EuLaw.Transport.InfrastructureSupport1988Tests

open EuLaw.Time
open EuLaw.Transport.InfrastructureSupport1988

-- Art. 1: the eleven projects and the 1988 and 1989 budgets.
#guard projects.length == 11
#guard Project.number .scanlink == 8
#guard Project.number .transalpine == 11
#guard fundingBudgetYear 1988 && fundingBudgetYear 1989
#guard !fundingBudgetYear 1990
#guard !fundingBudgetYear 1987
-- A 1989 grant of 30 million within 45 million of appropriations.
#guard withinArticle1 1989 3000000000 4500000000
-- The same grant charged to the 1990 budget is outside the Regulation.
#guard !withinArticle1 1990 3000000000 4500000000
#guard !withinArticle1 1988 4500000001 4500000000

-- Art. 2(1): a stage of the Ringsted-Odense electrification costing 80 million (in cents).
#guard withinCap .works 2000000000 8000000000
#guard !withinCap .works 2000000001 8000000000
-- A preparatory study of 1.2 million may get 600 000, not more.
#guard withinCap .preparatoryStudies 60000000 120000000
#guard !withinCap .preparatoryStudies 60000001 120000000
#guard !withinCap .works 60000000 120000000

-- Art. 2(2): 25 % under this Regulation plus 25 % from other Community sources is the limit.
#guard withinOverall none 2000000000 2000000000 8000000000
#guard !withinOverall none 2000000000 2000000001 8000000000
-- A Community provision stipulating 70 % allows more from other sources.
#guard withinOverall (some 7000) 2000000000 3600000000 8000000000
#guard !withinOverall (some 7000) 2000000000 3600000001 8000000000
-- A lower rate in another provision does not lower the 50 % ceiling.
#guard withinOverall (some 3000) 2000000000 2000000000 8000000000

-- Art. 2(3): an advance of 40 % of a 20 million contribution is 8 million.
#guard advanceAllowed 800000000 2000000000
#guard !advanceAllowed 800000001 2000000000

-- Art. 2(4): the Commission decides with the agreement of the Member States involved.
#guard amountDecided true true
#guard !amountDecided true false

-- Art. 3(1): reduction or cancellation and repayment.
#guard mayReduceOrCancel { carriedOutAsPlanned := false, conditionsFulfilled := true }
#guard !mayReduceOrCancel { carriedOutAsPlanned := true, conditionsFulfilled := true }
-- 8 million paid as advance, support reduced to 5 million: 3 million to repay.
#guard sumToRepay 800000000 500000000 == 300000000
#guard sumToRepay 800000000 0 == 800000000
#guard sumToRepay 400000000 500000000 == 0
-- Decision notified on Tuesday 14 March 1989: repayment by Wednesday 14 March 1990.
#guard repaymentDeadline [] ⟨1989, 3, 14⟩ == ⟨1990, 3, 14⟩
#guard repaidInTime [] ⟨1989, 3, 14⟩ ⟨1990, 3, 14⟩
#guard !repaidInTime [] ⟨1989, 3, 14⟩ ⟨1990, 3, 15⟩
-- Notified on Friday 16 June 1989: 16 June 1990 is a Saturday, so Monday 18 June 1990.
#guard repaymentDeadline [] ⟨1989, 6, 16⟩ == ⟨1990, 6, 18⟩

-- Art. 3(2) and (3): checks.
-- A joint visit of the Danish authorities and Commission staff, announced in advance.
#guard checkProperlyArranged [.memberStateAuthority, .commissionRepresentative] true
#guard !checkProperlyArranged [.memberStateAuthority, .commissionRepresentative] false
#guard !checkProperlyArranged [.commissionRepresentative] true
#guard !checkProperlyArranged [.memberStateAuthority] true
#guard purposes.length == 4

-- Art. 3(4): suspension of payment.
#guard maySuspend { irregularities := true, substantialChange := false, approvalSought := false }
#guard maySuspend { irregularities := false, substantialChange := true, approvalSought := false }
#guard !maySuspend { irregularities := false, substantialChange := true, approvalSought := true }
#guard !maySuspend { irregularities := false, substantialChange := false, approvalSought := false }

-- Art. 4: entry into force on publication, 24 December 1988.
#guard entryIntoForce == ⟨1988, 12, 24⟩
#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)
  == entryIntoForce

end EuLaw.Transport.InfrastructureSupport1988Tests
