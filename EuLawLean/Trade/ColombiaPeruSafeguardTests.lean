import EuLawLean.Trade.ColombiaPeruSafeguard

/-!
# Tests: Regulation (EU) No 19/2013 on the safeguard clause and the banana stabilisation mechanism

Concrete cases for the definitions and the transitional period (Art. 1), the safeguard
conditions and the duty cap (Art. 2), monitoring (Art. 3), initiation and the investigation
clocks (Arts. 4 and 5), prior surveillance (Art. 6), provisional measures (Art. 7),
termination and definitive measures (Arts. 8 and 9), duration caps (Art. 10), outermost
regions (Art. 11), confidentiality (Art. 12), reporting clocks (Art. 13), committee
procedures (Art. 14), the Annex trigger volumes and the banana suspension (Art. 15),
implementing rules (Art. 16) and entry into force (Art. 17).
-/

namespace EuLaw.Trade.ColombiaPeruSafeguard

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions

/-! ## Art. 1: definitions, parties, transitional period -/

#guard Party.all.length == 3
#guard (Party.colombia ≠ Party.ecuador) == true
#guard transitionalPeriodYears 9 == 10
#guard transitionalPeriodYears 10 == 13
#guard transitionalPeriodYears 17 == 20
example : transitionalPeriodYears 9 ≤ transitionalPeriodYears 12 :=
  transitionalPeriodYears_mono (by decide)
#guard threatOfSeriousInjury false == false
#guard threatOfSeriousInjury true == true

/-! ## Art. 2: safeguard conditions and measure forms -/

-- A product from Ecuador, imports up relative to Union production, threatening injury: met.
#guard SafeguardGrounds.met ⟨.ecuador, false, true, false, true⟩ == true
-- No increase in either sense: not met even with actual injury.
#guard SafeguardGrounds.met ⟨.peru, false, false, true, true⟩ == false
-- Increase in absolute terms alone suffices for the "increased quantities" condition.
#guard SafeguardGrounds.increased ⟨.colombia, true, false, true, true⟩ == true
-- The Art. 2(2)(b) cap is the lesser of the MFN applied rate and the base rate.
#guard dutyCap 700 900 == 700
#guard dutyCap 900 700 == 700
#guard dutyCap 500 500 == 500

/-! ## Art. 3: monitoring -/

#guard monitoredBananaParties == Party.all
#guard monitoringExtensionOk false == false
#guard monitoringExtensionOk true == true
#guard monitoringReportMonths == 12
#guard titleIXMonitored == true

/-! ## Art. 4: initiation within one month -/

-- Request received Friday 1 March 2013: the one-month period ends Monday 1 April 2013.
#guard initiatedInTime [] ⟨2013, 3, 1⟩ ⟨2013, 4, 1⟩ == true
#guard initiatedInTime [] ⟨2013, 3, 1⟩ ⟨2013, 4, 2⟩ == false
#guard requestContents.length == 8
#guard surgeConcentrated true false == true
#guard surgeConcentrated false true == true
#guard surgeConcentrated false false == false

/-! ## Art. 5: investigation clocks -/

-- Initiation published Thursday 1 August 2013: six months end Saturday 1 February 2014, moved
-- to Monday 3 February 2014; the extended deadline (nine months) is Thursday 1 May 2014.
#guard investigationDeadline [] ⟨2013, 8, 1⟩ == (⟨2014, 2, 3⟩ : Date).toDays
#guard investigationDeadlineExtended [] ⟨2013, 8, 1⟩ == (⟨2014, 5, 1⟩ : Date).toDays
#guard investigationDeadline [] ⟨2013, 8, 1⟩ ≤ investigationDeadlineExtended [] ⟨2013, 8, 1⟩
#guard investigationMonths + investigationExtensionMonths == 9
#guard investigationFactors.length == 8
#guard notifiedInWriting .colombia == true
#guard notifiedInWriting .peru == true
#guard notifiedInWriting .ecuador == true

example : investigationDeadline [] ⟨2013, 8, 1⟩ ≤ investigationDeadlineExtended [] ⟨2013, 8, 1⟩ := by
  exact investigationDeadline_le_extended [] (by decide)

/-! ## Art. 6: prior surveillance, twelve months at most -/

#guard surveillanceGround true false == true
#guard surveillanceGround false true == true
#guard surveillanceGround false false == false
#guard surveillanceMonths == 12
-- Introduced Friday 2 August 2013: twelve months end Saturday 2 August 2014, moved to
-- Monday 4 August 2014.
#guard surveillanceEnd [] ⟨2013, 8, 2⟩ == (⟨2014, 8, 4⟩ : Date).toDays
#guard surveillanceEnd [] ⟨2013, 8, 2⟩ ≥ ((⟨2013, 8, 2⟩ : Date).addMonths 12).toDays

/-! ## Art. 7: provisional measures -/

#guard provisionalMaxDays == 200
#guard provisionalMaxDays ≤ totalMaxYears * 366
-- A Member State request on Monday 4 August 2014: five working days end Monday 11 August 2014.
#guard provisionalDecisionDeadline [] ⟨2014, 8, 4⟩ == (⟨2014, 8, 11⟩ : Date).toDays
#guard provisionalDecisionDeadline [] ⟨2014, 8, 4⟩ ≥ (⟨2014, 8, 4⟩ : Date).toDays + 5
#guard refundAutomatic false true == true
#guard refundAutomatic true true == false

/-! ## Arts. 8 and 9: termination and definitive measures -/

#guard terminationProcedure == .examination
#guard definitiveProcedure == .examination
#guard terminationReport true true true == true
#guard terminationReport true false true == false
#guard consultationDays == 45
-- Invitation on Monday 4 August 2014: 45 days end Thursday 18 September 2014 (working day).
#guard consultationDeadline [] ⟨2014, 8, 4⟩ == (⟨2014, 9, 18⟩ : Date).toDays
#guard mayImposeDefinitive true == false
#guard mayImposeDefinitive false == true

/-! ## Art. 10: duration caps and re-application -/

#guard initialYears + maxExtensionYears == totalMaxYears
#guard totalMaxYears == 4
#guard extensionJustified true true == true
#guard extensionJustified true false == false
#guard withinTransitionalPeriod ⟨2023, 8, 1⟩ ⟨2023, 8, 1⟩ == true
#guard withinTransitionalPeriod ⟨2023, 8, 2⟩ ⟨2023, 8, 1⟩ == false
#guard reapplicationOk 4 1 2 false == true
#guard reapplicationOk 4 1 2 true == false
#guard reapplicationOk 4 1 3 false == false
#guard reapplicationOk 4 0 2 false == false

/-! ## Art. 11: outermost regions -/

#guard outermostSafeguard true false true == true
#guard outermostSafeguard false true true == true
#guard outermostSafeguard true true false == false

/-! ## Art. 12: confidentiality -/

#guard disclosureOk (confidential true) false == false
#guard disclosureOk (confidential true) true == true
#guard disclosureOk (confidential false) false == true
#guard purposeLimited false == false

/-! ## Art. 13: report clocks -/

#guard reportMonths == 12
#guard parliamentInviteMonths == 1
#guard publicationMonths == 3
-- Report submitted Thursday 1 August 2013: the one-month invitation window (ends Monday
-- 2 September 2013) closes before the three-month publication deadline (Friday 1 November
-- 2013).
#guard inviteDeadline [] ⟨2013, 8, 1⟩ == (⟨2013, 9, 2⟩ : Date).toDays
#guard publicationDeadline [] ⟨2013, 8, 1⟩ == (⟨2013, 11, 1⟩ : Date).toDays
#guard inviteDeadline [] ⟨2013, 8, 1⟩ ≤ publicationDeadline [] ⟨2013, 8, 1⟩
example : inviteDeadline [] ⟨2013, 8, 1⟩ ≤ publicationDeadline [] ⟨2013, 8, 1⟩ :=
  inviteDeadline_le_publication [] (by decide)

/-! ## Art. 14: committee procedures -/

#guard procedureArticle .advisory == 4
#guard procedureArticle .examination == 5
#guard procedureArticle .urgency == 8
#guard (procedureArticle .advisory ≠ procedureArticle .urgency) == true
#guard urgencyValidityMonths == 6
#guard Comitology.art8RemainsInForce true .negative == false
#guard Comitology.art8RemainsInForce true .positive == true

/-! ## Art. 15 and the Annex: trigger volumes, alert, suspension -/

#guard triggerVolume 2017 .colombia == some 1822500
#guard triggerVolume 2017 .peru == some 93750
#guard triggerVolume 2017 .ecuador == some 1801788
#guard triggerVolume 2018 .colombia == some 1890000
#guard triggerVolume 2018 .peru == some 97500
#guard triggerVolume 2018 .ecuador == some 1880127
#guard triggerVolume 2019 .colombia == some 1957500
#guard triggerVolume 2019 .peru == some 101250
#guard triggerVolume 2019 .ecuador == some 1957500
#guard triggerVolume 2020 .colombia == none
#guard triggerVolume 2020 .peru == none
#guard triggerVolume 2020 .ecuador == none
#guard triggerVolume 2016 .ecuador == none
#guard triggerVolume 2019 .colombia == triggerVolume 2019 .ecuador
#guard stagingCategory .colombia == "BA"
#guard stagingCategory .peru == "BA"
#guard stagingCategory .ecuador == "SP1"
#guard bananaCNHeading == 8039010
#guard mechanismEnd == ⟨2019, 12, 31⟩
#guard bananaMeasureApplicable ⟨2019, 12, 31⟩ == true
#guard bananaMeasureApplicable ⟨2020, 1, 1⟩ == false

-- Trigger volumes strictly increase year over year for each party.
example (p : Party) :
    (triggerVolume 2017 p).getD 0 < (triggerVolume 2018 p).getD 0 ∧
    (triggerVolume 2018 p).getD 0 < (triggerVolume 2019 p).getD 0 :=
  trigger_strictly_increasing p

-- Art. 15(2a): 80 % alert. Colombia 2017: exactly 1 458 000 tonnes alerts, one tonne less not.
#guard alertThresholdBp == 8000
#guard alertTriggered 1458000 1822500 == true
#guard alertTriggered 1457999 1822500 == false
-- Peru 2019: 80 % of 101 250 is 81 000 exactly.
#guard alertTriggered 81000 101250 == true
#guard alertTriggered 80999 101250 == false
-- Reaching the trigger always fires the alert.
#guard alertTriggered 1822500 1822500 == true
example : alertTriggered 1822500 1822500 = true := alert_when_trigger_met (by decide)
example {i j t : Nat} (h : i ≤ j) (ha : alertTriggered i t = true) :
    alertTriggered j t = true := alertTriggered_mono h ha

-- Art. 15(2): suspension limits. From 15 January 2019, 90 days (three months) fit and stay in
-- the year; from 15 October 2019, 90 days fit the three-month cap but not the calendar year.
#guard suspensionLengthOk ⟨2019, 1, 15⟩ 90 == true
#guard suspensionWithinYear ⟨2019, 1, 15⟩ 90 2019 == true
#guard suspensionLengthOk ⟨2019, 10, 15⟩ 90 == true
#guard suspensionWithinYear ⟨2019, 10, 15⟩ 90 2019 == false
#guard suspensionWithinYear ⟨2019, 10, 15⟩ 78 2019 == true
#guard suspensionWithinYear ⟨2019, 10, 15⟩ 79 2019 == false

-- Art. 15(4): the suspended rate is the lesser of base and MFN; same rule as Art. 2(2)(b).
#guard suspendedRate 80 120 == 80
#guard suspendedRate 120 80 == 80
#guard dutyCap 120 80 == suspendedRate 80 120

-- Art. 15(6): no simultaneous Chapter I and Chapter II measures.
#guard notSimultaneous true true == false
#guard notSimultaneous true false == true
#guard notSimultaneous false true == true
#guard consultationsImmediate true == true

/-! ## Art. 16: implementing rules -/

#guard customsCodeArticle == "247a"
#guard implementingRuleTargets.length == 3

/-! ## Art. 17: entry into force and application dates -/

#guard published == ⟨2013, 1, 19⟩
#guard inForce == ⟨2013, 1, 22⟩
#guard agreementApplication .peru == ⟨2013, 3, 1⟩
#guard agreementApplication .colombia == ⟨2013, 8, 1⟩
#guard agreementApplication .ecuador == ⟨2017, 1, 1⟩
#guard inForce ≤ agreementApplication .peru
#guard inForce ≤ agreementApplication .colombia
#guard inForce ≤ agreementApplication .ecuador
#guard transitionalPeriodEnd .colombia == ⟨2023, 8, 1⟩
#guard transitionalPeriodEnd .peru == ⟨2023, 3, 1⟩
#guard transitionalPeriodEnd .ecuador == ⟨2027, 1, 1⟩
#guard directlyApplicable == true

end EuLaw.Trade.ColombiaPeruSafeguard
