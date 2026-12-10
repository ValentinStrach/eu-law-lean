import EuLawLean.Tax.Faster

/-!
# FASTER Directive (EU) 2025/50 and Fiscalis Regulation (EU) 2021/847: tests

Worked cases for `Faster.lean`. Figures and dates checked against the OJ texts.
-/

namespace EuLaw.Tax.FasterTests

open EuLaw.Time EuLaw.Tax.Faster

/-! ## Dates -/

#guard entryIntoForce == ⟨2025, 1, 30⟩
#guard !applies ⟨2029, 12, 31⟩
#guard applies ⟨2030, 1, 1⟩
#guard reviewDeadline 0 == ⟨2034, 12, 31⟩
#guard reviewDeadline 2 == ⟨2044, 12, 31⟩

-- Art. 20(1): without holidays, the 120th working day of 2027 is Thursday 17 June 2027.
#guard Date.ofDays (esmaPublicationDeadline [] 2027) == ⟨2027, 6, 17⟩
-- With 1 January as a holiday, one day later.
#guard Date.ofDays (esmaPublicationDeadline [⟨2027, 1, 1⟩] 2027) == ⟨2027, 6, 18⟩
-- ESMA's first publication (10 July 2026) came after the 120th working day of 2026 (17 June,
-- ignoring holidays).
#guard Date.ofDays (esmaPublicationDeadline [] 2026) == ⟨2026, 6, 17⟩

/-! ## Scope of Chapter III (Art. 2) -/

-- A large market with a comprehensive relief-at-source system: mandatory.
#guard chapter3 ⟨true, true, [2420, 2400, 2380, 2350]⟩ == .mandatory
-- A small market with a comprehensive system: optional.
#guard chapter3 ⟨true, true, [160, 155, 149, 151]⟩ == .optional
-- Exactly 1,5 % each year counts as reaching the threshold.
#guard chapter3 ⟨true, true, [150, 150, 150, 150]⟩ == .mandatory
-- A small market without a comprehensive system: mandatory (Art. 2(2)(a)).
#guard chapter3 ⟨true, false, [10, 10, 10, 10]⟩ == .mandatory
#guard chapter3 ⟨false, false, []⟩ == .notApplicable

-- Art. 2(4): yearly ratios from 2026; the first run of four years at or above 1,5 % ends at
-- index 4 (2030) in the first series; the second series never has four in a row.
#guard firstTrigger [140, 151, 152, 160, 150, 155, 160] == some 4
#guard firstTrigger [140, 151, 152, 149, 150, 155, 160] == none
-- Fourth publication on 1 June 2032: apply Chapter III by 1 June 2037.
#guard lateApplicationDeadline ⟨2032, 6, 1⟩ == ⟨2037, 6, 1⟩

-- Art. 2(6): applicability survives the ratio falling back.
#guard ([(false, false), (false, false)].foldl (fun s y => step s y.1 y.2) ⟨true⟩).applies

/-! ## eTRC (Art. 4) -/

#guard etrcDeadline ⟨2030, 2, 20⟩ == ⟨2030, 3, 6⟩
#guard etrcTimely ⟨2030, 2, 20⟩ ⟨2030, 3, 6⟩ false
#guard !etrcTimely ⟨2030, 2, 20⟩ ⟨2030, 3, 7⟩ false
#guard etrcTimely ⟨2030, 2, 20⟩ ⟨2030, 3, 20⟩ true
#guard etrcComplete .entity [.name, .tin, .address, .dateOfIssuance, .periodCovered,
  .issuingAuthority]
#guard !etrcComplete .natural [.name, .tin, .address, .dateOfIssuance, .periodCovered,
  .issuingAuthority]
-- A fiscal year April to March: an eTRC for April 2030 to March 2031 is fine, not to June 2031.
#guard periodOk ⟨⟨2030, 4, 1⟩, ⟨2031, 3, 31⟩⟩ ⟨2030, 4, 1⟩ ⟨2031, 3, 31⟩
#guard !periodOk ⟨⟨2030, 4, 1⟩, ⟨2031, 3, 31⟩⟩ ⟨2030, 4, 1⟩ ⟨2031, 6, 30⟩
#guard !provesResidence ⟨⟨2030, 1, 1⟩, ⟨2030, 12, 31⟩⟩ ⟨2030, 1, 1⟩ ⟨2030, 12, 31⟩
  ⟨2030, 6, 1⟩ true

/-! ## Register (Arts. 7 to 9) -/

def bigBank : FI := ⟨.creditInstitution, true, true, false, true, true, true⟩
def broker : FI := ⟨.investmentFirm, false, false, false, true, false, true⟩
def custodianCsd : FI := ⟨.csd, false, true, true, true, true, true⟩

#guard mustRegister bigBank
#guard mustRegister custodianCsd
#guard !mustRegister broker
#guard decide8 bigBank [] false ⟨2029, 3, 1⟩ == .approve
#guard decide8 broker [] false ⟨2029, 3, 1⟩ == .reject
#guard decide8 bigBank [⟨2021, 5, 1⟩] false ⟨2029, 3, 1⟩ == .mayReject
-- Offence known on 1 February 2019: more than ten years before 1 March 2029.
#guard decide8 bigBank [⟨2019, 2, 1⟩] false ⟨2029, 3, 1⟩ == .approve
#guard approvalDeadline ⟨2029, 11, 30⟩ == ⟨2030, 2, 28⟩
#guard measure .voluntary false false false == .mustRemove
#guard measure .voluntary false true true == .mayRemove
#guard measure .mandatory true false true == .mayProhibit
#guard updatesOk [⟨2030, 1, 1⟩, ⟨2030, 2, 1⟩, ⟨2030, 3, 3⟩]
#guard !updatesOk [⟨2030, 1, 1⟩, ⟨2030, 3, 1⟩]

/-! ## Reporting (Art. 10) -/

-- Dividend paid 15 May 2030: report by 31 July 2030.
#guard reportingDeadline ⟨2030, 5, 15⟩ == ⟨2030, 7, 31⟩
-- Paid 31 December 2031: report by 29 February 2032 (leap year).
#guard reportingDeadline ⟨2031, 12, 31⟩ == ⟨2032, 2, 29⟩
#guard headings false false false == [.A, .B, .C, .D, .E]
#guard headings true true false == [.A, .B, .C, .D, .F]
-- Heading F window around record date 10 May 2030.
#guard headingFWindow ⟨2030, 5, 10⟩ ⟨2029, 5, 10⟩
#guard !headingFWindow ⟨2030, 5, 10⟩ ⟨2029, 5, 9⟩
#guard headingFWindow ⟨2030, 5, 10⟩ ⟨2030, 6, 24⟩
#guard !headingFWindow ⟨2030, 5, 10⟩ ⟨2030, 6, 25⟩
#guard retentionEnd ⟨2030, 7, 31⟩ == ⟨2040, 7, 31⟩

/-! ## Relief (Arts. 11 to 17) -/

def cfg : Config := ⟨false, true, 100000, true⟩
def req : Request :=
  ⟨.other, 20000, 100, 110, true, false, false, false, false, true, true⟩

#guard cfg.valid
#guard !Config.valid ⟨true, true, 50000, true⟩
#guard route cfg req == .quickRefund
#guard route { cfg with ras := true } req == .reliefAtSource
-- Bought four days before the ex-dividend date: excluded.
#guard route cfg { req with acquired := 106 } == .standardRefund
-- Bought exactly five days before: still within the period.
#guard route cfg { req with acquired := 105 } == .standardRefund
#guard route cfg { req with acquired := 104 } == .quickRefund
-- EUR 250 000 dividend to an individual: excludable; to a pension fund: not.
#guard route cfg { req with gross := 250000 } == .standardRefund
#guard route cfg { req with gross := 250000, owner := .pension } == .quickRefund
-- Member State not using the exclusions.
#guard route { cfg with usesExclusions := false } { req with gross := 250000 } == .quickRefund
-- Not authorised by the owner.
#guard route cfg { req with authorised := false } == .standardRefund

-- Quick refund on a dividend paid 15 May 2030: request by 31 July, refund by 29 September.
#guard quickRequestInTime ⟨2030, 5, 15⟩ ⟨2030, 7, 31⟩
#guard !quickRequestInTime ⟨2030, 5, 15⟩ ⟨2030, 8, 1⟩
#guard refundDeadline ⟨2030, 5, 15⟩ == ⟨2030, 9, 29⟩
-- Refunded 29 October 2030, EUR 10 000 at 3 % a year: 30 days of delay, EUR 24.
#guard delayDays ⟨2030, 5, 15⟩ ⟨2030, 10, 29⟩ == 30
#guard lateInterest 10000 300 ⟨2030, 5, 15⟩ ⟨2030, 10, 29⟩ == 24
#guard lateInterest 10000 300 ⟨2030, 5, 15⟩ ⟨2030, 9, 29⟩ == 0
#guard standardRefundOpen [.incompleteChain]
#guard !standardRefundOpen [.audit]

#guard Declaration.ok ⟨true, false, true, true⟩ false
#guard !Declaration.ok ⟨true, false, true, true⟩ true
#guard mayReuse ⟨2030, 1, 15⟩ ⟨2030, 12, 1⟩ false
#guard !mayReuse ⟨2030, 1, 15⟩ ⟨2031, 2, 1⟩ false

end EuLaw.Tax.FasterTests

namespace EuLaw.Tax.FiscalisTests

open EuLaw.Time EuLaw.Tax.Fiscalis

#guard envelope == 269000000
#guard inPeriod ⟨2026, 12, 10⟩
#guard !inPeriod ⟨2028, 1, 1⟩
#guard interimDeadline == ⟨2025, 1, 1⟩
#guard finalDeadline == ⟨2031, 12, 31⟩
#guard mayAdoptDelegated ⟨2028, 6, 1⟩
#guard !mayAdoptDelegated ⟨2029, 1, 1⟩
#guard Date.ofDays (objectionEnd [] ⟨2028, 3, 15⟩ false) == ⟨2028, 5, 15⟩

#guard covered .vat
#guard !covered .customs
#guard covered (.otherRecoveryTax true)
#guard !covered (.otherRecoveryTax false)

#guard grant 500000 100 == 500000
#guard grant 500000 120 == 500000
#guard grant 500000 80 == 400000
#guard combinedOk 1000 [(600, [1, 2]), (400, [3])]
#guard !combinedOk 1000 [(600, [1, 2]), (300, [2])]
#guard !combinedOk 1000 [(700, [1]), (400, [2])]

def ukraine : Country := ⟨.candidate, true, false, []⟩
def enp : Country := ⟨.neighbourhood, true, false, []⟩
def otherC : Country := ⟨.other, false, false, [true, true, true, true]⟩
def otherBad : Country := ⟨.other, false, false, [true, true, false, true]⟩

#guard associated ukraine
#guard !associated enp
#guard associated otherC
#guard !associated otherBad
#guard withoutCall ukraine true
#guard !withoutCall ukraine false
#guard withoutCall ⟨.memberState, false, false, []⟩ true
#guard !withoutCall enp true

#guard itCostEligible .common
#guard !itCostEligible .national
#guard costEligibleInTime ⟨2021, 2, 1⟩ ⟨2021, 6, 1⟩ true
#guard !costEligibleInTime ⟨2021, 2, 1⟩ ⟨2021, 6, 1⟩ false
#guard masptMemberStateDue 2026 == ⟨2027, 3, 31⟩
#guard basisFor ⟨2020, 11, 1⟩ == .fiscalis2020
#guard basisFor ⟨2021, 3, 1⟩ == .fiscalis2021
#guard appropriationAfter2027Ok none
#guard !appropriationAfter2027Ok (some ⟨2027, 6, 30⟩)

end EuLaw.Tax.FiscalisTests
