import EuLawLean.Transport.ShipSecurity

/-!
# Regulation (EC) No 725/2004: concrete cases

Ships, routes and times are realistic illustrations; Member States are numbered (1 Greece,
2 Italy, 3 Finland, 4 Estonia); times in minutes from midnight of the first day.
-/

namespace EuLaw.Transport.ShipSecurityTests

open EuLaw.Time
open EuLaw.Transport.ShipSecurity
open EuLaw.Transport.PortSecurity (SecurityLevel)

/-! ## Art. 15: dates -/

-- Art. 15: published 29 April 2004, in force 19 May 2004, applicable from 1 July 2004.
#guard entryIntoForceDate == ⟨2004, 5, 19⟩
#guard decide (entryIntoForceDate < applicationDate)

/-! ## Art. 2: types of shipping -/

-- Art. 2(8): Patras (Greece) to Ancona (Italy) is international shipping.
#guard shippingOf (some 1) (some 2) == some .international
-- Art. 2(8): Helsinki to a port outside the Union is international too.
#guard shippingOf (some 3) none == some .international
-- Art. 2(9): Piraeus to Heraklion is domestic shipping.
#guard shippingOf (some 1) (some 1) == some .domestic
-- Art. 2(10): a ferry with a published timetable between two ports is scheduled; a single
-- port facility is not a service linking port facilities.
#guard isScheduled 2 true false
#guard isScheduled 3 false true
#guard !isScheduled 1 true true
#guard !isScheduled 2 false false

/-! ## Art. 3: scope -/

-- Fixtures.
/-- Art. 3(2): a Class A domestic ro-pax ferry. -/
def roPax : Ship := ⟨.passenger, 30000, true, false, true, some .A⟩
/-- Art. 3(3): a Class B island ferry. -/
def islandFerry : Ship := ⟨.passenger, 2500, true, false, true, some .B⟩
/-- Art. 3(1): a 45 000 GT bulk carrier. -/
def bulker : Ship := ⟨.cargo, 45000, true, false, true, none⟩
/-- Art. 3(7): a 450 GT coaster. -/
def coaster : Ship := ⟨.cargo, 450, true, false, true, none⟩
/-- Art. 3(7): a fishing vessel. -/
def trawler : Ship := ⟨.fishing, 1200, true, false, true, none⟩
/-- Art. 3(7): a ship of war. -/
def frigate : Ship := ⟨.warOrTroopship, 5000, true, false, false, none⟩
/-- Art. 3(7): a sailing ship carrying passengers, not mechanically propelled. -/
def tallShip : Ship := ⟨.passenger, 800, false, false, true, none⟩
/-- Art. 3(1): a mobile offshore drilling unit. -/
def rig : Ship := ⟨.drillingUnit, 20000, true, false, true, none⟩

-- Art. 3(1): a bulk carrier in international trade is covered from 1 July 2004.
#guard coverage bulker .international ⟨2004, 7, 1⟩ == .mandatory
#guard coverage bulker .international ⟨2004, 6, 30⟩ == .notYet
-- Art. 3(1): a mobile offshore drilling unit too.
#guard coverage rig .international ⟨2010, 1, 1⟩ == .mandatory
-- Art. 3(2): a Class A domestic ro-pax from 1 July 2005, not before.
#guard coverage roPax .domestic ⟨2005, 7, 1⟩ == .mandatory
#guard coverage roPax .domestic ⟨2005, 6, 30⟩ == .notYet
-- Art. 3(3): a Class B island ferry depends on the Member State's decision.
#guard coverage islandFerry .domestic ⟨2026, 1, 1⟩ == .memberStateDecision
#guard applies islandFerry .domestic ⟨2026, 1, 1⟩ true
#guard !applies islandFerry .domestic ⟨2026, 1, 1⟩ false
-- Art. 3(1): the same Class B ferry is covered when it sails to another Member State.
#guard applies islandFerry .international ⟨2026, 1, 1⟩ false
-- Art. 3(7): a 450 GT coaster, a trawler, a frigate and a sailing ship are excluded.
#guard coverage coaster .international ⟨2026, 1, 1⟩ == .excluded
#guard coverage trawler .international ⟨2026, 1, 1⟩ == .excluded
#guard coverage frigate .international ⟨2026, 1, 1⟩ == .excluded
#guard coverage tallShip .international ⟨2026, 1, 1⟩ == .excluded
#guard !applies coaster .domestic ⟨2026, 1, 1⟩ true

-- Art. 3(5): 8.5 (ship security assessment) and 4.45 (non-party flags) are mandatory; 9.40
-- (x-ray of unaccompanied baggage) is guidance only (Art. 3(4)).
#guard partBForce (8, 5) == .mandatory
#guard partBForce (4, 45) == .mandatory
#guard partBForce (9, 40) == .takenIntoAccount
#guard partBForce (15, 5) == .takenIntoAccount

-- Art. 3(6): an assessment reviewed on 15 March 2021 is next due by 15 March 2026.
#guard reviewDue ⟨2021, 3, 15⟩ == ⟨2026, 3, 15⟩
-- Art. 3(3): reviews in 2007, 2012 and 2017 comply; a gap of more than five years does not.
#guard reviewChainOk ⟨2007, 6, 1⟩ [⟨2012, 5, 30⟩, ⟨2017, 5, 1⟩]
#guard !reviewChainOk ⟨2007, 6, 1⟩ [⟨2012, 6, 2⟩]

/-! ## Security levels -/

-- SOLAS XI-2/4.3: a ship at level 1 entering a port at level 2 applies level 2; a ship at
-- level 3 set by its flag keeps level 3.
#guard levelInPort .level1 .level2 == .level2
#guard levelInPort .level3 .level1 == .level3
-- Part A 7.5: acknowledgement at levels 2 and 3 only.
#guard mustAcknowledge .level2 && mustAcknowledge .level3 && !mustAcknowledge .level1

/-! ## Art. 6: pre-arrival information -/

-- Fixtures: Hamburg to Helsinki, 36 hours; Helsinki to Tallinn, 2 hours; a tanker whose port
-- is fixed during the voyage at hour 30.
/-- Art. 6(2)(a): a 36-hour voyage. -/
def longVoyage : Voyage := ⟨0, 36 * 60, none⟩
/-- Art. 6(2)(b): a 2-hour crossing leaving at 08:00. -/
def shortCrossing : Voyage := ⟨8 * 60, 10 * 60, none⟩
/-- Art. 6(2)(c): a voyage whose port becomes known at hour 30. -/
def diverted : Voyage := ⟨0, 48 * 60, some (30 * 60)⟩

-- Art. 6(2)(a): due at hour 12, i.e. 24 hours before arrival at hour 36.
#guard infoDeadline longVoyage == 12 * 60
#guard infoTimely longVoyage (11 * 60)
#guard !infoTimely longVoyage (13 * 60)
-- Art. 6(2)(b): for the 2-hour crossing, due when leaving Helsinki at 08:00.
#guard infoDeadline shortCrossing == 8 * 60
-- Art. 6(2)(c): as soon as the port becomes known, at hour 30.
#guard infoDeadline diverted == 30 * 60
-- SOLAS XI-2/9.2.1: six items; SOLAS XI-2/9.2.3: records of 10 calls only.
#guard allInfoItems.length == 6
#guard (callsToRecord (List.range 14)).length == 10

/-! ## Art. 7: exemptions -/

-- Fixtures: a domestic ferry line meeting all conditions; the same line without the list of
-- ships; an international line Helsinki-Tallinn granted by the other Member State.
/-- Art. 7(1): a domestic line meeting every condition. -/
def domesticLine : Exemption := ⟨true, true, false, true, true, true⟩
/-- Art. 7(3): the same line without the list of ships. -/
def noList : Exemption := { domesticLine with shipList := false }
/-- Art. 7(2): an international line granted by the other Member State. -/
def balticLine : Exemption := ⟨true, false, true, true, true, true⟩
/-- Art. 7(2): the same line without that grant. -/
def balticRefused : Exemption := { balticLine with grantedByOthers := false }

-- Art. 7(1): no pre-arrival information while the exemption is in force.
#guard !infoRequired true (some domesticLine) false
-- Art. 7(3): the exemption lapses when the list is no longer kept.
#guard infoRequired true (some noList) false
-- Art. 7(2): an international line needs the exemption granted by the other Member State.
#guard !infoRequired true (some balticLine) false
#guard infoRequired true (some balticRefused) false
-- Art. 7(5): a case-by-case request on security grounds overrides the exemption.
#guard infoRequired true (some domesticLine) true

/-! ## Art. 8: checks in port -/

-- Art. 8(1): the port State control inspector may verify the certificate.
#guard mayVerify .portStateInspector && !mayVerify .other
-- Art. 8(2): a customs officer with clear grounds refers the matter.
#guard mustRefer true false
#guard !mustRefer true true
-- SOLAS XI-2/9.3.3: no expulsion if another appropriate means exists.
#guard !denialOrExpulsionAllowed true false

/-! ## Arts. 5 and 9 to 11 -/

-- Art. 5(1): a Rostock-Gedser scheduled line on a fixed route may be covered.
#guard agreementEligible true true true
-- Art. 5(2): agreement notified 10 February 2025, decision by 10 June 2025.
#guard agreementDecisionDeadline ⟨2025, 2, 10⟩ == ⟨2025, 6, 10⟩
-- Art. 5(4): equivalent arrangements only for domestic shipping.
#guard !equivalentAllowed false true
-- Art. 9(4): inspections from 1 January 2005, 1 January 2006 and 1 January 2008.
#guard inspectionsStart .international == ⟨2005, 1, 1⟩
#guard inspectionsStart .domesticClassA == ⟨2006, 1, 1⟩
#guard inspectionsStart .otherDomestic == ⟨2008, 1, 1⟩
-- Art. 9(5): an authorisation without a start date is not valid.
#guard (Authorisation.mk true true true (some ⟨2026, 3, 2⟩)).valid
#guard !(Authorisation.mk true true true none).valid
-- Art. 9(6): report received 30 November 2026, measures by 28 February 2027.
#guard remedyDeadline ⟨2026, 11, 30⟩ == ⟨2027, 2, 28⟩
-- Art. 10(6): conformity checking completed 20 June 2026 for a tacit acceptance on
-- 1 July 2026 is late; on 1 June 2026 it is in time.
#guard !conformityTimely ⟨2026, 6, 20⟩ ⟨2026, 7, 1⟩
#guard conformityTimely ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩
#guard amendmentApplies true false && !amendmentApplies true true
-- Art. 11: Art. 5(2) decisions follow the safeguard procedure with one-month periods.
#guard Power.agreementDecision.procedures == [.safeguard]
#guard Procedure.safeguard.periodMonths == some 1

/-! ## Arts. 12 and 13 -/

#guard vettingOk 3 3 && !vettingOk 3 4
#guard secret .inspectionReport && !secret .other

/-! ## SOLAS XI-2/6: alert systems -/

-- A ferry built in 2010 has it from construction; a bulker built in 1999 by its first radio
-- survey after 1 July 2004; a general cargo ship by its first survey after 1 July 2006.
#guard alertSystemBy .passenger ⟨2010, 3, 1⟩ [] == some ⟨2010, 3, 1⟩
#guard alertSystemBy .tankerOrBulk ⟨1999, 5, 1⟩ [⟨2004, 3, 1⟩, ⟨2005, 3, 1⟩] == some ⟨2005, 3, 1⟩
#guard alertSystemBy .otherCargo ⟨1999, 5, 1⟩ [⟨2005, 3, 1⟩, ⟨2006, 9, 1⟩] == some ⟨2006, 9, 1⟩

/-! ## Part A 19: certificates -/

-- 19.3.2: renewal on 1 May 2026 for a certificate expiring 1 June 2026 runs to 1 June 2031;
-- renewal on 1 January 2026 (more than three months early) runs to 1 January 2031.
#guard renewalExpiry ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ == ⟨2031, 6, 1⟩
#guard renewalExpiry ⟨2026, 6, 1⟩ ⟨2026, 1, 1⟩ == ⟨2031, 1, 1⟩
-- 19.3.2.1: renewal after expiry still runs from the old expiry date.
#guard renewalExpiry ⟨2026, 6, 1⟩ ⟨2026, 7, 15⟩ == ⟨2031, 6, 1⟩
-- 19.1.1.3: intermediate verification in year three of a certificate issued 1 March 2024.
#guard intermediateOk ⟨2024, 3, 1⟩ ⟨2026, 9, 1⟩
#guard !intermediateOk ⟨2024, 3, 1⟩ ⟨2025, 9, 1⟩
-- 19.3.4 to 19.3.6: five, three and one month.
#guard Extension.endorsement.maxMonths == 5 && Extension.voyage.maxMonths == 3
#guard Extension.shortVoyage.maxMonths == 1
-- 19.3.8.4: the certificate lapses on transfer of flag.
#guard certificateValid ⟨2028, 1, 1⟩ ⟨2026, 1, 1⟩ ⟨false, false, false, false⟩
#guard !certificateValid ⟨2028, 1, 1⟩ ⟨2026, 1, 1⟩ ⟨false, false, false, true⟩
-- 19.4.4: interim certificate of 10 January 2026 lasts to 10 July 2026, or until the full
-- certificate of 2 April 2026.
#guard interimExpiry ⟨2026, 1, 10⟩ none == ⟨2026, 7, 10⟩
#guard interimExpiry ⟨2026, 1, 10⟩ (some ⟨2026, 4, 2⟩) == ⟨2026, 4, 2⟩

/-! ## Part B 13.6, 13.7, 18.5, 18.6: drills and exercises -/

-- 13.6: quarterly drills comply; a gap of four months does not.
#guard drillsOk ⟨2026, 1, 15⟩ [⟨2026, 4, 10⟩, ⟨2026, 7, 9⟩]
#guard !drillsOk ⟨2026, 1, 15⟩ [⟨2026, 5, 20⟩]
-- 13.6: 7 new crew out of 24 (29 per cent) trigger a drill within a week; 6 of 24 do not.
#guard crewChangeTriggersDrill 7 24
#guard !crewChangeTriggersDrill 6 24
#guard crewChangeDrillDue ⟨2026, 3, 28⟩ == ⟨2026, 4, 4⟩
-- 13.7 and 18.6: exercises in March 2025 and February 2026 comply; none in 2026 fails.
#guard exercisesOk 2025 2026 ⟨2025, 3, 1⟩ [⟨2026, 2, 1⟩]
#guard !exercisesOk 2025 2026 ⟨2025, 3, 1⟩ []

end EuLaw.Transport.ShipSecurityTests
