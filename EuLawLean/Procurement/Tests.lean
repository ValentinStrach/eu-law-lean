import EuLawLean.Procurement.Thresholds
import EuLawLean.Procurement.Value
import EuLawLean.Procurement.TimeLimits
import EuLawLean.Procurement.Exclusion
import EuLawLean.Procurement.Award
import EuLawLean.Procurement.Modification
import EuLawLean.Procurement.InHouse

/-!
# Directive 2014/24/EU: realistic procurements, end to end

Each scenario chains the modules: estimated value (Art. 5), threshold (Art. 4, 2026-2027
values of Delegated Regulation 2025/2152), time limits (Arts. 27 to 29 with Regulation
1182/71), exclusion (Art. 57), award (Arts. 67, 69) and later modifications (Art. 72).
Holidays are illustrative (25, 26 December, 1 January; Easter Monday 29 March 2027).
-/

namespace EuLaw.Procurement.Tests

open EuLaw.Time EuLaw.Procurement EuLaw.Procurement.Value EuLaw.Procurement.TimeLimits
open EuLaw.Procurement.Modification

def holidays : List Date :=
  [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩, ⟨2027, 3, 29⟩]

/-! ## 1. School canteen catering for a city (sub-central, services) -/

-- 3 years at EUR 70 000, one optional renewal year: EUR 280 000 >= 216 000.
def catering : Estimate := { base := 210000, renewals := [70000] }
def cateringP : Procurement := ⟨.services, .subCentral, false, true⟩
#guard catering.value = 280000
#guard thresholdsAt ⟨2026, 12, 10⟩ == some thresholds2026
#guard Estimate.covered thresholds2026 cateringP catering
-- Open procedure, notice sent Friday 18 December 2026, electronic submission: 30 days end on
-- Sunday 17 January 2027, so Monday 18 January 2027.
#guard minDays .openProcedure .tenders { electronic := true } == some 30
#guard earliestDeadlineDate holidays ⟨2026, 12, 18⟩ 30 == ⟨2027, 1, 18⟩
-- The city wanted Friday 15 January: too early.
#guard !compliant holidays .openProcedure .tenders { electronic := true }
  ⟨2026, 12, 18⟩ ⟨2027, 1, 15⟩

/-! ## 2. Regional hospital building (works, restricted procedure, lots) -/

def hospitalLots : List Lot :=
  [⟨3200000, false⟩, ⟨1800000, false⟩, ⟨900000, false⟩, ⟨450000, true⟩, ⟨350000, true⟩]
-- Aggregate EUR 6 700 000 >= 5 404 000: every lot is covered unless validly exempted; the two
-- exempt lots (800 000, 11.9 %) are under EUR 1m each and under 20 %.
#guard aggregate hospitalLots = 6700000
#guard smallLotsOk .works hospitalLots
#guard lotCovered thresholds2026 ⟨.works, .subCentral, false, true⟩ hospitalLots ⟨900000, false⟩
-- Restricted procedure: notice sent Monday 1 March 2027, requests 30 days: Wednesday 31 March
-- 2027. Invitations sent Tuesday 6 April 2027, tenders 30 - 5 = 25 days: Saturday 1 May 2027,
-- so Monday 3 May 2027 (1 May is also a holiday in most Member States).
#guard earliestDeadlineDate holidays ⟨2027, 3, 1⟩ 30 == ⟨2027, 3, 31⟩
#guard earliestDeadlineDate holidays ⟨2027, 4, 6⟩ 25 == ⟨2027, 5, 3⟩
-- With a PIN published in October 2026: 10 days from 6 April: Friday 16 April 2027.
#guard minDays .restricted .tenders { pin := true, electronic := true } == some 10
#guard earliestDeadlineDate holidays ⟨2027, 4, 6⟩ 10 == ⟨2027, 4, 16⟩
-- Easter Monday: 7 days from Monday 22 March 2027 end on Monday 29 March (holiday): Tuesday.
#guard earliestDeadlineDate holidays ⟨2027, 3, 22⟩ 7 == ⟨2027, 3, 30⟩

/-! ## 3. Exclusion of a bidder in the hospital procedure -/

-- One candidate's manager was convicted of fraud on 2 February 2024; no self-cleaning.
def fraudCase : Exclusion.Case :=
  { ground := .fraud, eventDate := ⟨2024, 2, 2⟩, today := ⟨2027, 3, 31⟩ }
#guard Exclusion.outcome fraudCase == .mustExclude

/-! ## 4. Award of the catering contract -/

def bidA : Award.Tender := { name := "A", price := 260000, quality := 700 }
def bidB : Award.Tender := { name := "B", price := 275000, quality := 850 }
def bidC : Award.Tender := { name := "C", price := 190000, quality := 500 }
-- 40 % price / 60 % quality: B wins (C is cheapest but weakest).
#guard (Award.winner (.bestPriceQuality 400) [bidA, bidB, bidC]).map (·.name) == some "B"
-- C is more than 20 % below the average of A and B (267 500): ask for an explanation.
#guard Award.appearsAbnormallyLow 20 [260000, 275000] 190000

/-! ## 5. Modifications of the hospital lot 1 contract -/

def lot1 : Contract :=
  { procurement := ⟨.works, .subCentral, false, true⟩, initialValue := 3200000 }
-- De minimis: 15 % of 3.2m = 480 000 (below the works threshold): EUR 470 000 fits.
#guard allowed thresholds2026 lot1 (.deMinimis [470000] false)
#guard !allowed thresholds2026 lot1 (.deMinimis [480000] false)
-- Asbestos discovered: EUR 1 500 000 under Art. 72(1)(c) (46.9 %), with an OJ notice.
#guard allowed thresholds2026 lot1 (.unforeseen true false 1500000)
#guard !allowed thresholds2026 lot1 (.unforeseen true false 1700000)

end EuLaw.Procurement.Tests
