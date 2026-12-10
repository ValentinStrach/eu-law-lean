import EuLawLean.GDPR.Rights
import EuLawLean.GDPR.Fines

/-!
# Tests: GDPR data subject rights (Arts. 12 to 22) and fines (Art. 83)

Concrete cases checked at build time. Dates are computed under Regulation 1182/71 with no
public holidays unless stated.
-/

namespace EuLaw.GDPR.RightsFinesTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.GDPR.Rights EuLaw.GDPR.Fines
open EuLaw.GDPR.LawfulBasis (Basis Art9Condition)

/-! ## Art. 12(3): access request received on Sunday 31 January 2027 -/

def access : Request := { right := .access, receipt := ⟨2027, 1, 31⟩ }

-- One month from 31 January 2027 is 28 February 2027 (no 31 February: Art. 3(2)(c) of
-- Regulation 1182/71), a Sunday, so the deadline moves to Monday 1 March 2027 (Art. 3(4)).
#guard Date.weekday ⟨2027, 2, 28⟩ == .sunday
#guard deadlineDate [] access == ⟨2027, 3, 1⟩
#guard onTime [] access ⟨2027, 3, 1⟩
#guard !onTime [] access ⟨2027, 3, 2⟩
-- Art. 12(4): the no-action notice has the same limit.
#guard Date.ofDays (noActionDeadline [] access) == ⟨2027, 3, 1⟩

/-- Extension notified on 20 February 2027, for a complex request. -/
def extended : Request :=
  { access with extensionNecessary := true, extensionNotice := some ⟨2027, 2, 20⟩ }

-- Three months from 31 January 2027: Friday 30 April 2027.
#guard extensionLawful [] extended
#guard deadlineDate [] extended == ⟨2027, 4, 30⟩
-- Notified on the last day of the first month (Monday 1 March, after the weekend shift): valid.
#guard deadlineDate [] { extended with extensionNotice := some ⟨2027, 3, 1⟩ } == ⟨2027, 4, 30⟩
-- Notified on 2 March: too late, the one-month deadline stands.
#guard deadlineDate [] { extended with extensionNotice := some ⟨2027, 3, 2⟩ } == ⟨2027, 3, 1⟩
-- Not necessary: no extension, even if notified in time.
#guard deadlineDate [] { extended with extensionNecessary := false } == ⟨2027, 3, 1⟩
-- Not notified at all: no extension.
#guard deadlineDate [] { extended with extensionNotice := none } == ⟨2027, 3, 1⟩

-- EDPB Guidelines 01/2022, Example 32 (5 March, due 5 April) and Example 33 (31 August, due
-- 30 September), checked in 2027: 5 April 2027 is Easter Monday, a public holiday in many Member
-- States, which moves the deadline to 6 April.
#guard deadlineDate [] { access with receipt := ⟨2027, 3, 5⟩ } == ⟨2027, 4, 5⟩
#guard deadlineDate [⟨2027, 4, 5⟩] { access with receipt := ⟨2027, 3, 5⟩ } == ⟨2027, 4, 6⟩
#guard deadlineDate [] { access with receipt := ⟨2027, 8, 31⟩ } == ⟨2027, 9, 30⟩

/-! ## Art. 12(5) and Art. 15(3) -/

#guard allowedResponses access == [.act]
#guard allowedResponses { access with manifestlyUnfoundedOrExcessive := true } ==
  [.act, .actForFee, .refuse]
#guard !copyMayBeCharged access 1 && copyMayBeCharged access 2
#guard (accessInfoDue true).length == 7
#guard (accessInfoDue false).contains .g_source

/-! ## Art. 17: erasure -/

-- Consent withdrawn, no exception: erase.
#guard erasureDue [.b_consentWithdrawn] []
-- Data needed for a pending lawsuit: Art. 17(3)(e).
#guard !erasureDue [.a_noLongerNecessary] [.e_legalClaims]
-- No ground: no erasure.
#guard !erasureDue [] []

/-! ## Art. 18: restriction -/

#guard restrictionDue [.a_accuracyContested]
#guard permittedWhileRestricted .storage && !permittedWhileRestricted .other

/-! ## Art. 20: portability -/

-- Streaming service history under a contract, processed automatically: portable.
#guard portabilityApplies { basis := .b_contract, automated := true }
-- Fitness app data under consent: portable.
#guard portabilityApplies { basis := .a_consent, automated := true }
-- Loyalty-programme analytics under legitimate interests: refused.
#guard !portabilityApplies { basis := .f_legitimateInterests, automated := true }
-- Payroll data kept for tax law (legal obligation): refused.
#guard !portabilityApplies { basis := .c_legalObligation, automated := true }
-- Paper files under a contract: refused (Art. 20(1)(b)).
#guard !portabilityApplies { basis := .b_contract, automated := false }
-- Data inferred by the controller, not provided by the data subject: refused.
#guard !portabilityApplies { basis := .a_consent, automated := true, providedBySubject := false }

/-! ## Art. 21: objection -/

-- Marketing e-mails under legitimate interests: the objection succeeds even if the controller
-- claims compelling grounds.
#guard objectionSucceeds
  { kind := .directMarketing, basis := .f_legitimateInterests, compellingGrounds := true }
-- Fraud monitoring under legitimate interests with compelling grounds: objection fails.
#guard !objectionSucceeds
  { kind := .particularSituation, basis := .f_legitimateInterests, compellingGrounds := true }
-- CCTV under legitimate interests, no compelling grounds: objection succeeds.
#guard objectionSucceeds { kind := .particularSituation, basis := .f_legitimateInterests }
-- Processing under a contract: Art. 21(1) does not apply.
#guard !objectionSucceeds { kind := .particularSituation, basis := .b_contract }
-- Research necessary for a public-interest task: Art. 21(6) objection fails.
#guard !objectionSucceeds { kind := .research, basis := .e_publicTask, publicInterestTask := true }

/-! ## Art. 22: automated decisions -/

-- Automatic credit refusal, no exception: not permitted.
#guard !decisionPermitted { solelyAutomated := true, significantEffect := true }
-- Same under a contract, with human review on request: permitted.
#guard decisionPermitted
  { solelyAutomated := true, significantEffect := true, exceptions := [.a_contract],
    safeguards := true }
-- Contract but no safeguards: not permitted.
#guard !decisionPermitted
  { solelyAutomated := true, significantEffect := true, exceptions := [.a_contract] }
-- Health data with explicit consent but no Art. 9(2)(a) condition recorded: not permitted.
#guard !decisionPermitted
  { solelyAutomated := true, significantEffect := true, exceptions := [.c_explicitConsent],
    safeguards := true, specialCategories := true }
-- A human decides: Art. 22 does not apply.
#guard decisionPermitted { solelyAutomated := false, significantEffect := true }

/-! ## Art. 83: legal maximum -/

-- Turnover EUR 100 million: 4 % is 4 million, below the EUR 20 million fixed amount.
#guard cap .upper (.undertaking 100000000) == 20000000
#guard cap .lower (.undertaking 100000000) == 10000000
-- Turnover EUR 1 billion: 4 % = 40 million; 2 % = 20 million.
#guard cap .upper (.undertaking 1000000000) == 40000000
#guard cap .lower (.undertaking 1000000000) == 20000000
-- Turnover EUR 10 billion: 4 % = 400 million; 2 % = 200 million.
#guard cap .upper (.undertaking 10000000000) == 400000000
#guard cap .lower (.undertaking 10000000000) == 200000000
-- EDPB Example 8a: credit agency, EUR 3 billion, Art. 6: EUR 120 million.
#guard cap .upper (.undertaking 3000000000) == 120000000
-- EDPB Example 8b: Art. 32, EUR 450 million: static EUR 10 million beats 2 % = 9 million.
#guard (Infringement.article 32).tier == some .lower
#guard cap .lower (.undertaking 450000000) == 10000000
-- EDPB Example 8c: a municipality (not an undertaking), Art. 44, no national rule: EUR 20 million.
#guard (Infringement.article 44).tier == some .upper
#guard cap .upper (.publicAuthority none) == 20000000
-- A public body in a Member State that excludes fines (e.g. § 43(3) BDSG in Germany): 0.
#guard cap .upper (.publicAuthority (some 0)) == 0
-- A national cap above the GDPR amount does not raise it.
#guard cap .lower (.publicAuthority (some 50000000)) == 10000000
-- A non-profit association (not an undertaking): fixed amounts only.
#guard cap .upper .nonUndertaking == 20000000

/-! ## Art. 83(3): linked infringements -/

-- Missing security (Art. 32), late breach notification (Art. 33) and unanswered access
-- requests (Art. 15), same processing, turnover EUR 1 billion: the gravest is Art. 15, so the
-- total is capped at EUR 40 million, not 20 + 20 + 40.
#guard totalCap [.article 32, .article 33, .article 15] (.undertaking 1000000000) == 40000000
#guard totalLawful [.article 32, .article 33, .article 15] (.undertaking 1000000000) 40000000
#guard !totalLawful [.article 32, .article 33, .article 15] (.undertaking 1000000000) 40000001
-- Only Art. 83(4) infringements: EUR 20 million.
#guard totalCap [.article 32, .article 33] (.undertaking 1000000000) == 20000000
-- Art. 24 is not listed in Art. 83(4) to (6).
#guard (Infringement.article 24).tier == none
#guard totalCap [.article 24] (.undertaking 1000000000) == 0
-- Non-compliance with an order (Art. 83(6)).
#guard Infringement.order58_2.tier == some .upper

/-! ## EDPB 04/2022 step 2: starting amounts -/

-- Example 6a: supermarket, EUR 450 million, Art. 12, low seriousness: legal maximum EUR
-- 20 million, starting amount 0 to 2 million, adjusted by 40 to 100 %: 0 to 2 million (the
-- authority chose 90 %).
#guard startingRange .upper (.undertaking 450000000) .low == (0, 2000000)
-- Example 6b: dating app, EUR 500 000, Arts. 5 and 9, high seriousness: 4 to 20 million,
-- adjusted by 0.2 to 0.4 %: EUR 8 000 to 80 000 (the authority chose 0.25 %, i.e. 10 000 to
-- 50 000 on the unadjusted range).
#guard startingRange .upper (.undertaking 500000) .high == (8000, 80000)
-- EUR 10 billion, medium seriousness: 10 to 20 % of EUR 400 million, no adjustment.
#guard startingRange .upper (.undertaking 10000000000) .medium == (40000000, 80000000)
-- EUR 100 million (tier 50m-100m: 8 to 20 %), high: 20 to 100 % of 20 million, then adjusted.
#guard startingRange .upper (.undertaking 100000000) .high == (320000, 4000000)
-- Public body without national rule, medium: 2 to 4 million.
#guard startingRange .upper (.publicAuthority none) .medium == (2000000, 4000000)

end EuLaw.GDPR.RightsFinesTests
