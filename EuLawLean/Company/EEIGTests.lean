import EuLawLean.Company.EEIG

/-!
# Tests for the EEIG Regulation (EEC) No 2137/85

Realistic (fictitious) groupings: a German GmbH with a French architect, an export consortium of
Italian and Spanish SMEs, a research grouping with Norwegian participation (EEA).
-/

namespace EuLaw.Company.EEIG.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Company.EEIG

/-! ## Members and composition (Art. 4) -/

def gmbh : Member := { name := "Muster GmbH", kind := .body, state := "DE" }
def architect : Member := { name := "Claire Martin", kind := .natural, state := "FR" }
def srl : Member := { name := "Tessile Srl", kind := .body, state := "IT" }
def sl : Member := { name := "Textil SL", kind := .body, state := "ES" }
def osloInstitute : Member := { name := "Forskning AS", kind := .body, state := "NO" }
def swissAg : Member := { name := "Uhren AG", kind := .body, state := "CH" }
def lawyerDE : Member := { name := "Hans Weber", kind := .natural, state := "DE" }
/-- A US corporation: not formed under the law of a Member State (Art. 4(1)(a)). -/
def usCorp : Member := { name := "Acme Inc.", kind := .body, state := "DE", formedUnderMSLaw := false }
/-- A body whose law does not oblige it to have a registered office (Art. 4(1)(a) last part). -/
def noSeatBody : Member :=
  { name := "Verein", kind := .body, state := "AT", registeredOfficeInArea := false,
    mustHaveRegisteredOffice := false }

-- Art. 4(1)
#guard gmbh.eligible eea
#guard architect.eligible eea
#guard osloInstitute.eligible eea          -- EEA
#guard !osloInstitute.eligible eu27        -- not if only EU States counted
#guard !swissAg.eligible eea               -- Switzerland is not in the EEA
#guard !usCorp.eligible eea
#guard noSeatBody.eligible eea

-- Art. 4(2): limbs
#guard limb gmbh architect == .mixed       -- (c)
#guard limb srl sl == .twoBodies           -- (a)
#guard limb architect lawyerDE == .twoNatural -- (b)

#guard crossBorder eea [gmbh, architect]
#guard crossBorder eea [srl, sl]
#guard !crossBorder eea [gmbh, lawyerDE]    -- both German
#guard !crossBorder eea [gmbh, swissAg]     -- Swiss member not eligible
#guard crossBorder eea [gmbh, swissAg, osloInstitute]
#guard !crossBorder eea [gmbh]

-- Art. 4(3): national cap of 20
def many : List Member := gmbh :: architect :: (List.range 19).map fun i =>
  { name := s!"Member {i}", kind := .body, state := "BE" }
#guard many.length == 21
#guard validMembership eea {} many
#guard !validMembership eea { cap20 := true } many
#guard validMembership eea { cap20 := true } [gmbh, architect]

-- Art. 4(4): national prohibition of a class (e.g. notaries)
#guard !validMembership eea { prohibited := fun m => m.name == "Claire Martin" } [gmbh, architect]

-- A Swiss company in the grouping makes the whole membership invalid (Art. 4(1)).
#guard !validMembership eea {} [gmbh, architect, swissAg]

/-! ## Purpose and prohibitions (Arts. 3, 23) -/

def consortium : Activity := { employees := 120 }
#guard compliant consortium
#guard compliant { consortium with employees := 500 }
#guard !compliant { consortium with employees := 501 }
#guard breaches { consortium with employees := 501 } == [.tooManyEmployees]
#guard breaches { consortium with ancillary := false, ownProfitPurpose := true } ==
  [.notAncillary, .ownProfit]
-- Shares in another undertaking: allowed only if necessary and on the members' behalf.
#guard compliant { consortium with sharesInOther := true, otherSharesJustified := true }
#guard !compliant { consortium with sharesInOther := true }
-- Shares in a member: never.
#guard !compliant { consortium with sharesInMember := true, otherSharesJustified := true }
#guard !compliant { consortium with memberOfOtherEEIG := true }
-- Art. 23 breach is not an Art. 3 infringement (Art. 32(1)).
#guard !compliant { consortium with publicInvestment := true }
#guard !infringesArt3 { consortium with publicInvestment := true }
#guard infringesArt3 { consortium with managementPower := true }

example : Breach.tooManyEmployees ∈ breaches { employees := 750 } :=
  (tooManyEmployees_mem_iff _).mpr (by decide)

/-! ## Name (Art. 5(a), C-402/96) -/

#guard hasForm "European Information Technology Observatory EEIG"
#guard hasForm "Europe Textile Network European Economic Interest Grouping"
#guard hasForm "EEIG Alpine Logistics"
#guard !hasForm "Alpine Logistics"
#guard formalName "Alpine Logistics" == "Alpine Logistics EEIG"
#guard formalName "EEIG Alpine Logistics" == "EEIG Alpine Logistics"  -- no pointless repetition
#guard !hasForm "Alpine Logistics GEIE"   -- another language version's initials: not modelled

def contract1 : Contract :=
  { name := formalName "Alpine Logistics", officialAddress := "DE",
    objects := "joint purchasing and logistics for the members", members := [gmbh, architect] }
#guard contract1.art5Complete
#guard applicableLaw contract1 == "DE"
#guard !({ contract1 with objects := "" } : Contract).art5Complete

/-! ## Official address (Art. 12) and transfer (Arts. 13, 14) -/

def frankfurt : AddressFacts :=
  { state := "DE", groupingCentralAdmin := false, memberThere := true, activityThere := true }
#guard frankfurt.valid eea
#guard !({ frankfurt with activityThere := false } : AddressFacts).valid eea
#guard !({ frankfurt with state := "CH", groupingCentralAdmin := true } : AddressFacts).valid eea

#guard transferChangesLaw "DE" "FR"
#guard !transferChangesLaw "DE" "DE"

-- Transfer proposal published Friday 30 October 2026: two months end Wednesday 30 December 2026;
-- the first day for a decision is Thursday 31 December 2026.
def proposal : Date := ⟨2026, 10, 30⟩
#guard Date.ofDays (transferWaitingEnd [] proposal) == ⟨2026, 12, 30⟩
#guard Date.ofDays (earliestTransferDecision [] proposal) == ⟨2026, 12, 31⟩
#guard !transferDecisionValid [] proposal (Date.toDays ⟨2026, 12, 30⟩) true none
#guard transferDecisionValid [] proposal (Date.toDays ⟨2026, 12, 31⟩) true none
#guard !transferDecisionValid [] proposal (Date.toDays ⟨2027, 1, 15⟩) false none
-- Opposition on 20 December 2026 (within the two months) blocks; one in January does not.
#guard !transferDecisionValid [] proposal (Date.toDays ⟨2027, 1, 15⟩) true
  (some (Date.toDays ⟨2026, 12, 20⟩))
#guard transferDecisionValid [] proposal (Date.toDays ⟨2027, 1, 15⟩) true
  (some (Date.toDays ⟨2027, 1, 5⟩))
-- With 30 December a public holiday the period ends on 31 December (Reg. 1182/71 Art. 3(4)).
#guard Date.ofDays (earliestTransferDecision [⟨2026, 12, 30⟩] proposal) == ⟨2027, 1, 1⟩

/-! ## Publication and reliance (Arts. 8, 9, 11, 39) -/

#guard Filing.contract.publication == .full
#guard (Filing.amendment true).publication == .full
#guard (Filing.amendment false).publication == .notPublished
#guard Filing.managers.publication == .fullExtractOrReference
#guard Filing.contract.ojNotice && Filing.liquidationConcluded.ojNotice
#guard !Filing.windingUp.ojNotice

-- Gazette publication on 31 January 2027: forward to the Publications Office by 28 February 2027,
-- a Sunday, so by Monday 1 March 2027.
#guard Date.ofDays (ojForwardingDeadline [] ⟨2027, 1, 31⟩) == ⟨2027, 3, 1⟩

#guard feeLawful 50 80
#guard !feeLawful 120 80

-- Reliance on a published joint-signature clause: published on day p.
def pub : Nat := Date.toDays ⟨2027, 3, 1⟩
#guard !mayRelyOn (some pub) (pub - 1) false false       -- before publication
#guard mayRelyOn (some pub) (pub + 3) false false        -- third party cannot prove impossibility
#guard !mayRelyOn (some pub) (pub + 15) false true       -- 15th day: impossibility proved
#guard mayRelyOn (some pub) (pub + 16) false true        -- 16th day
#guard mayRelyOn none 0 true false                       -- actual knowledge

-- Capacity from registration until the end of the liquidation (Arts. 1(2), 35(3)).
#guard !hasCapacity (some 100) none 99
#guard hasCapacity (some 100) (some 200) 199
#guard !hasCapacity (some 100) (some 200) 200
#guard preRegistrationPersonallyLiable true false
#guard !preRegistrationPersonallyLiable true true

/-! ## Votes and decisions (Art. 17) -/

#guard votesValid 2 [1, 1]
#guard votesValid 3 [2, 1, 1]       -- 2 of 4: exactly half, not a majority
#guard !votesValid 3 [3, 1, 1]      -- 3 of 5: majority
#guard !votesValid 2 [0, 1]         -- every member has a vote
#guard !votesValid 3 [1, 1]         -- one entry per member
#guard contract1.voteList == [1, 1]

def twoThirds : DecisionRules :=
  { rule := some ⟨2, 3⟩, derogates := fun m => m == .ordinary || m == .windUp }
#guard requirement twoThirds .ordinary == .majority ⟨2, 3⟩
#guard requirement twoThirds .windUp == .majority ⟨2, 3⟩
#guard requirement twoThirds .alterObjects == .unanimity
#guard requirement { twoThirds with derogates := fun _ => true } .admitMember == .unanimity
#guard requirement {} .ordinary == .unanimity

def ballot : Ballot := [(2, true), (1, true), (1, false)]
#guard ballot.votesFor == 3 && ballot.total == 4
#guard passes (.majority ⟨2, 3⟩) ballot      -- 3/4 ≥ 2/3
#guard !passes .unanimity ballot
#guard !passes (.majority ⟨4, 5⟩) ballot
#guard mustConsult false true

/-! ## Managers (Arts. 19, 20) -/

#guard mayBeManager {} { naturalPerson := true }
#guard !mayBeManager {} { naturalPerson := true, disqualified := true }
#guard !mayBeManager {} { naturalPerson := false, representatives := [false] }
#guard mayBeManager { legalPersonManagers := true } { naturalPerson := false, representatives := [false] }
#guard !mayBeManager { legalPersonManagers := true } { naturalPerson := false, representatives := [] }
#guard !mayBeManager { legalPersonManagers := true } { naturalPerson := false, representatives := [false, true] }

-- Ultra vires act: binds unless the grouping proves awareness.
#guard binds none { withinObjects := false }
#guard !binds none { withinObjects := false, thirdPartyAware := true }
#guard binds none { withinObjects := true, thirdPartyAware := true }
-- Joint-signature clause for two managers.
#guard !binds (some ⟨2, true⟩) { withinObjects := true, actingManagers := 1 }
#guard binds (some ⟨2, false⟩) { withinObjects := true, actingManagers := 1 }
#guard binds (some ⟨2, true⟩) { withinObjects := true, actingManagers := 2 }

/-! ## Profits and losses (Art. 21) -/

#guard apportion 90000 none 3 == [30000, 30000, 30000]
#guard apportion 100000 (some [50, 30, 20]) 3 == [50000, 30000, 20000]
#guard apportion 100 none 3 == [33, 33, 33]                 -- one cent left over
#guard assignmentEffective [true, true]
#guard !assignmentEffective [true, false]
#guard securityAllowed true [false]

/-! ## Liability (Arts. 24, 26, 34, 37) -/

def admitted2027 : Nat := Date.toDays ⟨2027, 1, 1⟩
def oldDebt : Nat := Date.toDays ⟨2026, 6, 1⟩
#guard liableFor { admitted := admitted2027 } oldDebt
#guard !liableFor { admitted := admitted2027, exempted := true, exemptionPublished := true } oldDebt
#guard liableFor { admitted := admitted2027, exempted := true } oldDebt  -- unpublished
#guard claimable { admitted := 0 } oldDebt 1000000 == 1000000           -- the whole debt
def leaver : MemberRecord := { admitted := 0, ceased := some (Date.toDays ⟨2026, 6, 15⟩) }
#guard liableFor leaver oldDebt
#guard !liableFor leaver (Date.toDays ⟨2026, 7, 1⟩)
#guard !mayProceedAgainstMember false false
#guard mayProceedAgainstMember false true
#guard mayProceedAgainstMember true false

-- Exit published 15 June 2026: five years end 15 June 2031, a Sunday, so 16 June 2031.
#guard Date.ofDays (limitationEnd [] ⟨2026, 6, 15⟩ none) == ⟨2031, 6, 16⟩
-- A national ten-year period is cut to five years; a three-year one is kept.
#guard Date.ofDays (limitationEnd [] ⟨2026, 6, 15⟩ (some (Date.toDays ⟨2036, 6, 15⟩))) ==
  ⟨2031, 6, 16⟩
#guard Date.ofDays (limitationEnd [] ⟨2026, 6, 15⟩ (some (Date.toDays ⟨2029, 6, 15⟩))) ==
  ⟨2029, 6, 15⟩

/-! ## Withdrawal, expulsion, cessation (Arts. 27 to 33) -/

#guard mayWithdraw none [true, true] false
#guard !mayWithdraw none [true, false] false
#guard mayWithdraw (some false) [] true
#guard !mayWithdraw (some false) [true] false
#guard mayExpel (expulsionGround false true false) none true 2 3
#guard !mayExpel (expulsionGround false true false) none true 1 3   -- not a majority of others
#guard !mayExpel (expulsionGround false false false) none true 3 3  -- no ground
#guard mayExpel true (some true) false 0 3                          -- contractual procedure
#guard ceasesToBelong eea architect true
#guard ceasesToBelong eea { architect with economicActivity := false } false
#guard mustWindUpAfterExit eea [gmbh]
#guard !mustWindUpAfterExit eea [srl, sl]
#guard mustWindUpAfterExit eea [gmbh, lawyerDE]
#guard valuationLawful 5 5 false
#guard !valuationLawful 5 5 true

/-! ## Winding up (Arts. 31, 32) -/

-- Purpose accomplished on 30 November 2026: three months end 28 February 2027 (Sunday), so
-- 1 March 2027; any member may petition the court from 2 March 2027.
def accomplished : Date := ⟨2026, 11, 30⟩
#guard Date.ofDays (earliestPetition [] accomplished) == ⟨2027, 3, 2⟩
#guard !mayPetition [] accomplished false (Date.toDays ⟨2027, 3, 1⟩)
#guard mayPetition [] accomplished false (Date.toDays ⟨2027, 3, 2⟩)
#guard !mayPetition [] accomplished true (Date.toDays ⟨2027, 6, 1⟩)

#guard courtMustWindUp eea { employees := 600 } frankfurt [gmbh, architect] false
#guard !courtMustWindUp eea { employees := 600 } frankfurt [gmbh, architect] true
#guard courtMustWindUp eea {} { frankfurt with activityThere := false } [gmbh, architect] false
#guard courtMustWindUp eea {} frankfurt [gmbh] false
#guard !courtMustWindUp eea { publicInvestment := true } frankfurt [gmbh, architect] false
#guard courtMayWindUp true false false
#guard !courtMayWindUp false false true

/-! ## Dates (Art. 43) -/

#guard entryIntoForce == ⟨1985, 8, 3⟩
#guard articleApplies 39 ⟨1985, 8, 3⟩
#guard !articleApplies 24 ⟨1989, 6, 30⟩
#guard articleApplies 24 ⟨1989, 7, 1⟩
#guard articleApplies 3 ⟨2026, 12, 10⟩

end EuLaw.Company.EEIG.Tests
