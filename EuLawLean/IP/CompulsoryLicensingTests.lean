import EuLawLean.IP.CompulsoryLicensing

/-!
# Tests: Regulation (EU) 2025/2645 compulsory licensing for crisis management

Realistic scenarios checked with `#guard` and `by decide`. Holiday lists other than weekends are
given explicitly where relevant.
-/

namespace EuLaw.IP.CompulsoryLicensing.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.IP.CompulsoryLicensing

/-- Day number of a date, to compare with computed deadlines. -/
def d (y m dd : Nat) : Nat := Date.toDays ⟨y, m, dd⟩

/-! ## Entry into force and evaluation dates (Arts. 25 and 26) -/

-- Art. 26: published 30 December 2025, entry into force 19 January 2026.
#guard entryIntoForce == ⟨2026, 1, 19⟩
#guard published == ⟨2025, 12, 30⟩
#guard adopted == ⟨2025, 12, 16⟩
example : entryIntoForce = ⟨2026, 1, 19⟩ := by decide
example : adopted < published ∧ published < entryIntoForce := by decide

-- Art. 25: first five-year report by 19 January 2031; evaluation 36 months after the first grant.
#guard fiveYearReport 1 == ⟨2031, 1, 19⟩
#guard firstAnnexAssessmentDeadline == ⟨2027, 12, 31⟩
example : fiveYearReport 2 = ⟨2036, 1, 19⟩ := by decide
example : evaluationDeadline ⟨2028, 6, 30⟩ = ⟨2031, 6, 30⟩ := by decide

/-! ## Granting conditions and licence requirements (Arts. 4 and 5) -/

def conds : GrantConditions :=
  { crisisDeclared := true, useRequired := true, lastResort := true, rightHolderHeard := true }

-- Art. 4: all four conditions met.
#guard conds.fulfilled
-- Art. 4(c): a voluntary agreement that could ensure access defeats the last-resort condition.
#guard !({ conds with lastResort := false } : GrantConditions).fulfilled
-- Art. 4(d): no hearing, no licence.
#guard !({ conds with rightHolderHeard := false } : GrantConditions).fulfilled
-- Art. 4(a), (b).
#guard !({ conds with crisisDeclared := false } : GrantConditions).fulfilled
#guard !({ conds with useRequired := false } : GrantConditions).fulfilled

-- Art. 5(1)(g): a declared mode ending 30 June 2026; the licence expires from 1 July 2026.
def crisis : CrisisMode :=
  { mechanism := 1, declared := true, start := ⟨2026, 2, 2⟩, modeEnd := some ⟨2026, 6, 30⟩ }
#guard crisis.ongoing ⟨2026, 6, 30⟩
#guard !crisis.ongoing ⟨2026, 7, 1⟩
#guard LicenceTerms.expired crisis ⟨2026, 7, 1⟩
#guard !LicenceTerms.expired crisis ⟨2026, 6, 30⟩

-- Art. 5(2): a patent granted while the licence is valid is covered; a later one is not.
#guard coversGrantedPatent ⟨2026, 9, 1⟩ ⟨2027, 6, 30⟩
#guard !coversGrantedPatent ⟨2027, 7, 1⟩ ⟨2027, 6, 30⟩

-- Art. 6(6): the ad hoc advisory body never outlasts the crisis or emergency.
#guard adHocPeriodOk 90 90
#guard adHocPeriodOk 90 120
#guard !adHocPeriodOk 121 120

/-! ## Procedure (Art. 7) -/

def proc : Procedure :=
  { notice := ⟨2026, 2, 2⟩, opinionDeadline := ⟨2026, 2, 16⟩,
    commentsDeadline := ⟨2026, 3, 2⟩, grant := ⟨2026, 3, 16⟩ }

-- Art. 7: notice, opinion deadline, comments deadline, grant, in this order.
#guard proc.ordered
#guard !({ proc with commentsDeadline := ⟨2026, 1, 30⟩ } : Procedure).ordered
#guard !({ proc with grant := ⟨2026, 3, 1⟩ } : Procedure).ordered
example (p : Procedure) (h : p.ordered = true) : p.notice ≤ p.grant :=
  ordered_grant_after_notice p h

/-! ## Remuneration and licensee obligations (Arts. 9 and 10) -/

-- Art. 9(3): EUR 25 000.00 of remuneration (2 500 000 cents) is refunded in full when the
-- published application does not lead to a patent.
#guard refundEuroCents 2_500_000 false == 2_500_000
#guard refundEuroCents 2_500_000 true == 0
example (paid : Nat) : refundEuroCents paid false ≤ paid := refund_le_paid paid false

-- Art. 10(1)(a): the Art. 8(h) maximum quantity of 1 000 units.
#guard quantityWithinCap 1000 1000
#guard quantityWithinCap 999 1000
#guard !quantityWithinCap 1001 1000

def compliant : LicenseeObligations :=
  { withinMaxQuantity := true, unionSupplyOnly := true, labelled := true, recordsKept := true,
    distinguishable := true, packagingNoExport := true, websiteQuantities := true }

-- Art. 10(1) and (2): compliant licensee, no sanction; one breach, sanction available.
#guard compliant.compliant
#guard !sanctionAvailable compliant
#guard sanctionAvailable { compliant with recordsKept := false }

/-! ## Export ban and customs control (Arts. 11 and 12) -/

-- Art. 11: no export of products made under the licence.
#guard exportAllowed false
#guard !exportAllowed true

-- Art. 12(4)(a): 10 working days from the notification on Friday 2 January 2026 end on Friday
    -- 16 January 2026 (no holidays other than weekends).
#guard maintainRequestDeadline [] ⟨2026, 1, 2⟩ == d 2026 1 16
example (hol : List Date) (n : Date) : n.toDays + 10 ≤ maintainRequestDeadline hol n :=
  deadline_at_least_ten_days hol n

-- Art. 12(4): release rules for an export suspended on notification of 2 January 2026.
#guard releaseForExport [] ⟨2026, 1, 2⟩ none false true                    -- no request: release
#guard releaseForExport [] ⟨2026, 1, 2⟩ (some ⟨2026, 1, 20⟩) false true   -- late request: release
#guard !releaseForExport [] ⟨2026, 1, 2⟩ (some ⟨2026, 1, 9⟩) false true    -- timely request: no release
#guard releaseForExport [] ⟨2026, 1, 2⟩ (some ⟨2026, 1, 9⟩) true true     -- declared not licensed
#guard !releaseForExport [] ⟨2026, 1, 2⟩ none false false                -- formalities missing
-- Art. 12(5): non-compliant export is not released.
#guard !exportReleaseAuthorised true
#guard exportReleaseAuthorised false

/-! ## Termination (Art. 14) -/

-- Art. 14(3): mandatory termination when circumstances ceased and are unlikely to recur.
#guard mustTerminate true true
#guard !mustTerminate true false
-- Art. 14(3) second subparagraph: discretionary termination only on non-compliance.
#guard mayTerminateForNoncompliance false
#guard !mayTerminateForNoncompliance true

/-! ## Fines and periodic penalty payments (Arts. 15 and 16) -/

-- Art. 15(2): caps in euro cents, EUR 300 000 and EUR 50 000 for an SME.
#guard fineCap false == 30_000_000
#guard fineCap true == 5_000_000
example : fineCap true ≤ fineCap false := by decide
-- A fine of EUR 300 000 is within the general cap but not the SME cap.
example : 30_000_000 ≤ fineCap false := by decide
example : ¬ (30_000_000 ≤ fineCap true) := by decide
example : 5_000_000 ≤ fineCap true := by decide

-- Art. 16(2): daily periodic penalty on an average daily turnover of EUR 1 000 000
    -- (100 000 000 cents): 1,5 % = EUR 15 000; SME 0,5 % = EUR 5 000.
#guard periodicPenaltyEuroCents 100_000_000 penaltyRateBp == 1_500_000
#guard periodicPenaltyEuroCents 100_000_000 smePenaltyRateBp == 500_000
example : periodicPenaltyEuroCents 100_000_000 smePenaltyRateBp ≤
    periodicPenaltyEuroCents 100_000_000 penaltyRateBp := by
  decide
example (t1 t2 : Nat) (h : t1 ≤ t2) :
    periodicPenaltyEuroCents t1 penaltyRateBp ≤ periodicPenaltyEuroCents t2 penaltyRateBp :=
  penalty_mono_turnover h penaltyRateBp
-- Art. 16(4): the definitive amount may be lower, never higher.
#guard definitiveMayBeLower 1_500_000 1_000_000
#guard !definitiveMayBeLower 1_500_000 1_600_000

/-! ## Limitation periods (Arts. 17 and 18) -/

-- Art. 17: infringement starting 19 January 2026, no interruptions, no suspension: the
    -- five-year period ends 19 January 2031.
def imp : ImpositionLimitation :=
  { start := ⟨2026, 1, 19⟩, interruptions := [], suspensionDays := 0 }
#guard imp.expiry == d 2031 1 19
#guard !imp.timeBarred ⟨2031, 1, 19⟩
#guard imp.timeBarred ⟨2031, 1, 20⟩
-- Art. 17(3): absolute ceiling of ten years, i.e. 19 January 2036 here.
#guard imp.expiry ≤ d 2036 1 19
-- Art. 17(4): a 30-day suspension extends the expiry by 30 days.
def impSusp : ImpositionLimitation := { imp with suspensionDays := 30 }
#guard impSusp.expiry == d 2031 1 19 + 30
-- An interruption on 1 June 2026 restarts the five-year period: expiry 1 June 2031.
def impInt : ImpositionLimitation :=
  { imp with interruptions := [⟨2026, 6, 1⟩] }
#guard impInt.expiry == d 2031 6 1
#guard impInt.expiry ≤ d 2036 1 19
example : imp.expiry ≤ impInt.expiry := by
  have hs : impInt.start.Valid := by decide
  have hi : ∀ i ∈ impInt.interruptions, i.Valid := by
    intro i hi
    simp only [impInt, List.mem_cons, List.mem_nil_iff, or_false] at hi
    subst hi
    decide
  have h := interruptions_extend impInt hs hi
  simpa only [impInt, imp] using h

-- Art. 18: final decision on 1 March 2031; enforcement possible until 1 March 2036.
def enf : EnforcementLimitation :=
  { finalDecision := ⟨2031, 3, 1⟩, interruptions := [], suspensionDays := 0 }
#guard enf.expiry == d 2036 3 1
#guard !enf.timeBarred ⟨2036, 3, 1⟩
#guard enf.timeBarred ⟨2036, 3, 2⟩
example : (Period.years enforcementLimitationYears).lastDay enf.finalDecision ≤ enf.expiry := by
  have hs : enf.finalDecision.Valid := by decide
  have hi : ∀ i ∈ enf.interruptions, i.Valid := by
    intro i hi
    simp only [enf, List.mem_nil_iff] at hi
  exact expiry_ge_five_years enf hs hi

/-! ## Right to be heard (Art. 19) -/

-- Art. 19(2): observations due at least 14 days after the notification of 2 February 2026
    -- (a Monday): the period ends on Monday 16 February 2026.
#guard observationsDeadline [] ⟨2026, 2, 2⟩ == d 2026 2 16
#guard observationsDeadline [] ⟨2026, 2, 2⟩ ≥ d 2026 2 2 + 14
example : observationsDeadline [] ⟨2026, 2, 2⟩ = d 2026 2 16 := by decide

/-! ## National licence reporting and Art. 24 insertions (Arts. 22 and 24) -/

def report : NationalLicenceReport :=
  { purposeAndLegalBasis := true, licenseeNameAddress := true, productsAndRights := true,
    remuneration := true, quantity := true, duration := true }

-- Art. 22(1)(a) to (f): all six items present.
#guard report.complete
#guard !({ report with remuneration := false } : NationalLicenceReport).complete
-- Art. 24: three articles inserted.
#guard insertedArticles.length == 3

end EuLaw.IP.CompulsoryLicensing.Tests
