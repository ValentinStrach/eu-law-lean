import EuLawLean.Finance.SettlementFinality

/-!
# Tests for the Settlement Finality Directive module (Directive 98/26/EC, consolidated 8 April 2024)

Realistic cases: designation of a large-value payment system, a securities settlement system and
a bilateral arrangement; institutions and participants (payment institutions after Regulation
2024/886, an ordinary account holder as in C-639/17); the insolvency of a participant bank
opened at 14:30 on a Wednesday, with orders entered before and after the opening, a night-time
business cycle, the operator's knowledge, revocation, zero-hour rules, collateral and dates.
-/

namespace EuLaw.Finance.SettlementFinality.Tests

open EuLaw.Time EuLaw.Finance.SettlementFinality

-- Member States numbered: 1 Germany, 2 France, 3 Italy, 4 Luxembourg.

/-! ## Designation (Art. 2(a)) -/

/-- Test fixture (Art. 2(a)): a large-value payment system under German law. -/
def lvps : Arrangement :=
  { business := .payments, countedParticipants := 40, commonRules := true, governingLaw := 1,
    headOfficeStates := [1, 2, 3], designated := true, notifiedToESMA := true }

/-- Test fixture (Art. 2(a)): a securities settlement system under Luxembourg law that also
    executes, to a limited extent, other instruments. -/
def sss : Arrangement :=
  { business := .securities, countedParticipants := 25, commonRules := true, governingLaw := 4,
    headOfficeStates := [4, 2], designated := true, notifiedToESMA := true,
    limitedOtherInstruments := true, systemicRisk := true }

/-- Test fixture (Art. 2(a)): a bilateral arrangement. -/
def bilateral : Arrangement :=
  { business := .payments, countedParticipants := 2, commonRules := true, governingLaw := 2,
    headOfficeStates := [2, 3], designated := true, notifiedToESMA := true }

#guard isSystem lvps
#guard isSystem sss
-- Two participants: a system only if designated on grounds of systemic risk.
#guard !isSystem bilateral
#guard isSystem { bilateral with systemicRisk := true }
-- Choosing Luxembourg law when no participant has its head office there.
#guard !isSystem { lvps with governingLaw := 4 }
-- Not yet notified to ESMA.
#guard !isSystem { lvps with notifiedToESMA := false }
-- A link between two interoperable systems is not itself a system.
#guard !isSystem { lvps with betweenInteroperableSystems := true }
-- Other instruments without the systemic-risk finding.
#guard !isSystem { sss with systemicRisk := false }

/-! ## Institutions and participants (Art. 2(b), (f), (g)) -/

/-- Test fixture (Art. 2(b)): a credit institution. -/
def bank : Entity := { kind := .creditInstitution }
/-- Test fixture (Art. 2(b) fifth indent): an authorised payment institution. -/
def payInst : Entity := { kind := .paymentInstitution }
/-- Test fixture (Art. 2(b) fifth indent): a payment institution exempted under Art. 32 PSD2. -/
def smallPayInst : Entity := { kind := .paymentInstitution, psd2Exempt := true }
/-- Test fixture (C-639/17): an ordinary current-account holder. -/
def accountHolder : Entity := { kind := .other }

#guard isInstitution bank .payments false
#guard isInstitution payInst .payments false
#guard !isInstitution payInst .securities false
#guard !isInstitution smallPayInst .payments false
#guard !isInstitution { kind := .eMoneyInstitution, emdWaiver := true } .payments false
#guard !isInstitution { kind := .investmentFirm, mifidExcluded := true } .securities false
-- Last subparagraph of Art. 2(b): option for a supervised securities system.
#guard institutionExtensionAvailable true .securities 3 true
#guard !institutionExtensionAvailable true .payments 3 true
#guard !institutionExtensionAvailable true .securities 2 true
#guard isInstitution accountHolder .securities true

/-- Test fixture (Art. 2(f)): a direct participant bank. -/
def bankMember : Member := { entity := bank, direct := true }
/-- Test fixture (C-639/17): an account holder, not admitted to the system. -/
def holderMember : Member := { entity := accountHolder, direct := false }
/-- Test fixture (Art. 2(g)): an indirect participant bank known to the operator. -/
def indirectBank : Member := { entity := bank, direct := false }

#guard isParticipant bankMember .payments false
#guard !isParticipant holderMember .payments false
#guard isIndirectParticipant indirectBank .payments false
#guard !isParticipant indirectBank .payments false
#guard isParticipant { indirectBank with treatedAsParticipant := true } .payments false
#guard !isIndirectParticipant { indirectBank with knownToOperator := false } .payments false
#guard isParticipant { entity := { kind := .ccp }, direct := true } .securities false

/-! ## Insolvency proceedings (Arts. 2(j), 6) -/

/-- Test fixture (Art. 6(1)): request filed Tuesday 10 March 2026 at 17:00, decision handed down
    Wednesday 11 March at 14:30, published at 16:00. -/
def bankruptcy : Proceedings :=
  { collective := true, windUpOrReorganise := true, limitsTransfers := true,
    filed := moment ⟨2026, 3, 10⟩ 17 0, decision := moment ⟨2026, 3, 11⟩ 14 30,
    published := moment ⟨2026, 3, 11⟩ 16 0 }

#guard bankruptcy.isInsolvency
#guard bankruptcy.opening == moment ⟨2026, 3, 11⟩ 14 30
#guard !{ bankruptcy with limitsTransfers := false }.isInsolvency
#guard notificationSteps.length == 2

/-! ## Finality (Arts. 3(1), 3(3), 5) -/

/-- Test fixture (Art. 2(n)): the business day of 11 March 2026, from 19:00 the evening before
    (night-time settlement) to 18:00. -/
def day11 : BusinessDay := ⟨moment ⟨2026, 3, 10⟩ 19 0, moment ⟨2026, 3, 11⟩ 18 0⟩

/-- Test fixture (Arts. 3(3), 5): entry on validation, irrevocability on validation. -/
def rules : SystemRules := ⟨.validated, .validated⟩

/-- Test fixture: the opening of the proceedings. -/
def opening : Nat := bankruptcy.opening

/-- Test fixture: an order validated at 10:01 and settled at 10:02. -/
def morning : Timeline :=
  ⟨moment ⟨2026, 3, 11⟩ 10 0, moment ⟨2026, 3, 11⟩ 10 1, moment ⟨2026, 3, 11⟩ 10 2⟩
/-- Test fixture: a night-time order of 10 March at 22:00, settled at 22:05. -/
def night : Timeline :=
  ⟨moment ⟨2026, 3, 10⟩ 22 0, moment ⟨2026, 3, 10⟩ 22 0, moment ⟨2026, 3, 10⟩ 22 5⟩
/-- Test fixture: submitted at 14:25, validated at 14:35, after the opening. -/
def straddling : Timeline :=
  ⟨moment ⟨2026, 3, 11⟩ 14 25, moment ⟨2026, 3, 11⟩ 14 35, moment ⟨2026, 3, 11⟩ 14 36⟩
/-- Test fixture: entered at 15:00, settled at 15:01. -/
def afternoon : Timeline :=
  ⟨moment ⟨2026, 3, 11⟩ 15 0, moment ⟨2026, 3, 11⟩ 15 0, moment ⟨2026, 3, 11⟩ 15 1⟩
/-- Test fixture: entered at 17:55, settled at 08:00 on the next business day. -/
def lateOrder : Timeline :=
  ⟨moment ⟨2026, 3, 11⟩ 17 55, moment ⟨2026, 3, 11⟩ 17 55, moment ⟨2026, 3, 12⟩ 8 0⟩

-- Entered before 14:30: protected whatever the operator knew.
#guard orderFinality lvps rules bankMember morning opening day11 none == .protectedBeforeOpening
#guard orderFinality lvps rules bankMember night opening day11 none == .protectedBeforeOpening
-- Submitted before but entered (validated) after the opening: the system rules decide.
#guard orderFinality lvps rules bankMember straddling opening day11 none == .notProtected
#guard orderFinality lvps ⟨.submitted, .validated⟩ bankMember straddling opening day11 none == .protectedBeforeOpening
-- Entered at 15:00: protected if the operator proves it learnt of the decision only at 15:30.
#guard orderFinality lvps rules bankMember afternoon opening day11 (some (moment ⟨2026, 3, 11⟩ 15 30)) == .protectedSameDay
-- The operator should have known from 14:45 (publication by the court registry by e-mail).
#guard orderFinality lvps rules bankMember afternoon opening day11 (some (moment ⟨2026, 3, 11⟩ 14 45)) == .notProtected
-- Settled on the next business day: never protected.
#guard orderFinality lvps rules bankMember lateOrder opening day11 (some (moment ⟨2026, 3, 12⟩ 9 0)) == .notProtected
-- C-639/17: the order of an ordinary account holder is not a transfer order.
#guard orderFinality lvps rules holderMember morning opening day11 none == .outOfScope
-- Not a designated system: out of scope.
#guard orderFinality { lvps with designated := false } rules bankMember morning opening day11 none == .outOfScope
-- Entered at the very moment of opening: second subparagraph.
#guard finality true opening opening opening opening day11 none == .notProtected

-- Art. 3(2): a netting of 11:00 is not unwound by the setting-aside rules.
#guard !settingAsideUnwindsNetting true (moment ⟨2026, 3, 11⟩ 11 0) opening
#guard settingAsideUnwindsNetting true (moment ⟨2026, 3, 11⟩ 15 0) opening

-- Art. 3(3): national law requires entry on validation.
#guard entryRuleConforms rules (some .validated)
#guard !entryRuleConforms ⟨.submitted, .validated⟩ (some .validated)
-- Art. 3(4): coordinated rule only if all interoperable systems expressly provide.
#guard interoperableRule .submitted .validated false == .submitted
#guard interoperableRule .submitted .validated true == .validated

-- Art. 5: the liquidator asks at 14:40 to revoke the 14:35 order: too late.
#guard !revocationEffective .thirdParty (moment ⟨2026, 3, 11⟩ 14 35) (moment ⟨2026, 3, 11⟩ 14 40)
#guard revocationEffective .participant (moment ⟨2026, 3, 11⟩ 14 35) (moment ⟨2026, 3, 11⟩ 14 30)

/-! ## Arts. 4, 7, 8 -/

/-- Test fixture (Art. 4): a Member State taking both options. -/
def bothOptions : Art4Options := ⟨true, true⟩

#guard mayUseSettlementAccount bothOptions day11 (moment ⟨2026, 3, 11⟩ 16 0)
#guard !mayUseSettlementAccount bothOptions day11 (moment ⟨2026, 3, 12⟩ 9 0)
#guard !mayUseSettlementAccount ⟨false, true⟩ day11 (moment ⟨2026, 3, 11⟩ 16 0)
#guard mayUseCreditFacility bothOptions day11 (moment ⟨2026, 3, 11⟩ 16 0) true
#guard !mayUseCreditFacility bothOptions day11 (moment ⟨2026, 3, 11⟩ 16 0) false

-- Art. 7: a zero-hour rule taking effect at 00:00 does not reach the 10:02 settlement.
#guard !insolvencyReaches (moment ⟨2026, 3, 11⟩ 0 0) opening (moment ⟨2026, 3, 11⟩ 10 2)
#guard insolvencyReaches (moment ⟨2026, 3, 11⟩ 0 0) opening (moment ⟨2026, 3, 11⟩ 15 0)

-- Art. 8: Italian proceedings, German system: German law.
#guard lawForParticipation lvps 3 == 1

/-! ## Collateral (Art. 9) -/

#guard collateralInsulated .participant true .participant
#guard collateralInsulated .systemOperator true .thirdPartyProvider
#guard collateralInsulated .centralBank false .centralBankCounterparty
#guard !collateralInsulated .participant false .participant
#guard !collateralInsulated .participant true .other
#guard providerOperatorInsulated true
-- Art. 9(2): bonds recorded with a Luxembourg CSD: Luxembourg law.
#guard collateralLaw ⟨true, some 4⟩ == some 4
#guard collateralLaw ⟨false, some 4⟩ == none

/-! ## Transition and dates (Arts. 10 to 13) -/

-- Art. 10(2): national provisions implementing 2009/44 in force on 30 December 2010.
#guard remainsDesignated ⟨2005, 1, 3⟩ ⟨2010, 12, 30⟩
#guard !remainsDesignated ⟨2011, 2, 1⟩ ⟨2010, 12, 30⟩
#guard transitionalTransferOrder ⟨2010, 12, 29⟩ ⟨2010, 12, 31⟩ ⟨2010, 12, 30⟩
#guard !transitionalTransferOrder ⟨2010, 12, 29⟩ ⟨2010, 12, 29⟩ ⟨2010, 12, 30⟩

#guard inForce == ⟨1998, 6, 11⟩
#guard transposedInTime ⟨1999, 12, 10⟩
#guard !transposedInTime ⟨1999, 12, 11⟩
#guard commissionReport == ⟨2002, 12, 11⟩
#guard csdrTransposition == ⟨2015, 3, 18⟩
#guard thirdCountryReview == ⟨2021, 6, 28⟩

end EuLaw.Finance.SettlementFinality.Tests
