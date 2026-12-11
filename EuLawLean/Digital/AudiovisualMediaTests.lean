import EuLawLean.Digital.AudiovisualMedia

/-!
# Tests for Directive 2010/13/EU (Audiovisual Media Services Directive)

Providers, catalogues and schedules are illustrative. Holiday lists are empty (weekends only).
-/

namespace EuLaw.Digital.AudiovisualMediaTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Digital.AudiovisualMedia
open EuLaw.Institutions (MemberState)

/-! ## Scope (Art. 1(1)(a) and (aa)) -/

-- A broadcaster's streaming service with editorial responsibility: AVMS, not VSP.
def streaming : Service := ⟨true, true, true, true, true, true, true⟩
-- A platform of user-generated videos organised by algorithms: VSP, not AVMS.
def platform : Service := ⟨true, false, true, false, true, true, true⟩
#guard isAVMS streaming && !isVSP streaming
#guard isVSP platform && !isAVMS platform

/-! ## Jurisdiction (Art. 2) -/

-- Art. 2(3)(a): head office and editorial decisions in Ireland.
def irish : Provider :=
  { headOffice := .ms .ireland, editorial := .ms .ireland, workforce := fun _ => false,
    firstActivity := none, stableLink := false, uplink := none, capacity := none,
    treatyEstablishment := none }
#guard jurisdiction irish = some .ireland

-- Art. 2(3)(b): head office in Germany, editorial decisions in France.
def deFr (wDe wFr : Bool) : Provider :=
  { headOffice := .ms .germany, editorial := .ms .france,
    workforce := fun m => (m == .germany && wDe) || (m == .france && wFr),
    firstActivity := some .luxembourg, stableLink := true, uplink := none, capacity := none,
    treatyEstablishment := none }
-- Workforce in France only: France.
#guard art2_3 (deFr false true) = some .france
-- Workforce in Germany only: Germany.
#guard art2_3 (deFr true false) = some .germany
-- Workforce in both: head office, Germany (counterexample: editorial decisions do not decide).
#guard art2_3 (deFr true true) = some .germany
-- Workforce in neither: first activity in Luxembourg with a stable link.
#guard art2_3 (deFr false false) = some .luxembourg
#guard art2_3 { deFr false false with stableLink := false } = none

-- Art. 2(3)(c): head office in the Netherlands, decisions in a third country.
def nlThird (w : Bool) : Provider :=
  { headOffice := .ms .netherlands, editorial := .thirdCountry,
    workforce := fun m => m == .netherlands && w, firstActivity := none, stableLink := false,
    uplink := some .france, capacity := some .luxembourg, treatyEstablishment := none }
#guard jurisdiction (nlThird true) = some .netherlands
-- Without the workforce, Art. 2(4)(a): the up-link in France.
#guard jurisdiction (nlThird false) = some .france
-- Art. 2(4)(b): no up-link, satellite capacity of Luxembourg.
#guard jurisdiction { nlThird false with uplink := none } = some .luxembourg
-- Art. 2(5): no satellite either.
def cyprusOnly : Provider :=
  { nlThird false with uplink := none, capacity := none, treatyEstablishment := some .cyprus }
#guard jurisdiction cyprusOnly = some .cyprus

-- Art. 2(6): a service exclusively for third countries and not received in the Union.
#guard !directiveApplies true false
#guard directiveApplies true true

-- Art. 2(5c): ERGA opinion requested on Monday 2 March 2026, due 15 working days later.
#guard Date.ofDays (ergaOpinionDue [] ⟨2026, 3, 2⟩) = ⟨2026, 3, 23⟩

/-! ## Derogations (Art. 3) -/

-- Art. 3(2): hatred speech, notified; Commission receipt Monday 2 March 2026.
def hatred : Derogation :=
  { ground := .incitement, manifestSeriousGrave := true, priorOccasions := 2, notified := true,
    rightsOfDefence := true, commissionReceipt := ⟨2026, 3, 2⟩, amicableSettlement := false,
    measureDate := ⟨2026, 4, 3⟩ }
#guard periodEndDate [] ⟨2026, 3, 2⟩ (.months 1) = ⟨2026, 4, 2⟩
#guard art3_2Allowed [] hatred
-- On the last day of the consultation month: too early.
#guard !art3_2Allowed [] { hatred with measureDate := ⟨2026, 4, 2⟩ }
-- One prior occasion is not enough under Art. 3(2).
#guard !art3_2Allowed [] { hatred with priorOccasions := 1 }
-- Amicable settlement.
#guard !art3_2Allowed [] { hatred with amicableSettlement := true }
-- Art. 3(3): public security needs only one prior occasion and no consultation.
def security : Derogation := { hatred with ground := .publicSecurity, priorOccasions := 1 }
#guard art3_3Allowed security
#guard !art3_2Allowed [] security
#guard !art3_3Allowed { security with priorOccasions := 0 }
-- Art. 3(5): urgent case, infringement Saturday 10 January 2026; the month ends 10 February.
def urgent : Derogation :=
  { security with priorOccasions := 0, notified := false, measureDate := ⟨2026, 2, 10⟩ }
#guard derogationAllowed [] urgent ⟨2026, 1, 10⟩ true
#guard !derogationAllowed [] urgent ⟨2026, 1, 10⟩ false
#guard !derogationAllowed [] { urgent with measureDate := ⟨2026, 2, 11⟩ } ⟨2026, 1, 10⟩ true
-- Art. 3(5) does not relax Art. 3(2).
#guard !derogationAllowed [] { urgent with ground := .publicHealth } ⟨2026, 1, 10⟩ true
-- Commission decision: notification received Friday 15 May 2026, three months end Saturday
-- 15 August 2026, extended to Monday 17 August.
#guard Date.ofDays (decisionDeadline [] ⟨2026, 5, 15⟩ 0) = ⟨2026, 8, 17⟩
-- Art. 3(6): request 1 June, information on 20 June: 19 days; on 1 August: capped at 30 days.
#guard suspensionDays ⟨2026, 6, 1⟩ ⟨2026, 6, 20⟩ = 19
#guard suspensionDays ⟨2026, 6, 1⟩ ⟨2026, 8, 1⟩ = 30
#guard Date.ofDays (decisionDeadline [] ⟨2026, 5, 15⟩ 19) = ⟨2026, 9, 3⟩
#guard (Date.ofDays (decisionDeadline [] ⟨2026, 5, 15⟩ 19)).weekday = .thursday
#guard requestTimely [] ⟨2026, 5, 15⟩ ⟨2026, 6, 15⟩
#guard !requestTimely [] ⟨2026, 5, 15⟩ ⟨2026, 6, 16⟩

/-! ## Minors (Art. 6a) -/

#guard art6aCompliant ⟨true, true, false, false, false, true⟩
#guard !art6aCompliant ⟨true, true, true, false, false, true⟩
#guard !art6aCompliant ⟨true, true, false, false, true, true⟩
#guard art6aCompliant ⟨false, false, false, false, false, false⟩

/-! ## European works on demand (Art. 13) -/

-- Illustrative thresholds: EUR 2 million turnover, 1 % audience.
def th : LowThresholds := ⟨200000000, 100⟩
def cat : Catalogue := ⟨300, 1000, true, 50000000000, 900, false⟩
#guard art13Compliant th cat
-- 299 European titles of 1000: below 30 %.
#guard !art13Compliant th { cat with europeanTitles := 299 }
-- Without prominence.
#guard !art13Compliant th { cat with prominence := false }
-- Low audience (0.5 %): exempt.
#guard art13Compliant th { cat with europeanTitles := 0, audienceBp := 50 }
-- Low turnover.
#guard art13Compliant th { cat with europeanTitles := 0, turnoverCents := 150000000 }
-- Counterexample: adding a non-European title can break the share (3 of 10, then 3 of 11).
#guard meetsShare 30 3 10 && !meetsShare 30 3 11

/-! ## Television quotas (Arts. 16 and 17) -/

def general : Broadcaster := ⟨false, false, false⟩
def localTv : Broadcaster := ⟨true, false, false⟩
-- 10 000 minutes, 2 000 of news and sport.
def year : Transmission := ⟨10000, 2000, 4100, 800, 100000000, 10000000⟩
#guard year.qualifying = 8000
#guard art16Compliant general true 0 year
-- Exactly half (4 000 of 8 000) is not a majority.
#guard !art16Compliant general true 0 { year with europeanMin := 4000 }
-- Not attainable; 1988 average 45 %, 3 600 of 8 000 = 45 %.
#guard art16Compliant general false 4500 { year with europeanMin := 3600 }
#guard !art16Compliant general false 4500 { year with europeanMin := 3599 }
-- Art. 18: a local channel outside any national network.
#guard art16Compliant localTv true 0 { year with europeanMin := 0 }
#guard art16ReferenceYear .greece = 1990 && art16ReferenceYear .portugal = 1990
#guard art16ReferenceYear .germany = 1988
-- Art. 17: 800 of 8 000 minutes is 10 %; on budget, 10 %.
#guard art17Compliant general .transmissionTime year
#guard !art17Compliant general .transmissionTime { year with independentMin := 799 }
#guard art17Compliant general .programmingBudget { year with independentMin := 0 }

/-! ## Interruptions (Art. 20(2)) -/

#guard maxInterruptions .cinematographicWork 100 = some 3
#guard maxInterruptions .tvFilm 30 = some 1
#guard maxInterruptions .tvFilm 29 = some 0
#guard maxInterruptions .news 60 = some 2
-- Children's programmes: 30 minutes exactly gives none, 31 one, 59 one, 60 two.
#guard maxInterruptions .children 30 = some 0
#guard maxInterruptions .children 31 = some 1
#guard maxInterruptions .children 59 = some 1
#guard maxInterruptions .children 60 = some 2
#guard maxInterruptions .religiousService 90 = some 0
#guard maxInterruptions .seriesOrDocumentary 45 = none
#guard !teleshoppingAllowed .children && teleshoppingAllowed .news

/-! ## Advertising limits (Art. 23) -/

-- Twelve five-minute spots between 20.00 and 21.00: 60 minutes in one hour, compliant because
-- the limit is per window (72 minutes in 18.00 to 24.00), not per hour.
def eveningHour : List Spot :=
  (List.range 12).map (fun i => ⟨20 * 3600 + i * 300, 300, .advertising⟩)
#guard countedIn sixPM midnight eveningHour = 3600
#guard art23Compliant eveningHour
-- 73 minutes in the evening: above 20 % of six hours.
def evening73 : List Spot := ⟨19 * 3600, 73 * 60, .teleshopping⟩ :: []
#guard !art23Compliant evening73
#guard art23Compliant [⟨19 * 3600, 72 * 60, .teleshopping⟩]
-- Day window: 144 minutes allowed, 145 not.
#guard art23Compliant [⟨8 * 3600, 144 * 60, .advertising⟩]
#guard !art23Compliant [⟨8 * 3600, 145 * 60, .advertising⟩]
-- Excluded: sponsorship, self-promotion, product placement, neutral frames.
def excludedOnly : List Spot :=
  [⟨19 * 3600, 600 * 60, .sponsorship⟩, ⟨20 * 3600, 600, .neutralFrame⟩,
   ⟨21 * 3600, 3000, .selfPromotion⟩, ⟨22 * 3600, 3000, .productPlacement⟩]
#guard art23Compliant excludedOnly
-- Night: four hours of teleshopping from 1.00 are not limited by Art. 23.
#guard art23Compliant [⟨1 * 3600, 4 * 3600, .teleshopping⟩]
-- Arts. 25 and 26: a teleshopping channel is outside Arts. 20 and 23.
#guard !arts20_23Apply ⟨false, true, false⟩ && arts20_23Apply general
#guard art23Applies ⟨false, true, false⟩ evening73 && !art23Applies general evening73

/-! ## Right of reply (Art. 28) -/

#guard !mayRejectReply ⟨true, true, false, false, false⟩
#guard mayRejectReply ⟨true, true, false, true, false⟩
#guard mayRejectReply ⟨true, false, false, false, false⟩

/-! ## Video-sharing platforms (Arts. 28a and 28b) -/

def vsp0 : VSPProvider :=
  { established := none, parent := none, subsidiaries := [.ireland, .netherlands],
    firstSubsidiary := some .ireland, subsidiaryLink := true, group := [.germany],
    firstGroup := none, groupLink := false }
#guard vspJurisdiction { vsp0 with established := some .luxembourg } = some .luxembourg
#guard vspJurisdiction { vsp0 with parent := some .france } = some .france
-- Subsidiaries in several Member States: the first activity with a stable link.
#guard vspJurisdiction vsp0 = some .ireland
#guard vspJurisdiction { vsp0 with subsidiaryLink := false } = none
-- No subsidiary: the group undertaking.
#guard vspJurisdiction { vsp0 with subsidiaries := [] } = some .germany
#guard art28bCompliant ⟨true, true, true, true, false⟩
#guard !art28bCompliant ⟨true, true, true, true, true⟩

-- Non-vacuity: a provider established under Art. 2(3), and a compliant day of advertising.
example : EstablishedIn irish .ireland := Or.inl ⟨rfl, rfl⟩
example : ∃ s : List Spot, art23Compliant s = true ∧ 0 < countedIn sixPM midnight s :=
  ⟨eveningHour, by decide, by decide⟩

end EuLaw.Digital.AudiovisualMediaTests
